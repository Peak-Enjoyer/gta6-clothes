-- Keeps the chosen clothes on, for the wardrobe of scripts/weapon_loadouts.luau.
--
-- What you pick in the clothes menu stays on: through missions, cutscenes, a death, a change of
-- character, a save and a restart. The game still dresses its characters whenever it wants to; this
-- looks at what is really worn and puts your clothes back on at once, from a copy that stays loaded.
-- What the game wanted you to wear is remembered, for the button that goes back to it.
--
-- Used like this: local Keep = require("wardrobe_keep")(log). Only from vise.on_tick, except the start.

local Data = require("wardrobe_data")
local Dress = require("wardrobe_dress")

local LOOK_EVERY = 0.2               -- seconds between two looks at what is worn
local WATCH_CLOSELY = 4.0            -- seconds of looking every frame after something that changes clothes
local WAIT_LIGHT = 3.0               -- a hat, mask or glasses the game changed: this long before they go back
local MOST_A_MINUTE = 12             -- when the game insists more often than this, rest for a while
local REST = 15.0
local AFTER_REFUSAL = 2.0           -- the clothes were not loaded: this long before the next try
local PREPARE_EVERY = 20.0           -- the loaded copy is made again at most this often

local TRIES, TRIES_MAIN = 2, 4       -- put on this often and still not there: the rest does not leave room for it

local MAIN = "TOVBLZYXFS"            -- layers that count at once: everything but hats, masks, glasses, jewelry

