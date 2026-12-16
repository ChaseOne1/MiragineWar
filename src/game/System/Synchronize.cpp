#include "Synchronize.hpp"
#include "MWProtocol/MessageIdentifiers.hh"
#include "MWProtocol/PositionSyncPacket.hh"
#include "MWProtocol/StatusCtrlPacket.hh"
#include "MWProtocol/Constants.hh"
#include "app/Component/RenderCallback.hpp"
#include "app/Settings.hpp"
#include "game/Component/Movement.hpp"
#include "game/Component/Transform.hpp"
#include "game/Component/Synchronize.hpp"
#include "utility/Registry.hpp"
#include "app/Component/AnimSeqFrames.hpp"
#include "app/Component/Texture.hpp"
#include "app/System/Time.hpp"

using game::sys::Synchronize;

Synchronize::Synchronize()
{
    auto& network = app::sys::Network::GetInstance();
    network.Subscribe(proto::ID_POSITION_SYNC,
        [](const app::InboundPacket& packet) { GetInstance().m_Snapshot = packet; });
    network.Subscribe(proto::ID_STATUS_CONTROL,
        [](const app::InboundPacket& packet) { GetInstance().OnStatusCtrlPacket(packet); });

    utility::Registry::GetRegistry().on_construct<game::comp::Synchronize>().connect<&Synchronize::OnSynchronizeConstruct>(this);
    utility::Registry::GetRegistry().on_destroy<game::comp::Synchronize>().connect<&Synchronize::OnSynchronizeDestroy>(this);
}

void Synchronize::OnSynchronizeConstruct(entt::registry& registry, entt::entity entity)
{
    m_EntityMap.emplace(registry.get<game::comp::Synchronize>(entity).m_RemoteID, entity);
}

void Synchronize::OnSynchronizeDestroy(entt::registry& registry, entt::entity entity)
{
    m_EntityMap.erase(registry.get<game::comp::Synchronize>(entity).m_RemoteID);
}

void Synchronize::ProcessSnapshot()
{
    // TODO: specify bytes for each part
    // ID_TIMESTAMP + TIMESTAMP + ID_POSITION_SYNC + EntityID + Flags + Position(x, y) [+ Velocity(x, y)]
    if (!m_Snapshot) return;
    auto& registry = utility::Registry::GetRegistry();

    using namespace proto;

    SLNet::BitStream bitstream(m_Snapshot->m_Packet->data, m_Snapshot->m_Packet->length, false);
    bitstream.IgnoreBytes(
        sizeof(PositionSyncPacketHeader::m_id_timestamp)); // ID_TIMESTAMP
    SLNet::Time last; bitstream.Read(last); // timestamp
    bitstream.IgnoreBytes(
        sizeof(PositionSyncPacketHeader::m_id_positon_sync)); // ID_POSITION_SYNC
    while (true) {
        // entity id
        entt::id_type id = entt::null; 
        if(!bitstream.SerializeBitsFromIntegerRange(false, id, REMOTE_ID_MIN, REMOTE_ID_MAX)) break;
        entt::entity entity = entt::null;
        if (const auto iter = m_EntityMap.find(id); iter == m_EntityMap.end()) {
            LOGW("unknown remote entity {}", id);
            continue;
        } else entity = iter->second;

        game::comp::Synchronize& sync = registry.get<game::comp::Synchronize>(entity);

        // position
        mathfu::vec2 auth_posn;
        bitstream.SerializeFloat16(false, auth_posn.x, POSITION_X_MIN, POSITION_X_MAX);
        bitstream.SerializeFloat16(false, auth_posn.y, POSITION_Y_MIN, POSITION_Y_MAX);

        // predict to compensate for delays
        sync.m_Position = auth_posn + sync.m_Velocity * ((SLNet::GetTime() - last) / 1000.f);
    }

    m_Snapshot = std::nullopt;
}

