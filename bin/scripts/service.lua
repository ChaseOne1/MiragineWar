local M = { mapping = {} }
local Network <const> = require("builtin.network")

function M.setup(service_id, service)
    service.mapping = {}

    for interface_name, prototype in pairs(service.server) do
        if type(prototype) ~= "function" then goto continue end

        local interface_id <const>, priority <const>,
            reliablity <const>, channel <const> = prototype()

        service.server[interface_name] = function(...)
            print(string.format("[RPC][S] %s |", interface_name), ...)
            Network.call(service_id, interface_id, priority, reliablity, channel, ...)
        end

        ::continue::
    end

    for interface_name, prototype in pairs(service.client) do
        if type(prototype) ~= "function" then goto continue end

        local interface_id <const>, _, _, _ = prototype()
        service.mapping[interface_id] = interface_name
        ::continue::
    end

    M.mapping[service_id] = service

    return service
end

return M
