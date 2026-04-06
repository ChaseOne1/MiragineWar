return {
    ---@param service_id integer
    ---@param interface_id integer
    ---@param priority integer
    ---@param reliability integer
    ---@param channel integer
    ---@param ... unknown
    call = function(service_id, interface_id, priority, reliability, channel, ...) error("undefined") end,

    ---in milliseconds
    ---@return integer
    get_average_ping = function() error("undefined") return 0 end,

    ---in milliseconds
    ---@return integer
    get_last_ping = function() error("undefined") return 0 end,
}