void Synchronize::Interpolate()
{
    using game::comp::Synchronize, game::comp::Transform, game::comp::Movement;
    auto view = utility::Registry::GetRegistry().view<Synchronize, Transform, Movement>();
    for (auto entity : view) {
        Synchronize& sync = view.get<Synchronize>(entity);
        Transform& tsfm = view.get<Transform>(entity);
        Movement& mvmt = view.get<Movement>(entity);

        const mathfu::vec2 direction = sync.m_Position - tsfm.m_Position;

        // TODO: magic number
        if (direction.Length() < 0.1f) {
            mvmt.m_Acceleration = mathfu::kZeros2f;
            mvmt.m_Velocity = mathfu::kZeros2f;
            continue;
        }

        const auto& settings = app::Settings::GetSystem().get<sol::table>("Soldier");
        mvmt.m_Velocity = direction * settings.get<float>("approaching_speed");
    }
}

void Synchronize::OnStatusCtrlPacket(const app::InboundPacket& packet)
{
    using namespace proto;
    SLNet::BitStream bitstream(packet.m_Packet->data, packet.m_Packet->length, false);
    bitstream.IgnoreBytes(sizeof(StatusCtrlPacketHeader));

    auto& registry = utility::Registry::GetRegistry();
    while (true) {
        // entity id
        entt::id_type id = entt::null;
        if (!bitstream.SerializeBitsFromIntegerRange(false, id, REMOTE_ID_MIN, REMOTE_ID_MAX)) break;
        entt::entity entity = entt::null;
        if (const auto iter = m_EntityMap.find(id); iter == m_EntityMap.end()) {
            LOGW("unknown remote entity {}", id);
            continue;
        } else entity = iter->second;

        // flags
        StatusCtrlPacketFlags flags { 0 };
        bitstream.Read(*reinterpret_cast<StatusCtrlPacketFlags_t*>(&flags));
        if (!registry.valid(entity)) {
            if(flags.velocity) bitstream.IgnoreBytes(sizeof(StatusCtrlPacketVel));
            if(flags.states) bitstream.IgnoreBytes(sizeof(StatusCtrlPacketStates));
            continue;
        }

        // velocity
        if (flags.velocity) {
            mathfu::vec2 auth_vel = mathfu::kZeros2f;
            bitstream.SerializeFloat16(false, auth_vel.x, VELOCITY_X_MIN, VELOCITY_X_MAX);
            bitstream.SerializeFloat16(false, auth_vel.y, VELOCITY_Y_MIN, VELOCITY_Y_MAX);
            registry.get<game::comp::Synchronize>(entity).m_Velocity = auth_vel;
        }

        if (flags.states) {
            StatusCtrlPacketStates states { 0 };
            bitstream.Read(states);

            // switch animation
            auto act = [&registry, entity](app::AnimSeqFrames::ANIM anim) {
                app::comp::AnimSeqFrames& asf = registry.get<app::comp::AnimSeqFrames>(entity);
                SDL_FRect rect = asf.m_Asf->GetAnimSrcRect(anim);
                app::comp::Texture& texture = registry.get<app::comp::Texture>(entity);
                rect.w = texture.m_SrcFRect->w < 0 ? -rect.w : rect.w;
                texture.m_SrcFRect = rect;
                registry.patch<game::comp::Transform>(entity,
                    [&asf, anim](game::comp::Transform& tsfm) {
                        const float size_ratio = app::Settings::GetInstance().GetSystem()["Soldier"]["size_ratio"].get<float>();
                        tsfm.m_HalfSize = mathfu::vec2 { asf.m_Asf->m_Info[anim].width * size_ratio / 2.f, asf.m_Asf->m_Info[anim].height * size_ratio / 2.f };
                    });
                registry.emplace_or_replace<app::comp::PreRender>(entity,
                    [&texture, &asf, anim, start = app::sys::Time::NowMSec()]() {
                        const uint64_t passed = app::sys::Time::NowMSec() * asf.m_Asf->m_Info[anim].speed;
                        texture.m_SrcFRect->x = asf.m_Asf->m_Info[anim].GetFrameX(passed);
                    });
            };
            if (states.chase) act(app::AnimSeqFrames::ANIM::ANIM_RUN);
            else act(app::AnimSeqFrames::ANIM::ANIM_ATTACK);
        }
    }
}

void Synchronize::Tick()
{
    ProcessSnapshot();
    Interpolate();
}
