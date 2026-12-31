-- Temporary: asks the game which clothes the people of the game lend out.
-- Nothing is worn or saved. Remove it when the test is over.
local LOOKS = { "44E21C90" }
local ITEMS = { m = table.concat({
    "3AAAAF9A0019D89C0AF001048FEC07001E0A1728800151E9ADF60016C6FA4260016B0C2D32001266A9E1B0015B8E72100013199203B00161ECAE310010EBA50CB001",
    "C4576C9E001159031FC001BDE1ECAA001C6FE90EB0013A64E9760012B6B64AC001575AAD440015FF9BC59001F7455054001374266D90016BCA0C3F00197486910001",
    "FB5DA475001BF8D463A00169A95901001BC6E4AC800121CB8DE1001F4976104001320CE940001BD056885001393838E6001F10C65370010BB20B9D0013E684426001",
    "72CE6811001E73A3307001C2576942001EE8FB59A0017A6785BE0018D6FAD0C0011FAFAD58001236AA6E40010F167FF50010770934E001BF15DF79001E314B74A001",
    "ADADA6CB00177DB8BAC001CEF05480001DF0F16E80011C134CE6001670FCF7E0012606FAB80016368AD3B001C361C7380012FCA4376001B753A641001E6DBB01B001",
    "689745D80017BE93D71001EE35CF73001F0777BBA00151614559001EE2AB5C6001E4E69D15001CBC44412001E59C8DF20017539E3F60016DEB26290016DDBE89B001",
    "3D17A958001594046810010EF2A9A0001829F6B8800188E3803D0018EAA70E6001BA879E4F001057D24E00013E20E597001FA8EFCB200120BD8EB60012557DBE0001",
    "5EBCAE0B0018BD58777001B6190F0C001115428D10019737CB29001",
}), f = table.concat({
    "673F74160010DE52704001353573EC001D0C33FAE0015E5E5F5A001B1129E45001D6E3D426001FD105316001A62CC8780016B5BD4740018B762D4A001E257B42E001",
    "A473A5E90015928415E001ABDA35D40019ECF52CE00176066AF0001A461EC4B0010E05597E0018007C7F8001C6375B17001E962BC0A0018AABBEDC001DEFC1CE8001",
    "95433EB6001C1827724001F064DEE4001BFC02664001AC8319C3001138335320013FE5977A001A35E1098001FF1533BA00196BE1377001A617FC3F001A789C33D001",
    "CAC275F000195291F3D001F533FAAB001377F52EE0012BFB2B150017D54EDA40016585405C001938D40CB00100C050F000162DBB793001E5005304001F8BBD44F001",
    "DBB966D6001F143DB7A00164F37C66001A7C30FE1001E046659F0013DEB1991001BD9E80640011C245009001CC7F930F001C074CA1D00159A5E9860012564C351001",
    "D464147A00160DC107A0016D7E4AB400123A012280017D4014AD0017563E648001A63B3C2D001024CBEF80015325802A00162C061DF0014542CA640010A9BF585001",
    "73336371001B729C4770017DB0B9560014F2FA82A001F31C31960010CC99C460013716FF0E0010D84831900137BBC99900135B4ADF6001C99CD1D10014022B63C001",
    "ABF74D430018B902EC100131827147001BAEC2AC80012A4EE7EF001B6ED71E1001D4F2DF710015E5906E20018CA858320015245BA38001356891A2001",
}) }
local MODELS = table.concat({
    "CB89FE8D3EFFF135m344FA2B9A6AEA164mE81F045CEE8719B0f18D8649A7495B197f7CA631FEDD1F9B70f91334E6CFC9140CFf89E2DCBE8C0DADB4fDFDE93EEE8CD92BFm",
    "2565FF1B35C166F7f7A3ED3A074933635f465ED9703A1AE839mA7612A347C55134Dm5811C7659F82FBABmA3548FCF514AF533m1FBF3726A9B86031f8F1DD017599745F8f",
    "DE1D6597D063F900f32EDCFD0174003E8m8BD726DC6B5E37DCm1F93A5F275DCAD4FfD226CB5808926DA9mB90BBE4B62D85B92mA408011B02B9EB48m136CD622E0354348f",
    "F3FE56B5CBC3E30Ff96826311FB061B98m033F17DF59F39F96fE913EF7DC1E531BAfED75B3EE5342637Fm404B3317DA36DB87f8663B8E201A1154Em63919A1B79AC5094m",
    "2B0598EE711CD280m",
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
