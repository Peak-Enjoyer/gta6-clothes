-- Dresses the character, for the wardrobe of scripts/weapon_loadouts.luau.
--
-- The way VISE's cookbook describes ("Dressing a Ped From an Outfit Collection"), tried in the running
-- game (build 1.0.2.1) before it was written: copy what the character wears, take the clothes out of
-- the copy, put the wanted ones in, let the game load that, put it on. The body itself (head, skin,
-- hair ...) is part of such a copy and always stays in it. The game's own wardrobe is not changed.
--
-- A look is a list: { { item, look, layer } ... , from = "0xMODEL:OUTFIT" or nil }
--   item, look   hashes as 8 hex letters; layer: what it covers, see wardrobe_data
--   from         clothes of one of the game's characters: they only exist while they are asked for
--
-- Everything here calls the game, so only from vise.on_tick.

local Data = require("wardrobe_data")

local Dress = {}

Dress.problem = nil                  -- why the last change did not work, or nil
Dress.missing = {}                   -- items the game refused

local PEOPLE = { [0x072B3FF4] = 1, [0xD058819F] = 2 } -- the game's hashes of its two characters
Dress.NAMES = { "Jason", "Lucia" }

local EMPTY = "0x0000000000000000"
local REFUSED = string.rep("\0", 16) -- what a refused request comes back as
local LEAST_BODY = 10                -- a character's body has 30 pieces and more
local GIVE_UP_LOAD, GIVE_UP_BORROW = 6, 12 -- seconds
local GAP = 0.12                     -- seconds between two changes, so they never pile up

---------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------

local reported = {}
local function log(text)
    vise.log(string.sub("weapon_loadouts: wardrobe: " .. text, 1, 250))
end

local function call(name, sig, ...)
    local ok, a, b, c = pcall(vise.native.call, name, sig, ...)
    if not ok then
        if not reported[name] then
            reported[name] = true
            log(name .. " failed: " .. tostring(a))
        end
        return nil
    end
    return a, b, c
end

local function me()
    local ped = call("PLAYER::PLAYER_PED_ID", "->h")
    return ped ~= nil and vise.native.handle_valid(ped) and ped or nil
end

-- Sets of clothes. The game has few of them: every one is given back.
local held = {}

local function new_set()
    local set = call("MISC::_REQUEST_OUTFIT_COLLECTION", "->i32")
    if type(set) ~= "number" or set % 65536 == 65535 then
        return nil
    end
    held[set] = true
    return set
end

local function give_back(set)
    if set ~= nil and held[set] then
        held[set] = nil
        call("MISC::_RELEASE_OUTFIT_COLLECTION", "i32->", set)
    end
end

local function copy_of(ped)
    local set = new_set()
    if set ~= nil and call("MISC::_COPY_PED_OUTFIT_TO_COLLECTION", "h,i32->b", ped, set) ~= true then
        give_back(set)
        return nil
    end
    return set
end

local own_item = {}                  -- the number the clothes have -> the piece's own number
for item, kit in pairs(Data.KITS) do
    own_item[kit] = item
end