return function(log)
    local Keep = {}

    -- [1] Jason, [2] Lucia: { on = true, model, look } and what the game dressed them in { model, look }
    local mine, games = {}, {}

    local clock, next_look, close_until = 0, 0, 0
    local last = { ped = nil, mission = nil, scene = nil, dark = nil, who = nil }
    local light_since = nil
    local times = {}
    local check_after = nil          -- a moment after an instant change: did it work?
    local prepare_at = 3.0
    local stuck = {}                 -- piece -> how often it was put on without showing up, such as glasses under a full mask
    local fails = 0

    -- Two pieces of the shop can be the same clothes: compare what is really put on.
    local function same_as(item)
        return Data.KITS[item] or item
    end

    -----------------------------------------------------------------------
    -- The save file: { Jason = { on, model, from, wear }, Lucia = ... }
    -----------------------------------------------------------------------

    local function save()
        for name, list in pairs({ kept_outfit = mine, game_outfit = games }) do
            local out = {}
            for who = 1, 2 do
                local entry = list[who]
                if entry ~= nil then
                    out[Dress.NAMES[who]] = { on = entry.on == true, model = entry.model, from = entry.look.from or "",
                        wear = Dress.pack(entry.look) }
                end
            end
            local ok, saved = pcall(vise.storage.set, name, out)
            if not ok or saved ~= true then
                log("could not save the kept clothes: " .. tostring(saved))
            end
        end
    end

    local function read(name, list)
        local ok, raw = pcall(vise.storage.get, name)
        for who = 1, 2 do
            local entry = ok and type(raw) == "table" and raw[Dress.NAMES[who]] or nil
            if type(entry) == "table" and type(entry.wear) == "string" then
                local from = type(entry.from) == "string" and string.match(entry.from, "^0x%x+:%x+$") or nil
                local look = Dress.unpack(entry.wear, from)
                if #look > 0 then
                    list[who] = { on = entry.on == true, model = type(entry.model) == "string" and entry.model or "", look = look }
                end
            end
        end
    end

    read("kept_outfit", mine)
    read("game_outfit", games)
    for who = 1, 2 do
        if mine[who] ~= nil then
            log(Dress.NAMES[who] .. "'s last outfit read from the file: " .. #mine[who].look .. " pieces, "
                .. (mine[who].on and "stays on" or "not kept on"))
        end
    end

    -----------------------------------------------------------------------
    -- Choosing
    -----------------------------------------------------------------------

    function Keep.is_on(who)
        return who ~= nil and mine[who] ~= nil and mine[who].on == true
    end

    -- What the game dressed the character in, or nil.
    function Keep.game_look(who)
        return who ~= nil and games[who] ~= nil and games[who].look or nil
    end

    function Keep.my_look(who)
        return who ~= nil and mine[who] ~= nil and mine[who].look or nil
    end

    -- Remembers the game's own clothes, as long as yours are not on.
    function Keep.note_game(who, model, look)
        if who ~= nil and look ~= nil and not Keep.is_on(who) then
            games[who] = { model = model, look = look }
            save()
        end
    end

    -- These clothes stay on from now on.
    function Keep.choose(who, model, look)
        if who == nil or look == nil then
            return
        end
        mine[who] = { on = true, model = model, look = look }
        times, light_since, check_after, stuck = {}, nil, nil, {}
        save()
    end

    -- Stops keeping them on. The choice itself is not lost.
    function Keep.pause(who)
        if who ~= nil and mine[who] ~= nil then
            mine[who].on = false
            save()
        end
    end

    -----------------------------------------------------------------------
    -- Keeping them on
    -----------------------------------------------------------------------

    local function flag(name)
        local ok, value = pcall(vise.native.call, name, "->b")
        return ok and value == true
    end

    -- Everything after which the game may have dressed the character again.
    local function something_happened(person)
        local ok, ped = pcall(vise.native.call, "PLAYER::PLAYER_PED_ID", "->h")
        local now = {
            ped = ok and ped or nil, who = person.who,
            mission = flag("VISE::_IS_MISSION_ACTIVE"), scene = flag("ANIMSCENE::_IS_CUTSCENE_PLAYING"),
            dark = flag("CAMERA::IS_SCREEN_FADED_OUT"),
        }
        local changed = false
        for _, name in ipairs({ "ped", "who", "mission", "scene", "dark" }) do
            changed = changed or now[name] ~= last[name]
        end
        if now.who ~= last.who or now.mission ~= last.mission then
            stuck = {}
        end
        last = now
        return changed
    end

    local function is_main(entry)
        return string.find(MAIN, string.sub(entry.layer, 1, 1), 1, true) ~= nil
    end

    local function given_up(entry)
        return (stuck[same_as(entry.item)] or 0) >= (is_main(entry) and TRIES_MAIN or TRIES)
    end

    -- Before they are put on again: counts the pieces that are not there.
    local function count_try(look, worn)
        local on = {}
        for _, entry in ipairs(worn) do
            on[same_as(entry.item)] = true
        end
        for _, entry in ipairs(look) do
            local item = same_as(entry.item)
            if not on[item] and not Dress.missing[entry.item] and not given_up(entry) then
                stuck[item] = (stuck[item] or 0) + 1
                if given_up(entry) then
                    local piece = Data.find(last.who, entry.item)
                    log((piece ~= nil and piece.name or "piece " .. entry.item) .. " (" .. entry.layer
                        .. ") does not go with the rest of the outfit: one last try")
                end
            end
        end
    end

    -- "main" when clothes are wrong, "light" when only a hat, mask, glasses or jewelry are, else nil.
    local function wrong(look, worn)
        local on, wanted, light = {}, {}, false
        for _, entry in ipairs(worn) do
            on[same_as(entry.item)] = true
        end
        for _, entry in ipairs(look) do
            wanted[same_as(entry.item)] = true
            if on[same_as(entry.item)] then
                stuck[same_as(entry.item)] = nil
            elseif not Dress.missing[entry.item] and not given_up(entry) then
                if is_main(entry) then
                    return "main"
                end
                light = true
            end
        end
        for _, entry in ipairs(worn) do
            if not wanted[same_as(entry.item)] and is_main(entry) then
                return "main"
            end
        end
        return light and "light" or nil
    end

    -- What is worn, with the pieces that only have no room at the moment: the cap comes back when the
    -- full mask over it is changed.
    function Keep.whole(who, worn)
        if worn ~= nil and Keep.is_on(who) and next(stuck) ~= nil and wrong(mine[who].look, worn) == nil then
            return mine[who].look
        end
        return worn
    end

    -- A whole outfit of the game, not yours with one thing changed.
    local function from_the_game(look, worn)
        local wanted, same = {}, 0
        for _, entry in ipairs(look) do
            wanted[same_as(entry.item)] = true
        end
        for _, entry in ipairs(worn) do
            same = same + (wanted[same_as(entry.item)] and 1 or 0)
        end
        return #worn >= 2 and same * 2 < #worn
    end

    local function too_often()
        for i = #times, 1, -1 do
            if clock - times[i] > 60 then
                table.remove(times, i)
            end
        end
        return #times >= MOST_A_MINUTE
    end

    -- busy: the clothes menu is open, so nothing is put back on.
    function Keep.tick(dt, busy)
        clock = clock + dt
        if not Keep.is_on(1) and not Keep.is_on(2) then
            return
        end
        if busy or Dress.busy() then
            next_look = clock + 0.1
            return
        end
        if Dress.fails ~= fails then
            fails = Dress.fails
            next_look = clock + AFTER_REFUSAL
        end
        if clock < next_look then
            return
        end
        local person = Dress.person()
        if something_happened(person) then
            close_until = clock + WATCH_CLOSELY
        end
        next_look = clock < close_until and clock or clock + LOOK_EVERY
        local who = person.who
        if not Keep.is_on(who) then
            return
        end
        local entry = mine[who]
        if entry.model ~= "" and person.model ~= "" and entry.model ~= person.model then
            return -- another body: these clothes were not made for it
        end
        local worn, body = Dress.check()
        if worn == nil then
            return -- the character is being built or loaded
        end
        local kind = wrong(entry.look, worn)
        if kind == nil then
            light_since, check_after = nil, nil
            -- All is well: make sure the copy for the next time is loaded (after a restart, a haircut).
            if clock >= prepare_at and clock >= close_until and not Dress.is_ready(entry.look, body) then
                prepare_at = clock + PREPARE_EVERY
                Dress.wear(entry.look)
            end
            return
        elseif kind == "light" then
            light_since = light_since or clock
            if clock - light_since < WAIT_LIGHT then
                return
            end
        end
        if check_after ~= nil and clock < check_after then
            return
        end
        if too_often() then
            next_look = clock + REST
            log("the game changes the clothes again and again: waiting a moment")
            return
        end
        if kind == "main" and from_the_game(entry.look, worn) then
            games[who] = { model = person.model, look = worn }
            save()
        end
        times[#times + 1] = clock
        light_since = nil
        count_try(entry.look, worn)
        -- From the copy that is still loaded: on in this very frame. Else the usual way.
        if check_after == nil and Dress.again(entry.look, body) then
            check_after = clock + 0.4
            log("your clothes are back on at once")
        else
            check_after = nil
            Dress.wear(entry.look)
            log("your clothes are going back on")
        end
    end

    return Keep
end
