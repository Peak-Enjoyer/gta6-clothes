-- Temporary: asks the game which clothes the people of the game lend out.
-- Nothing is worn or saved. Remove it when the test is over.
local LOOKS = { "44E21C90" }
local ITEMS = { m = table.concat({
    "D6116388001B2376A630015332A02C00137815325001668515EF0015A045332001AE809C20001BFC704F30011E8F1E69001D846FFFF001C0F8E7010016DF83FC7001",
    "52924E700015DA50E400016E97FECD001F3B59F050018F4678D5001FDADC7780011DF07B4200163D9CD190019C793FA70010870B906001ABD407600015052DE77001",
    "5BB5730E001DFFB9E1D00165C6F9DB0015010C934001117BBA430013FA9173E001280537120019C497959001AE9B34B900108F79F1D00151B6130D0017A167D2F001",
    "3764E9550017F000690001CEBFA0A2001A9BA7F7A00174F8416E001C53695E4001E3E97D490011A72DC19001115E994E001C0AFC8E00012D0E238A00141E452F4001",
    "D134D8F800142714E500019F72977500174631006001410E48AD001F05A0857001C2919766001318EB32A0016610B23B001BCAC00510018C104169001AD67515E001",
    "66F96F18001D5C40C05001A062151C0011D504966001AE6E1BCB001A07DD53A00121FF5E09001460AE0E1001803409CC001B54C9CC9001C317CE450014B6EA218001",
    "6641BC16001427B86B100182FE8932001C64F6B4E001A56F5706001608CEA39001F9873100001967E5EF90015FD6A8BB0016386A832001312445AF001743C3F85001",
    "7F63B74F00161321E11001E00692A00017D2306D1001FAEF4E850010FA4F5110017ED7B9C900113B98384001078C25900013FC9A9D000131890D4F001087B748B001",
    "26DBA9C8001B915A6FD00146361A75001366FFE15001592FE90000154940BBA0013FAA3D5400139445DB000119B7322D00106F04E9B001",
}), f = table.concat({
    "CAE48567001819DEE5C001095145560014416BC5200108084379001C1554EC3001AECF794A001F94AB4530015FE7897F00148B2EFD20015406D934001B73468C0001",
    "2AA26697001FE87ABA90010F7C9D2B00193BD474D00197BB190D001F389FC74001804FA029001C1B818D1001B394BF5B0016BB2C3210016F4E8510001AD05524C001",
    "3573D8FD001FAC88B3E001EE73B5E100118C8D00400132C06CFA0013ACEFC1A001E2CD854F001DDAC2767001FF2CA00C001A70AD1D10012E6C187500113928383001",
    "2F7C653200118920753001951A05A2001355B21710017FF1E56F001B6D6CB3C0017BCFB3780011A861CEB0018849B1BD0019FE73099001E10AD1EE00112B92FFD001",
    "137FB4D5001E5697B470018F7FF88F0017459DC2C001F0ACC1B4001513F0B6F0013EF516EA0010932915200107CF88E000139077559001E64B26630016F537C0D001",
    "CB8F7855001A028CF700014CF9BCAC001FC5CB0AA00100603A0A001B789AE54001B9DF94000014CD231430014B92F5EC001640074F30016C7EB579001C07269C8001",
}) }
local MODELS = table.concat({
    "37E46824DE0001A9m2A46C0F1601B77E7m7059B405E39238C3mBDA922EA28C10A17mA2BA3CCB97F41210f3E8CA6D9AD8195CBf37FC1F5F3B522E62m7D88EFD1D9BAE4C3f",
    "66EC502F0BDDFF4Bm685A7BC525C8B5A6fD29FC74C66D40506m3E2B31C15C7BD04Df9DB220E22D48BF05f51CFBDC89C6EE592m6DE15B100C56BF74f7C560DE7DD8B77C6m",
    "12DCF71CCF066620m2AE01AB3BD591774f5FD43364630B2B40mE04258F0C2377648fD7BEF0BF9AEDC957f5DC67E7F9021223Bm506F93720E2547A7fA99F4B3784DEBDE5f",
    "B26401E5D74A3EAFmC0234446BB032630mFC717F8D60EFF427fBA0D6ADB776DB4E3mF77E3D519688C722m71458D0B04B43BE6f5A95686321A9CFF1f0B2A5CF2B5C3D28Ef",
    "6A70D138131CB953f",
})

local REFUSED = string.rep("\0", 16)
local function call(name, sig, ...)
    local ok, a = pcall(vise.native.call, name, sig, ...)
    if not ok then
        return nil
    end
    return a