local function pieces_in(set)
    local list = {}
    for i = 0, 255 do
        local pair = call("VISE::_GET_OUTFIT_COLLECTION_ITEM", "i32,i32->u64", set, i)
        if type(pair) ~= "string" or pair == EMPTY then
            break
        end
        list[#list + 1] = { look = string.upper(string.sub(pair, 3, 10)), item = string.upper(string.sub(pair, 11, 18)) }
    end
    return list
end

---------------------------------------------------------------------------
-- Who, and what they wear
---------------------------------------------------------------------------

-- { who = 1 Jason, 2 Lucia or nil, model = "0x..." }
function Dress.person()
    local ped = me()
    if ped == nil then
        return { who = nil, model = "" }
    end
    local character = call("PLAYER::_GET_PLAYER_CHARACTER_HASH", "i32->u32", 0)
    return { who = PEOPLE[character or 0], model = tostring(call("ENTITY::GET_ENTITY_MODEL", "h->u64", ped) or "") }
end

local layers = { {}, {} }            -- item -> what it covers, "" for the body

-- Finds out what each piece covers. The shop's list knows most; the game's own tags tell the rest:
-- a piece that goes when "hats" are taken out of a copy is a hat. What is left is the body.
local function sort_out(ped, who, list)
    local known, open = layers[who], 0
    for _, entry in ipairs(list) do
        if known[entry.item] == nil then
            local piece = Data.find(who, own_item[entry.item] or entry.item)
            if piece ~= nil then
                known[entry.item] = piece.layer
            else
                open = open + 1
            end
        end
    end
    if open > 0 then
        local set = copy_of(ped)
        if set == nil then
            return false
        end
        for layer, tags in pairs(Data.TAGS) do
            for tag in string.gmatch(tags, "%x+") do
                for _ = 1, 8 do
                    if call("MISC::_REMOVE_OUTFIT_COLLECTION_ITEMS_WITH_TAG", "i32,u32->b", set, tonumber(tag, 16)) ~= true then
                        break
                    end
                    local left = {}
                    for _, entry in ipairs(pieces_in(set)) do
                        left[entry.item] = true
                    end
                    for _, entry in ipairs(list) do
                        if not left[entry.item] and known[entry.item] == nil then
                            known[entry.item] = layer
                        end
                    end
                end
            end
        end
        give_back(set)
        for _, entry in ipairs(list) do
            known[entry.item] = known[entry.item] or ""
        end
    end
    for _, entry in ipairs(list) do
        entry.layer = known[entry.item]
    end
    return true
end

local borrowed = nil                 -- { key, request }: clothes of another character, asked for

-- The body in a list of pieces, as one text: to see whether it is still the same one.
local function body_of(list)
    local body = {}
    for _, entry in ipairs(list) do
        if entry.layer == "" then
            body[#body + 1] = entry.item .. entry.look
        end
    end
    table.sort(body)
    return table.concat(body)
end

-- What the character wears now and its body, or nil.
function Dress.check()
    local ped, who = me(), Dress.person().who
    if ped == nil or who == nil then
        return nil
    end
    local set = copy_of(ped)
    if set == nil then
        return nil
    end
    local list = pieces_in(set)
    give_back(set)
    if #list < LEAST_BODY or not sort_out(ped, who, list) then
        return nil
    end
    local look, body = {}, body_of(list)
    for _, entry in ipairs(list) do
        if entry.layer ~= "" then
            entry.item = own_item[entry.item] or entry.item
            look[#look + 1] = entry
            if borrowed ~= nil and Data.find(who, entry.item) == nil then
                look.from = borrowed.key
            end
        end
    end
    return look, body
end

-- What the character wears now, or nil.
function Dress.read()
    local look = Dress.check()
    return look
end

---------------------------------------------------------------------------
-- Putting looks together
---------------------------------------------------------------------------

-- What has to come off for a new piece, by what the new one covers. Everything else: only its own kind.
local REPLACES = { T = "TZYXQ", O = "OXQ", V = "VX", B = "BTZYX", L = "LZYX", Z = "ZYXTLQ", Y = "YZXTLBQ", X = "XZYTLOVBQ" }

local function covers(look, any)
    for _, entry in ipairs(look) do
        if string.find(any, string.sub(entry.layer, 1, 1), 1, true) then
            return true
        end
    end
    return false
end

function Dress.on(look, layer)
    for _, entry in ipairs(look or {}) do
        if entry.layer == layer then
            return entry
        end
    end
    return nil
end

local function add_plain(look, who, layer)
    local item = Data.PLAIN[who][layer]
    look[#look + 1] = { item = item, look = Data.BASE, layer = layer }
end

-- The look with one more piece. A dress that goes away leaves plain clothes behind, not nothing.
function Dress.with(look, who, new)
    local out, off = { from = look.from }, REPLACES[new.layer] or ""
    local lost = false
    for _, entry in ipairs(look) do
        if entry.layer == new.layer or string.find(off, string.sub(entry.layer, 1, 1), 1, true) then
            lost = lost or string.find("ZYX", entry.layer, 1, true) ~= nil
        else
            out[#out + 1] = entry
        end
    end
    out[#out + 1] = { item = new.item, look = new.look, layer = new.layer }
    if not covers(out, "LZYX") then
        add_plain(out, who, "L")
    end
    if not covers(out, "TBZYX") and (who == 2 or lost) then
        add_plain(out, who, "T")
    end
    return out
end

-- The look without a piece, or nil and why it stays on.
function Dress.without(look, who, layer)
    local out = { from = look.from }
    for _, entry in ipairs(look) do
        if entry.layer ~= layer and not (layer == "T" and entry.layer == "Q") then
            out[#out + 1] = entry
        end
    end
    if #out == #look then
        return nil, "Nothing to take off here."
    elseif not covers(out, "LZYX") then
        return nil, "This one cannot come off. Pick another one instead."
    elseif who == 2 and not covers(out, "TBZYX") then
        if layer == "B" then
            return nil, "This one cannot come off. Pick another one instead."
        end
        add_plain(out, who, "B")
    end
    return out
end

-- A whole outfit. Jewelry that the outfit has none of its own of stays on.
function Dress.outfit(look, outfit)
    local out = { from = outfit.from }
    for _, entry in ipairs(outfit) do
        out[#out + 1] = entry
    end
    for _, entry in ipairs(look or {}) do
        if string.find("DJKIW", string.sub(entry.layer, 1, 1), 1, true) and Dress.on(outfit, entry.layer) == nil then
            out[#out + 1] = entry
        end
    end
    return out
end

function Dress.same(a, b)
    if a == nil or b == nil or #a ~= #b then
        return false
    end
    local have = {}
    for _, entry in ipairs(a) do
        have[entry.item] = entry.look
    end
    for _, entry in ipairs(b) do
        if have[entry.item] ~= entry.look then
            return false
        end
    end
    return true
end

-- As text, for the save file and the ready-made outfits: "T1234ABCD.LOOKHASH,L5678EF01".
function Dress.pack(look)
    local out = {}
    for i, entry in ipairs(look) do
        out[i] = entry.layer .. ":" .. entry.item .. (entry.look ~= Data.BASE and "." .. entry.look or "")
    end
    return table.concat(out, ",")
end

function Dress.unpack(text, from)
    local out = { from = from }
    for part in string.gmatch(text, "[^,]+") do
        local layer, item, look = string.match(part, "^(%u%x*):(%x%x%x%x%x%x%x%x)%.?(%x*)$")
        if layer == nil then -- the ready-made outfits have one letter and no colon
            layer, item, look = string.match(part, "^(%u)(%x%x%x%x%x%x%x%x)%.?(%x*)$")
        end
        if layer ~= nil and (look == "" or #look == 8) then
            out[#out + 1] = { layer = layer, item = item, look = look ~= "" and look or Data.BASE }
        end
    end
    return out
end

---------------------------------------------------------------------------
-- The change itself, a step per tick
---------------------------------------------------------------------------

local clock = 0
local wanted = nil                   -- the look asked for last
local job = nil                      -- { look, who, step, age, set, request, borrow }
local next_start = 0
Dress.done, Dress.fails = 0, 0       -- how many changes were put on, and how many were not
Dress.refused = 0                    -- how often borrowed clothes were not to be had
Dress.last = nil                     -- the look on the character now, as far as this knows

local function let_go(loan)
    if loan ~= nil and loan.request ~= nil then
        call("MISC::_RELEASE_OUTFIT_REQUEST", "h->", loan.request)
        loan.request = nil
    end
end

-- The look put on last stays loaded, so it can go on again in a single frame. The ones before it are
-- given back, the newest of them a change later, when surely nothing of it is worn any more.
local ready = nil                    -- { who, key, body, request }
local spent = {}

local function release_request(request)
    call("MISC::_RELEASE_OUTFIT_REQUEST", "h->", request)
end

local function key_of(look)
    return Dress.pack(look) .. "|" .. (look.from or "")
end

local function remember(done)
    if ready ~= nil then
        table.insert(spent, ready.request)
        while #spent > 1 do
            release_request(table.remove(spent, 1))
        end
    end
    ready = { who = done.who, key = key_of(done.look), body = done.body, request = done.request }
end

-- True when this look is loaded for this body and can go on in a single frame.
function Dress.is_ready(look, body)
    return ready ~= nil and ready.body == body and ready.key == key_of(look)
end

-- Puts the look that is still loaded on again, at once. False when it is another look or another body.
function Dress.again(look, body)
    local ped = me()
    if ready == nil or ped == nil or job ~= nil or wanted ~= nil or ready.body ~= body or ready.who ~= Dress.person().who
        or ready.key ~= key_of(look) or call("MISC::_HAS_OUTFIT_REQUEST_LOADED", "h->b", ready.request) ~= true then
        return false
    end
    call("INVENTORY::_APPLY_INVENTORY_ITEM_TO_PED", "h,h,b->b", ped, ready.request, false)
    Dress.last = look
    return true
end

local function stop(why)
    if job ~= nil then
        give_back(job.set)
        let_go(job.borrow)
        if job.request ~= nil and job.request ~= REFUSED then
            release_request(job.request)
        end
        job = nil
    end
    if why ~= nil then
        Dress.problem = why
        Dress.fails = Dress.fails + 1
        log(why)
    end
end

-- Puts a look on as soon as the last change is through. Only the newest one counts.
function Dress.wear(look)
    wanted = look
    Dress.problem = nil
end

-- What the character will wear once everything asked for is through.
function Dress.goal()
    return wanted or job ~= nil and job.look or Dress.last
end

function Dress.busy()
    return wanted ~= nil or job ~= nil
end

-- Clothes only the game's people wear are loaded while one of their outfits is asked for. So an outfit
-- of a model that has the piece is borrowed for as long as the piece is worn, and a while longer.
local MOST_LENT, KEEP_LENT = 4, 10.0
local GIVE_UP_LEND = 10              -- seconds
local MOST_OUTFITS = 60              -- the outfits of a model are called outfit_01, outfit_02 ...
local lent = {}                      -- model -> { request, used }
local no_outfit = {}                 -- models that lend nothing
local tidy_at = 0

local function lend(model)
    if lent[model] ~= nil then
        lent[model].used = clock
        return true
    elseif no_outfit[model] then
        return false
    end
    for i = 1, MOST_OUTFITS do
        local request = call("VISE::_REQUEST_MODEL_OUTFIT", "u64,u32->h", model, vise.joaat(string.format("outfit_%02d", i)))
        if request ~= nil and request ~= REFUSED then
            lent[model] = { request = request, used = clock }
            return true
        end
    end
    no_outfit[model] = true
    return false
end

local function lent_loaded(model)
    return lent[model] == nil or call("MISC::_HAS_OUTFIT_REQUEST_LOADED", "h->b", lent[model].request) == true
end

-- Gives back what neither the worn look nor the last few seconds need.
local function tidy_lent(look, all)
    local needed, count = {}, 0
    for _, entry in ipairs(look or {}) do
        for _, model in ipairs(Data.lenders(entry.item) or {}) do
            needed[model] = true
        end
    end
    for _ in pairs(lent) do
        count = count + 1
    end
    for model, loan in pairs(table.clone(lent)) do
        if all or not needed[model] and (clock - loan.used > KEEP_LENT or count > MOST_LENT) then
            let_go(loan)
            lent[model] = nil
            count = count - 1
        end
    end
end

local function insert(set, entry)
    local item = Data.KITS[entry.item] or entry.item
    local function try(look)
        return call("MISC::_INSERT_OUTFIT_COLLECTION_ITEM", "i32,u64->b", set, "0x" .. look .. item) == true
    end
    if try(entry.look) then
        return true
    elseif Data.lenders(entry.item) ~= nil then
        -- Clothes of the game's people: only the ways that are known, another one comes without its fabric.
        for _, look in ipairs(Data.looks(entry.item) or {}) do
            if look ~= entry.look and try(look) then
                return true
            end
        end
        return false
    end
    for _, look in ipairs(Data.looks(entry.item) or {}) do
        if look ~= entry.look and try(look) then
            return true
        end
    end
    return entry.look ~= Data.BASE and try(Data.BASE)
end

local function begin()
    local look = wanted
    wanted = nil
    next_start = clock + GAP
    job = { look = look, who = Dress.person().who, step = "dress", age = 0 }
    if job.who == nil then
        stop("This only works with Jason or Lucia.")
    elseif look.from ~= nil and (borrowed == nil or borrowed.key ~= look.from) then
        local model, outfit = string.match(look.from, "^(0x%x+):(%x+)$")
        local request = model ~= nil and call("VISE::_REQUEST_MODEL_OUTFIT", "u64,u32->h", model, tonumber(outfit, 16)) or nil
        if request == nil or request == REFUSED then
            stop("The game does not lend out this outfit right now.")
            return
        end
        job.borrow = { key = look.from, request = request }
        job.step = "borrow"
    end
end

local function dress_step()
    local ped = me()
    if ped == nil then
        stop("No character to dress.")
        return
    end
    local set = copy_of(ped)
    if set == nil then
        stop("The game has no room for another set of clothes. Try again in a moment.")
        return
    end
    job.set = set
    local list = pieces_in(set)
    if #list < LEAST_BODY or not sort_out(ped, job.who, list) then
        stop("This character cannot change clothes.")
        return
    end
    local body = 0
    for _, entry in ipairs(list) do
        if entry.layer == "" then
            body = body + 1
        else
            call("MISC::_REMOVE_OUTFIT_COLLECTION_ITEM", "i32,u32->b", set, tonumber(entry.item, 16))
        end
    end
    job.body = body_of(list)
    if body < LEAST_BODY then -- without its body in the set the character would lose it
        stop("This character cannot change clothes.")
        return
    end
    -- Not loaded: borrow it from somebody who wears it, then start again. Two models to try.
    job.tries = job.tries or 0
    local worn, refused, need = { from = job.look.from }, 0, {}
    for _, entry in ipairs(job.look) do
        if insert(set, entry) then
            worn[#worn + 1] = entry
        else
            refused = refused + 1
            local models = Data.lenders(entry.item)
            local model = models ~= nil and models[job.tries + 1] or nil
            if model ~= nil and lend(model) then
                need[#need + 1] = model
            end
            Dress.missing[entry.item] = true
        end
    end
    if refused > 0 and job.tries < 2 then
        for _, entry in ipairs(job.look) do
            if Data.lenders(entry.item) ~= nil then
                Dress.missing[entry.item] = nil
            end
        end
        give_back(set)
        job.set, job.tries = nil, job.tries + 1
        job.step, job.age, job.need = "lend", 0, need
        return
    end
    if refused > 0 then
        for _, entry in ipairs(job.look) do
            if Dress.missing[entry.item] and Data.lenders(entry.item) ~= nil then
                local piece = Data.find(job.who, entry.item)
                log("not to be had: " .. (piece ~= nil and piece.name or "?") .. " " .. entry.item .. "." .. entry.look
                    .. " from " .. table.concat(Data.lenders(entry.item), " "))
                Dress.refused = Dress.refused + 1
            end
        end
    end
    job.refused, job.worn = refused, refused > 0 and worn or job.look
    if refused > 0 and (not covers(worn, "LZYX") or job.who == 2 and not covers(worn, "TBZYX") or refused * 2 > #job.look) then
        stop("The game has not loaded these clothes right now.")
        return
    end
    if call("VISE::_LOAD_OUTFIT_COLLECTION", "i32->b", set) ~= true then
        stop("The game did not take these clothes.")
        return
    end
    job.step, job.age = "load", 0
end

local function load_step()
    job.request = job.request or call("MISC::_GET_APPEARANCE_OF_OUTFIT_COLLECTION", "i32->h", job.set)
    if job.request == nil then
        stop("The clothes could not be loaded.")
        return
    end
    if call("MISC::_HAS_OUTFIT_REQUEST_LOADED", "h->b", job.request) ~= true then
        if job.age > GIVE_UP_LOAD then
            stop("The clothes did not load in time.")
        end
        return
    end
    local ped = me()
    if ped == nil or Dress.person().who ~= job.who then
        stop("The character changed.")
        return
    end
    call("INVENTORY::_APPLY_INVENTORY_ITEM_TO_PED", "h,h,b->b", ped, job.request, false)
    give_back(job.set)
    -- The clothes of another character stay asked for as long as they are worn.
    if job.borrow ~= nil then
        let_go(borrowed)
        borrowed, job.borrow = job.borrow, nil
    elseif borrowed ~= nil and job.look.from ~= borrowed.key then
        let_go(borrowed)
        borrowed = nil
    end
    if job.refused > 0 then
        Dress.problem = job.refused .. (job.refused == 1 and " piece is" or " pieces are") .. " not in the game right now."
    end
    remember(job)
    tidy_lent(job.worn, false)
    Dress.done = Dress.done + 1
    Dress.last = job.worn
    job = nil
end

-- While the game loads (a save, a mission) it reads a lot of clothes itself, and it stops when there is no
-- room left for them. So nothing is borrowed then, and what is not worn goes back at once.
local dark, dark_until = false, 0
local function is_loading()
    if call("CAMERA::IS_SCREEN_FADED_OUT", "->b") == true then
        if not dark then
            dark = true
            for _, loan in pairs(lent) do
                loan.used = -KEEP_LENT
            end
            if job ~= nil and job.step == "lend" then
                wanted = wanted or job.look
                stop()
            end
            tidy_lent(Dress.last, false)
        end
        dark_until = clock + 3
    elseif clock >= dark_until then
        dark = false
    end
    return dark
end

local function needs_loan(look)
    for _, entry in ipairs(look) do
        local models = Data.lenders(entry.item)
        if models ~= nil and models[1] ~= nil and lent[models[1]] == nil then
            return true
        end
    end
    return false
end

function Dress.tick(dt)
    clock = clock + dt
    local loading = is_loading()
    if job ~= nil then
        job.age = job.age + dt
        if job.step == "borrow" then
            if wanted ~= nil then
                stop()
            elseif call("MISC::_HAS_OUTFIT_REQUEST_LOADED", "h->b", job.borrow.request) == true then
                job.step, job.age = "dress", 0
            elseif job.age > GIVE_UP_BORROW then
                stop("The outfit did not load in time.")
            end
        elseif job.step == "lend" then
            local all = true
            for _, model in ipairs(job.need) do
                all = all and lent_loaded(model)
            end
            if wanted ~= nil then
                stop() -- something else was picked meanwhile
            elseif all or job.age > GIVE_UP_LEND then
                job.step, job.age = "dress", 0
            end
        elseif job.step == "dress" then
            dress_step()
        else
            load_step()
        end
    elseif wanted ~= nil and clock >= next_start and not (loading and needs_loan(wanted)) then
        begin()
    elseif Dress.last ~= nil and clock >= tidy_at then
        tidy_at = clock + 5
        tidy_lent(Dress.last, false)
    end
end

-- keep: false when the script goes away. Then clothes of other characters are given back too.
function Dress.stop(keep)
    wanted = nil
    stop()
    for set in pairs(table.clone(held)) do
        give_back(set)
    end
    if not keep then
        let_go(borrowed)
        borrowed = nil
        tidy_lent(nil, true)
        -- The one that is worn stays: its clothes would come off with it.
        for _, request in ipairs(spent) do
            release_request(request)
        end
        spent = {}
    end
end

return Dress
