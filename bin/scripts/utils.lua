return {
    table_clone = function(tbl)
        local lookup_table = {}

        local function _copy(obj)
            if type(obj) ~= "table" then
                return obj
            elseif lookup_table[obj] then
                return lookup_table[obj]
            end

            local new_table = {}
            lookup_table[obj] = new_table

            for k, v in pairs(obj) do
                new_table[_copy(k)] = _copy(v)
            end

            return setmetatable(new_table, getmetatable(obj))
        end

        return _copy(tbl)
    end,

    print_table_kv = function(tbl)
        local lookup_table = {}
        local indent_step <const> = "    "

        local function _print(obj, indent)
            if type(obj) ~= "table" then
                print(indent .. tostring(obj) .. " (" .. type(obj) .. ")")
                return
            end

            if lookup_table[obj] then
                print(indent .. "*loopback_table* (" .. tostring(obj) .. ")")
                return
            end

            lookup_table[obj] = true
            print(indent .. "{ (" .. tostring(obj) .. ")")

            for k, v in pairs(obj) do
                print(indent .. indent_step .. "[" .. tostring(k) .. "] =>")
                _print(v, indent .. indent_step .. indent_step)
            end

            print(indent .. "}")
        end

        _print(tbl, "")
    end
}
