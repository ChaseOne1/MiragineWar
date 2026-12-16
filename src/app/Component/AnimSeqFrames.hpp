#pragma once
#include "app/resources/AnimSeqFrames.hpp"

namespace app::comp {
struct AnimSeqFrames
{
    std::shared_ptr<app::AnimSeqFrames> m_Asf;
};
}

#include "mirrow/srefl/srefl_begin.hpp"
// clang-format off
srefl_class(app::comp::AnimSeqFrames,
    ctors(
        ctor(const std::shared_ptr<app::AnimSeqFrames>&)
        )
    fields(
        field(&app::comp::AnimSeqFrames::m_Asf)
    )
)
// clang-format on
#include "mirrow/srefl/srefl_end.hpp"
