-- Temporary: asks the game which clothes the people of the game lend out.
-- Nothing is worn or saved. Remove it when the test is over.
local LOOKS = {
    "44E21C90.1E2F0834.3D26F8C9",
    "44E21C90.4C281F72.C8773C72.779DD32B",
    "44E21C90.79235E4A",
    "44E21C90",
}
local ITEMS = { m = table.concat({
    "3E07AD070014146E0E7002F4091F68002B165B7EA002A9EB906F00297194B1A002E7580218002EDE7BBD2002BD600268002C3FF3D6D002D7A22F1E002DD2994BA002",
    "EA5ECE8D002F628289E0026732B0FD00217D6FD8B002A4CA22BC002F118898D002F2CC4A55002FC317D4900244DEC54B002CAF29D4A0027B3DC03D002CB6F3EFA002",
    "C3731DA10029BA03E4D00289174C8C00290B6AE3100239B90033002DAD60A57002E3305E00002D201C70C002343AB3040024313C79F00220F4D4A80022D68BA29002",
    "0204CC14002706A54FA002DE86223B002135966EE002AC499284001CCBAF9C5001DBE975AF0010DFC4319001923604D3001FA5B607C001ED45342200151D43BFC003",
    "42169C81003C15BDB60003E56BE329003606F9B440032CE91EB600382EBB2C1003F3622BA9003AD2A5A9C004D75A6E61004425FB6AE004A415670B004724E7C31004",
    "4D15E544004805FA312004E2CF7FD700408E06229004C6A8289000435DCE88C0040F8D0D80004117F22CB004FE9723C300429E660940040FDD89F00044C6C74AF004",
    "4E9D3F8E00469D3F99C0042FCFF3D3004",
}), f = table.concat({
    "8D1B00B100168B25B6900117620EBE001FBBACCDB00262E3AB790026AB48F3600233C3FD8B0024F052D23002A225C2D1002E661ED3E0022BF15BDE00265C512E4002",
    "759BB6B60028B69E5AA0029A077F8D002CFEC6B4A002CDA2E94F0027A3743450029D8209CE002C250536A00286E8D950002D106F0D7002EE156D7E0028F60C264002",
    "D029617100216E124A7002A431E251002C1AC3B65002D047460F002043E149A0029BB937D1002AE483143002DF53278D002EF4D875F002016DC725002244B45C4002",
    "B960F6C7002C3B6791C002F2D92B72002E91B96F10022C89519200278A5AA260024615F86C002D160CBA6002A10F972C0028E102273002E981162F002AB968FE3002",
    "294E0BEE001F9C41D9E001377367A60014195E4880019690A6D00018107F058001CA42FB6B0011B961196001C5E103AE003B369998D003D96A981D0042DD1484D004",
    "7D9F60AD004E3D95AC0004",
}) }
local MODELS = table.concat({
    "F409F72CEE49EDE6m2A46C0F1601B77E7m0323EA959DAF6D5Cm3276F5C8FE1C1571m7570878593529A5EmF8DF3FCDB50FEDCFmA3548FCF514AF533m344FA2B9A6AEA164m",
    "638A89A1F420648DmFD8BE3600D59CC8Bm508FB07AF4A65DF1mB90BBE4B62D85B92m37E46824DE0001A9m3A978560BD62CDE3mB26401E5D74A3EAFm51EBB88A92DCC30Fm",
    "2B0598EE711CD280m7834B50D7FF3A5D5mB46A7A512AEC747Bm88D6FA86FC219BDFmCB89FE8D3EFFF135m37FC1F5F3B522E62m57703B892E19BFB7m1FBF3726A9B86031f",
    "E04258F0C2377648f1C257BBFD9239960f13CCF5FA3EF5168Cf171BBB1E365E64B6f18D8649A7495B197f7A3ED3A074933635f8F1DD017599745F8f91334E6CFC9140CFf",
    "2565FF1B35C166F7f6DE15B100C56BF74fFCEB0D55B80DCC92f6A70D138131CB953f6D5CF699AF0CDD65f5937DFEB3631FAB4f9E64B8BEF9416991f1B71C0464B576133f",
    "AB56D0EF8532666Bf3E2B31C15C7BD04Df",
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
            vise.log("clothes_test4: " .. lines[said])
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