end
local lines, said = {}, 0             -- the log takes 16 lines a tick
local function say(text)
    lines[#lines + 1] = text
end

local left = { m = {}, f = {} }
for who, text in pairs(ITEMS) do
    for item, look in string.gmatch(text, "(%x%x%x%x%x%x%x%x)(%x%x%x)") do
        table.insert(left[who], { item = item, looks = LOOKS[tonumber(look, 16)] })
    end
end
local models = {}
for model, who in string.gmatch(MODELS, "(%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x)([mf])") do
    models[#models + 1] = { id = "0x" .. model, who = who }
end

local A_TICK = 600                   -- pieces asked for in a tick
local set, at, step, age, loan, spot, got, total = nil, 0, "start", 0, nil, 1, {}, 0
local hour, minute = nil, nil

local function try(entry)
    for look in string.gmatch(entry.looks, "%x+") do
        if call("MISC::_INSERT_OUTFIT_COLLECTION_ITEM", "i32,u64->b", set, "0x" .. look .. entry.item) == true then
            call("MISC::_REMOVE_OUTFIT_COLLECTION_ITEM", "i32,u32->b", set, tonumber(entry.item, 16))
            return look
        end
    end
    return nil
end

local function report(tag)
    total = total + #got
    for i = 1, #got, 10 do
        say(tag .. " " .. table.concat(got, " ", i, math.min(#got, i + 9)))
    end
    got = {}
end

-- Asks for every piece still left of this kind of body, some each tick. True when through.
local function ask(who)
    local list, done = left[who], 0
    while spot <= #list do
        local look = try(list[spot])
        if look ~= nil then
            got[#got + 1] = list[spot].item .. "." .. look
            list[spot] = list[#list]
            list[#list] = nil
        else
            spot = spot + 1
        end
        done = done + 1
        if done >= A_TICK then
            return false
        end
    end
    spot = 1
    return true
end

local function give_back()
    if loan ~= nil then
        call("MISC::_RELEASE_OUTFIT_REQUEST", "h->", loan)
        loan = nil
    end
end

vise.on_tick(function(dt)
    age = age + dt
    for _ = 1, 8 do
        if said < #lines then
            said = said + 1
            vise.log("clothes_test5: " .. lines[said])
        end
    end
    if step == "start" then
        hour, minute = call("CLOCK::GET_CLOCK_HOURS", "->i32"), call("CLOCK::GET_CLOCK_MINUTES", "->i32")
        set = call("MISC::_REQUEST_OUTFIT_COLLECTION", "->i32")
        if type(set) ~= "number" or set % 65536 == 65535 then
            set = nil
            say("no set of clothes to be had")
            step = "over"
            return
        end
        say("it was " .. tostring(hour) .. ":" .. tostring(minute) .. ", plain clothes taken: Jason "
            .. tostring(try({ item = "6E7F7BAE", looks = "44E21C90" })) .. ", Lucia " .. tostring(try({ item = "A8A35568", looks = "44E21C90" })))
        step = "first m"
    elseif step == "first m" or step == "first f" then
        local who = string.sub(step, -1)
        if ask(who) then
            report("always " .. who)
            step = who == "m" and "first f" or "next"
            say("without a loan: " .. total .. " pieces, still to find: " .. #left.m .. " and " .. #left.f)
        end
    elseif step == "next" then
        at = at + 1
        local model = models[at]
        if model == nil then
            say("through: " .. total .. " pieces found")
            step = "over"
            return
        end
        if at % 50 == 0 then
            say("asked " .. at .. " of " .. #models .. ", found " .. total)
        end
        for i = 1, 60 do
            local request = call("VISE::_REQUEST_MODEL_OUTFIT", "u64,u32->h", model.id, vise.joaat(string.format("outfit_%02d", i)))
            if request ~= nil and request ~= REFUSED then
                loan = request
                break
            end
        end
        step, age = loan ~= nil and "wait" or "next", 0
    elseif step == "wait" then
        if call("MISC::_HAS_OUTFIT_REQUEST_LOADED", "h->b", loan) == true or age > 4 then
            step = "ask"
        end
    elseif step == "ask" then
        if ask(models[at].who) then
            if #got > 0 then
                report("from " .. models[at].id)
            end
            give_back()
            step = "next"
        end
    end
end)

vise.on_unload(function()
    give_back()
    if set ~= nil then
        call("MISC::_RELEASE_OUTFIT_COLLECTION", "i32->", set)
    end
end)
