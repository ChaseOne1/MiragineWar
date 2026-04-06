---@alias TimerID integer

return {
    ---@param interval_ms integer
    ---@param callback fun():boolean
    ---@param call_now boolean
    ---@return TimerID
    add_timer = function(interval_ms, callback, call_now) error("undefined") return 0 end,

    ---@param timer_id TimerID
    del_timer = function(timer_id) error("undefined") end,
}
