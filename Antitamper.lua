pcall(function()
    local _tag = "Hey my name is 009.exe"
    local function _flood_genv_scope()
        if getgenv then 
            local g = getgenv()

            for i = 1, 250 do
                g["_009_genv_key_" .. tostring(i)] = _tag
                g[_tag .. "_genv_val_" .. tostring(i)] = _tag
            end
        end
    end
    local function _flood_G_scope()
        if _G then

            for i = 1, 250 do
                _G["_009_G_key_" .. tostring(i)] = _tag
                _G[_tag .. "_G_val_" .. tostring(i)] = _tag
            end

        end
    end

    local function _flood_ram_scope()
        local _matrix = {}

        for i = 1, 500 do
            _matrix[i] = "Hey my name is 009.exe"
        end
    end

    _flood_genv_scope()
    _flood_G_scope()
    _flood_ram_scope()
end)

do

    local isSafe = true
    local isRobloxEnvironment = false
    pcall(function()

        isRobloxEnvironment =
            (game ~= nil and typeof ~= nil)

    end)


    local function verifyGetfenvHook()

        pcall(function()

            if getfenv ~= nil then

                if type(getfenv) ~= "function" then
                    isSafe = false
                    return
                end


                local success, environmentTable =
                    pcall(getfenv, 0)


                if not success
                or type(environmentTable) ~= "table" then

                    isSafe = false
                    return

                end


                if isRobloxEnvironment then

                    if environmentTable.game == nil
                    or environmentTable.workspace == nil then

                        isSafe = false
                        return

                    end


                    if environmentTable.getfenv
                    ~= getfenv then

                        isSafe = false
                        return

                    end

                else

                    if environmentTable ~= _G then

                        isSafe = false
                        return

                    end

                end


                local successLevelOne,
                    environmentLevelOne =
                    pcall(getfenv, 1)


                if successLevelOne then

                    if isRobloxEnvironment then

                        if type(environmentLevelOne)
                        ~= "table" then

                            isSafe = false
                            return

                        end

                    else

                        if environmentLevelOne ~= _G then

                            isSafe = false
                            return

                        end

                    end

                end

            end

        end)

    end

    local function verifyEnvironmentProxy()

        pcall(function()

            local metatable =
                getmetatable(_G)


            if metatable ~= nil then

                if isRobloxEnvironment then

                    local testSuccess =
                        pcall(function()

                            local oldWriteCheck =
                                rawget(
                                    _G,
                                    "_TEST_WRITE_CHECK"
                                )


                            _G._TEST_WRITE_CHECK =
                                true


                            _G._TEST_WRITE_CHECK =
                                oldWriteCheck

                        end)


                    if testSuccess then
                        return
                    end

                end


                isSafe = false

            end

        end)

    end

    local function verifyEnvironmentLeak()

        pcall(function()

            local suspiciousKeys = {

                "fenv",
                "env",
                "_fenv",
                "__fenv",
                "genv",
                "globalenv",
                "_env",
                "rawenv",
                "hookenv",
                "scriptenv"

            }


            for _, key in ipairs(
                suspiciousKeys
            ) do

                if rawget(_G, key) ~= nil then

                    isSafe = false
                    return

                end

            end

        end)

    end

    local function verifyBytecodeIntegrity()

        pcall(function()

            if string and string.dump then

                local success,
                    dumpedBytecode =
                    pcall(
                        string.dump,
                        verifyBytecodeIntegrity
                    )


                if not success then

                    if not isRobloxEnvironment then
                        isSafe = false
                    end

                    return

                end


                if type(dumpedBytecode)
                == "string"
                and #dumpedBytecode < 10 then

                    isSafe = false
                    return

                end

            end

        end)

    end

    local function verifySetfenvSwap()

        pcall(function()

            if setfenv and getfenv then

                local success,
                    functionEnv =
                    pcall(
                        getfenv,
                        verifySetfenvSwap
                    )


                if success then

                    if isRobloxEnvironment then

                        if type(functionEnv)
                        ~= "table" then

                            isSafe = false
                            return

                        end

                    else

                        if functionEnv ~= _G then

                            isSafe = false
                            return

                        end

                    end

                end

            end

        end)

    end


    local function verifyDebugUpvalueInjection()

        pcall(function()

            if debug
            and debug.getupvalue then

                local index = 1
                local maxIterations = 1


                while index <= maxIterations do

                    local success,
                        name,
                        value =
                        pcall(
                            debug.getupvalue,
                            verifyDebugUpvalueInjection,
                            index
                        )


                    if not success
                    or name == nil then

                        break

                    end


                    if name == "isSafe"
                    and value == false then

                        isSafe = false
                        break

                    end


                    index = index + 1

                end

            end

        end)

    end

    local function verifyOriginalChecks()

        local result = true


        pcall(function()

            if not isRobloxEnvironment then
                return
            end


            local g = game
            local ws = workspace
            local t = task
            local d = debug
            local l = loadstring or load
            if type(l) == "function" then

                local f1 =
                    l(
                        "\nreturn pcall(function()\nreturn 1/\"a\"\nend)"
                    )


                local f2 =
                    l(
                        "\n\nreturn pcall(function()\nreturn 1/\"a\"\nend)"
                    )


                if type(f1) == "function"
                and type(f2) == "function" then

                    local _, _, e1 =
                        pcall(f1)


                    local _, _, e2 =
                        pcall(f2)


                    local l1 =
                        tonumber(
                            tostring(e1)
                            :match(":(%d+):")
                        )


                    local l2 =
                        tonumber(
                            tostring(e2)
                            :match(":(%d+):")
                        )


                    if not (
                        l1
                        and l2
                        and l2 == l1 + 1
                    ) then

                        result = false
                        return

                    end

                end

            end
            local dbg_info =
                d
                and (d.getinfo or d.info)


            if type(dbg_info)
            ~= "function" then

                result = false
                return

            end
            if pcall(t.spawn, {}) then

                result = false
                return

            end
            if pcall(function()
                return ws["subgmaballshaha"]
            end) then

                result = false
                return

            end
            if pcall(function()
                return g[
                    "__definitely_not_a_real_member__"
                ](g)
            end) then

                result = false
                return

            end

            if g:FindFirstChild(
                "__DefinitelyNotARealService__"
            ) ~= nil then

                result = false
                return

            end

            if ws:FindFirstChildOfClass(
                "__DefinitelyNotARealClass__"
            ) ~= nil then

                result = false
                return

            end

            if type(newproxy)
            == "function" then

                local px =
                    newproxy(true)


                local mt =
                    getmetatable(px)


                if type(mt)
                ~= "table" then

                    result = false
                    return

                end


                mt.__index = {
                    Name = "probe"
                }


                mt.__len =
                    function()
                        return 1000159
                    end


                mt.__metatable = false


                if px.Name ~= "probe"
                or #px ~= 1000159 then

                    result = false
                    return

                end

            end

        end)


        return result

    end

    verifyGetfenvHook()
    if isSafe then
        verifyEnvironmentProxy()
    end


    if isSafe then
        verifyEnvironmentLeak()
    end


    if isSafe then
        verifyBytecodeIntegrity()
    end


    if isSafe then
        verifySetfenvSwap()
    end


    if isSafe then
        verifyDebugUpvalueInjection()
    end


    if isSafe then
        isSafe =
            verifyOriginalChecks()
    end

    if not isSafe then

        getfenv = function()
            return {}
        end


        getgenv = function()
            return {}
        end


        return

    end

end

