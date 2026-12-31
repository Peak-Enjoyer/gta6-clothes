-- The wardrobe's pages for the menu of scripts/weapon_loadouts.luau. Nothing here calls the game: the
-- pages only say what to wear (wardrobe_dress) and where to look (wardrobe_view).
--
-- Used like this: local Wardrobe = require("wardrobe_pages")(env). `env` has what the main script shares:
--   screen()                                the menu's screen
--   tell(text, seconds)                     a message
--   ask(from, title, note, yes, done, no)   a yes / no question
--   ask_name(title, value, except, done, list)   the name keyboard; no name twice in `list`
--   ask_text(title, value, done)            the keyboard for a search
--   clean_name(text), leave()               leave: back to the first page

local Data = require("wardrobe_data")
local Dress = require("wardrobe_dress")
local View = require("wardrobe_view")
local make_keep = require("wardrobe_keep")

local MAX_OUTFITS = 25
local TRY_AFTER = 0.22               -- seconds the highlight rests on a piece before it is tried on
local MOST_FOUND = 120               -- search results

return function(env)
    local Wardrobe = { outfits = {} }
    local outfits = Wardrobe.outfits

    local clock = 0
    local who, model = nil, ""       -- 1 Jason, 2 Lucia
    local now = nil                  -- what is really worn (kept), a look
    local before = nil               -- what was worn when the wardrobe was opened
    local try_look, try_at = nil, nil -- a look that goes on in a moment, because the highlight rests on it
    local fails = 0
    local refusals = 0
    local shown = { title = nil, note = nil }
    local home = nil
    local is_open = false            -- the clothes menu
    local was_kept = false           -- your clothes were kept on when the menu was opened
    local Keep = make_keep(function(text)
        vise.log(string.sub("weapon_loadouts: wardrobe: " .. text, 1, 250))
    end)

    -----------------------------------------------------------------------
    -- Saved outfits
    -----------------------------------------------------------------------
    -- { name, who = 1 or 2, model, look }. In the file: { name, who = "Jason", model, from, wear = "T:1234ABCD,..." }

    local function save()
        local out = {}
        for i, outfit in ipairs(outfits) do
            out[i] = { name = outfit.name, who = Dress.NAMES[outfit.who], model = outfit.model, from = outfit.look.from or "",
                wear = Dress.pack(outfit.look) }
        end
        local ok, saved = pcall(vise.storage.set, "outfits", out)
        if not ok or saved ~= true then
            vise.log(string.sub("weapon_loadouts: could not save the outfits: " .. tostring(saved), 1, 250))
            env.tell("NOT saved: the save file is damaged or full. It works until you close the game.", 10)
            return false
        end
        return true
    end

    local function taken(name, except)
        for _, outfit in ipairs(outfits) do
            if outfit ~= except and string.lower(outfit.name) == string.lower(name) then
                return true
            end
        end
        return false
    end

    local function free_name(wanted)
        if not taken(wanted, nil) then
            return wanted
        end
        for i = 2, 99 do
            local name = string.sub(wanted, 1, 21) .. " " .. i
            if not taken(name, nil) then
                return name
            end
        end
        return wanted
    end

    -- Anything damaged is left out, and kept aside so the next save does not lose it.
    function Wardrobe.read_file()
        local ok, raw = pcall(vise.storage.get, "outfits")
        if not ok or raw == nil then
            return
        end
        local bad = 0
        if type(raw) ~= "table" then
            raw, bad = {}, 1
        end
        for _, entry in ipairs(raw) do
            local name = type(entry) == "table" and env.clean_name(entry.name) or nil
            local person = name ~= nil and (entry.who == "Jason" and 1 or entry.who == "Lucia" and 2) or nil
            local from = name ~= nil and type(entry.from) == "string" and string.match(entry.from, "^0x%x+:%x+$") or nil
            local look = name ~= nil and type(entry.wear) == "string" and Dress.unpack(entry.wear, from) or nil
            if name == nil or person == nil or look == nil or #look == 0 or #outfits >= MAX_OUTFITS then
                bad = bad + 1
            else
                outfits[#outfits + 1] = { name = free_name(name), who = person, look = look,
                    model = type(entry.model) == "string" and entry.model or "" }
            end
        end
        if bad > 0 then
            vise.log("weapon_loadouts: damaged outfits in the save file, left out: " .. bad)
            pcall(vise.storage.set, "damaged_outfits", raw)
        end
    end

    -----------------------------------------------------------------------
    -- Trying on and keeping
    -----------------------------------------------------------------------

    local function screen()
        return env.screen()
    end

    local function show(title, note, layer)
        shown.title, shown.note = title, note
        Dress.problem = nil
        View.focus(layer)
    end

    -- The highlight rests: put it on in a moment. nil: back to what is really worn.
    local function try(look, quick)
        try_look = look or now
        try_at = clock + (quick and 0 or TRY_AFTER)
    end

    local function put_back()
        if now ~= nil then
            try(nil, true)
        end
    end

    -- Puts it on, and it stays on: see wardrobe_keep.
    local function keep(look)
        now = look
        try(look, true)
        Keep.choose(who, model, look)
    end

    -- The game's own clothes, and nothing is kept on any more. Your choice is not lost.
    local function wear_games()
        local look = Keep.game_look(who)
        Keep.pause(who)
        if look == nil then
            env.tell("Your outfit is not kept on any more. The game dresses you again next time.", 5)
            return
        end
        now = look
        try(look, true)
        env.tell("Back in the game's outfit.", 3)
    end

    local function wear_mine_again()
        local look = Keep.my_look(who)
        if look ~= nil then
            Keep.note_game(who, model, now)
            keep(look)
            env.tell("Your outfit is on again, and stays on.", 3)
        end
    end

    local function is_worn(item)
        for _, entry in ipairs(now or {}) do
            if entry.item == item then
                return entry
            end
        end
        return nil
    end

    -----------------------------------------------------------------------
    -- Words and colours
    -----------------------------------------------------------------------

    local PAINT = {
        black = { 26, 26, 28 }, white = { 238, 238, 236 }, gray = { 128, 130, 134 }, red = { 190, 34, 38 }, blue = { 44, 88, 178 },
        green = { 52, 122, 62 }, brown = { 104, 70, 44 }, gold = { 212, 170, 70 }, silver = { 190, 194, 200 }, pink = { 236, 130, 172 },
        orange = { 232, 122, 38 }, navy = { 28, 38, 74 }, yellow = { 240, 206, 62 }, olive = { 98, 100, 56 }, cream = { 238, 226, 198 },
        teal = { 24, 132, 134 }, beige = { 212, 192, 160 }, ivory = { 240, 234, 216 }, indigo = { 52, 66, 112 }, purple = { 112, 58, 150 },
        burgundy = { 104, 26, 42 }, sandstone = { 202, 174, 138 }, taupe = { 140, 122, 106 }, lime = { 160, 214, 50 }, cyan = { 52, 190, 214 },
        fuchsia = { 212, 44, 140 }, tan = { 196, 154, 108 }, walnut = { 92, 62, 42 }, charcoal = { 58, 60, 64 }, coral = { 240, 118, 98 },
        aquamarine = { 86, 204, 180 }, aqua = { 72, 200, 204 }, chartreuse = { 178, 212, 44 }, magenta = { 206, 38, 138 }, lilac = { 184, 156, 212 },
        ocher = { 194, 134, 46 }, mint = { 158, 220, 186 }, scarlet = { 206, 32, 40 }, sage = { 150, 162, 130 }, ecru = { 218, 204, 172 },
        chocolate = { 74, 46, 32 }, chestnut = { 122, 66, 42 }, amber = { 226, 150, 40 }, peach = { 246, 184, 148 }, bronze = { 154, 108, 58 },
        khaki = { 164, 148, 104 }, violet = { 122, 76, 180 }, plum = { 98, 42, 84 }, cedar = { 150, 82, 58 }, raspberry = { 186, 34, 84 },
        turquoise = { 52, 190, 184 }, maroon = { 96, 24, 34 }, platinum = { 212, 214, 218 }, camo = { 104, 104, 72 }, rust = { 160, 74, 40 },
        moss = { 98, 108, 64 }, russet = { 140, 74, 44 }, cinnamon = { 162, 92, 52 }, slate = { 96, 108, 122 }, steel = { 122, 134, 146 },
        pewter = { 138, 140, 142 }, gunmetal = { 72, 76, 82 }, anthracite = { 48, 50, 54 }, camel = { 190, 144, 94 }, ginger = { 178, 98, 44 },
        apricot = { 246, 178, 118 }, putty = { 196, 184, 164 }, nude = { 222, 184, 158 }, emerald = { 22, 132, 88 }, tortoiseshell = { 112, 72, 40 },
        denim = { 74, 100, 142 }, almond = { 222, 202, 176 }, rose = { 220, 150, 156 }, tangerine = { 240, 134, 44 }, cherry = { 176, 24, 48 },
    }
    local SHADE = { light = 0.35, pale = 0.5, baby = 0.45, icy = 0.6, soft = 0.3, pastel = 0.45, powder = 0.45, faded = 0.25, stained = 0.1,
        bright = 0.12, dusty = 0.22, muted = 0.12, dark = -0.4, deep = -0.3, midnight = -0.6, rich = -0.15 }
    local swatches = {}

    -- The first colour in a colour's name, as { r, g, b }, or nil ("Dollar Bills Print").
    local function swatch(name)
        if swatches[name] == nil then
            local shade, found = 0, false
            for word in string.gmatch(string.lower(name), "[%a]+") do
                if PAINT[word] ~= nil then
                    local c, goal = PAINT[word], shade > 0 and 255 or 0
                    local s = math.abs(shade)
                    found = { c[1] + (goal - c[1]) * s, c[2] + (goal - c[2]) * s, c[3] + (goal - c[3]) * s }
                    break
                end
                shade = SHADE[word] or shade
            end
            swatches[name] = found
        end
        return swatches[name] or nil
    end

    local function look_name(look, i)
        return Data.LOOK_NAMES[look] or ("Style " .. i)
    end

    local function entry_name(entry)
        if who == nil then
            return entry.item
        end
        local piece = Data.find(who, entry.item)
        return piece ~= nil and piece.name or ("Outfit Piece " .. entry.item)
    end

    -- The worn names of a group, for the first page.
    local function worn_in(layers)
        local names = {}
        for _, entry in ipairs(now or {}) do
            if string.find(layers, string.sub(entry.layer, 1, 1), 1, true) then
                names[#names + 1] = entry_name(entry)
            end
        end
        return names[1] ~= nil and (names[1] .. (#names > 1 and " +" .. (#names - 1) or "")) or "None"
    end

    -----------------------------------------------------------------------
    -- Rows of pieces
    -----------------------------------------------------------------------

    -- The colour and style a piece shows: the worn one, else the one picked last, else the first.
    local function settle(piece)
        if piece.at == nil then
            piece.at, piece.style = 1, 1
            for i, item in ipairs(piece.items) do
                local entry = is_worn(item.item)
                if entry ~= nil then
                    piece.at = i
                    for k, look in ipairs(Data.looks(item.item) or {}) do
                        if look == entry.look then
                            piece.style = k
                        end
                    end
                end
            end
        end
    end

    -- Borrowed clothes that turned out not to be had are left out of the list.
    local function gone(item)
        return Dress.missing[item] and Data.lenders(item) ~= nil
    end

    local function all_gone(piece)
        for _, item in ipairs(piece.items) do
            if not gone(item.item) then
                return false
            end
        end
        return true
    end

    local function step_on(piece, dir)
        for _ = 1, #piece.items do
            piece.at = (piece.at - 1 + dir) % #piece.items + 1
            if not gone(piece.items[piece.at].item) then
                break
            end
        end
        piece.style = 1
    end

    local function entry_of(piece)
        settle(piece)
        if gone(piece.items[piece.at].item) and not all_gone(piece) then
            step_on(piece, 1)
        end
        local item = piece.items[piece.at].item
        local looks = Data.looks(item)
        return { item = item, layer = piece.layer, look = looks ~= nil and (looks[piece.style] or looks[1]) or Data.BASE }, looks
    end

    local function piece_note(piece, place)
        local entry, looks = entry_of(piece)
        local parts = {}
        local color = Data.color(piece.items[piece.at].color)
        if color ~= "" then
            parts[1] = color
        end
        if #piece.items > 1 then
            parts[#parts + 1] = piece.at .. " of " .. #piece.items
        end
        if looks ~= nil and #looks > 1 then
            parts[#parts + 1] = look_name(entry.look, piece.style)
        end
        if Dress.missing[entry.item] then
            parts = { "Not in the game right now" }
        elseif is_worn(entry.item) ~= nil and is_worn(entry.item).look == entry.look then
            parts[#parts + 1] = "wearing it"
        elseif place ~= nil then
            parts[#parts + 1] = place
        end
        return table.concat(parts, ", ")
    end

    local function piece_worn(piece)
        for _, item in ipairs(piece.items) do
            if is_worn(item.item) ~= nil then
                return true
            end
        end
        return false
    end

    local function try_piece(piece, place, quick)
        local entry = entry_of(piece)
        show(piece.name, piece_note(piece, place), piece.layer)
        if now ~= nil and not Dress.missing[entry.item] then
            try(Dress.with(now, who, entry), quick)
        else
            try(nil, quick) -- not the piece before it: that would look like this one
        end
    end

    -- One row. Left and right change the colour, A keeps it.
    local function piece_row(page, piece, place)
        settle(piece)
        local entry = entry_of(piece)
        return {
            id = piece, label = piece.name, piece = piece, place = place, mark = piece_worn(piece), dim = Dress.missing[entry.item],
            value = #piece.items > 1 and piece.at .. "/" .. #piece.items or nil, swatch = swatch(Data.color(piece.items[piece.at].color)),
            side = #piece.items > 1 and function(_, dir)
                step_on(piece, dir)
                page.dirty = true
                try_piece(piece, place, false)
            end or nil,
            accept = function()
                local new = entry_of(piece)
                if now == nil then
                    return
                elseif Dress.missing[new.item] then
                    env.tell("The game has not loaded this piece right now.")
                    return
                end
                keep(Dress.with(now, who, new))
                page.dirty = true
                show(piece.name, piece_note(piece, place), piece.layer)
            end,
        }
    end

    local function next_style(page, row)
        if row == nil or row.piece == nil then
            return
        end
        local _, looks = entry_of(row.piece)
        if looks == nil or #looks < 2 then
            env.tell("This one can only be worn one way.", 2)
            return
        end
        row.piece.style = row.piece.style % #looks + 1
        page.dirty = true
        try_piece(row.piece, row.place, true)
    end

    local function take_off(page, layer, name)
        local look, why = Dress.without(now or {}, who, layer)
        if look == nil then
            env.tell(why, 3)
            return
        end
        keep(look)
        page.dirty = true
        show(name, "Taken off", layer)
    end

    local function hover_piece(row)
        if row == nil then
            return
        elseif row.piece ~= nil then
            try_piece(row.piece, row.place, false)
        else
            show(row.title, row.about, row.layer)
            try(nil, false)
        end
    end

    local function piece_hints(page, row)
        local hints = {}
        if page.strip ~= nil then
            hints[1] = { "tab_right", "Category" }
        end
        hints[#hints + 1] = { "accept", "Wear" }
        local looks = row ~= nil and row.piece ~= nil and Data.looks(row.piece.items[row.piece.at or 1].item) or nil
        if looks ~= nil and #looks > 1 then
            hints[#hints + 1] = { "extra", "Style" }
        end
        hints[#hints + 1] = { "alt", "Take Off" }
        hints[#hints + 1] = { "back", "Back" }
        return hints
    end

    -----------------------------------------------------------------------
    -- Pages
    -----------------------------------------------------------------------

    -- Every part of a group in a column of its own, its pieces in the list.
    local function open_group(group)
        local subs, names, counts = {}, {}, {}
        for _, sub in ipairs(group.subs) do
            if Data.has(who, sub.id) then
                subs[#subs + 1], names[#names + 1] = sub, sub.name
                counts[#counts + 1] = Data.count(who, sub.id)
            end
        end
        local page
        page = {
            title = group.name, long = true, strip = { names = names, counts = counts, at = math.min(group.last or 1, #subs) },
            rows = function(self)
                local pieces = Data.pieces(who, subs[self.strip.at].id)
                local rows = {}
                local layer, worn = nil, nil
                for _, piece in ipairs(pieces) do
                    if worn == nil and piece.layer ~= layer and #piece.layer == 1 then
                        layer = piece.layer
                        worn = Dress.on(now, layer)
                    end
                end
                if worn ~= nil and Dress.without(now, who, worn.layer) ~= nil then
                    layer = worn.layer
                    rows[1] = { id = "off", label = "Take Off", value = entry_name(worn), title = entry_name(worn), about = "Wearing it now", layer = layer,
                        accept = function() take_off(self, layer, "") end }
                end
                for i, piece in ipairs(pieces) do
                    if not all_gone(piece) then
                        rows[#rows + 1] = piece_row(self, piece, i .. " of " .. #pieces .. " in " .. subs[self.strip.at].name)
                    end
                end
                return rows
            end,
            on_tab = function(self, dir)
                self.strip.at = (self.strip.at - 1 + dir) % #subs + 1
                group.last, self.last = self.strip.at, nil
                screen():go(self, dir)
            end,
            on_hover = function(self, row)
                self.hints = piece_hints(self, row)
                hover_piece(row)
            end,
            on_extra = next_style,
            on_alt = function(self, row)
                local layer = row ~= nil and (row.piece ~= nil and row.piece.layer or row.layer) or nil
                if layer ~= nil then
                    take_off(self, layer, "")
                end
            end,
            on_back = function()
                put_back()
                screen():go(home, -1)
            end,
        }
        -- Start at what is worn.
        for _, entry in ipairs(group.last == nil and now or {}) do
            local worn = Data.find(who, entry.item)
            for i, sub in ipairs(worn ~= nil and page.keep == nil and subs or {}) do
                if sub.id == worn.sub then
                    page.strip.at = i
                    for _, piece in ipairs(Data.pieces(who, sub.id)) do
                        if piece.name == worn.name and piece.layer == worn.layer then
                            page.keep = piece
                        end
                    end
                end
            end
        end
        screen():go(page, 1)
    end

    local function open_search()
        env.ask_text("Search clothes", "", function(words)
            local found = Data.search(who, words, MOST_FOUND)
            if #found == 0 then
                env.tell("Nothing found for \"" .. words .. "\".", 4)
                return
            end
            local page
            page = {
                title = "\"" .. words .. "\"", long = true,
                note = #found .. (#found >= MOST_FOUND and " or more" or "") .. (#found == 1 and " piece" or " pieces") .. " found",
                rows = function(self)
                    local rows = {}
                    for i, hit in ipairs(found) do
                        if hit.at ~= nil and hit.piece.at == nil then
                            hit.piece.at, hit.piece.style = hit.at, 1
                        end
                        rows[i] = piece_row(self, hit.piece, hit.sub.name)
                    end
                    return rows
                end,
                on_hover = function(self, row)
                    self.hints = piece_hints(self, row)
                    hover_piece(row)
                end,
                on_extra = next_style,
                on_alt = function(self, row)
                    if row ~= nil then
                        take_off(self, row.piece.layer, "")
                    end
                end,
                on_back = function()
                    put_back()
                    screen():go(home, -1)
                end,
            }
            screen():go(page, 1)
        end)
    end

    local ready_at = 1
    local function open_ready()
        local groups, names, counts = {}, {}, {}
        for _, group in ipairs(Data.OUTFIT_GROUPS) do
            local list = Data.outfits(who, group.id)
            if #list > 0 then
                groups[#groups + 1], names[#names + 1], counts[#counts + 1] = list, group.name, #list
            end
        end
        local page
        page = {
            title = "Ready-Made Outfits", long = true, strip = { names = names, counts = counts, at = math.min(ready_at, #groups) },
            hints = { { "tab_right", "Category" }, { "accept", "Wear" }, { "btn_rs", "Turn" }, { "back", "Back" } },
            rows = function(self)
                local rows = {}
                for i, outfit in ipairs(groups[self.strip.at]) do
                    outfit.look = outfit.look or Dress.unpack(outfit.wear, outfit.from)
                    local full = Dress.outfit(now, outfit.look)
                    rows[i] = {
                        id = outfit.name, label = outfit.name, mark = Dress.same(now, full), look = outfit.look,
                        about = (outfit.from ~= nil and "Worn by the game's own people" or "Made of shop clothes") .. ", " .. i .. " of " .. #groups[self.strip.at],
                        accept = function()
                            keep(Dress.outfit(now, outfit.look))
                            self.dirty = true
                            env.tell("Wearing \"" .. outfit.name .. "\".", 3)
                        end,
                    }
                end
                return rows
            end,
            on_tab = function(self, dir)
                self.strip.at = (self.strip.at - 1 + dir) % #groups + 1
                ready_at, self.last = self.strip.at, nil
                screen():go(self, dir)
            end,
            on_hover = function(_, row)
                if row ~= nil then
                    show(row.label, row.about, nil)
                    try(Dress.outfit(now, row.look), false)
                end
            end,
            on_back = function()
                put_back()
                screen():go(home, -1)
            end,
        }
        screen():go(page, 1)
    end

    -- Saved outfits -------------------------------------------------------

    local function wear_saved(outfit)
        if outfit.who ~= who then
            env.tell("\"" .. outfit.name .. "\" is made for " .. Dress.NAMES[outfit.who] .. ". Play as " .. Dress.NAMES[outfit.who] .. " to wear it.", 5)
            return
        end
        local function wear()
            keep(outfit.look)
            home.dirty = true
            env.tell("Wearing \"" .. outfit.name .. "\".", 3)
        end
        if outfit.model ~= "" and model ~= "" and outfit.model ~= model then
            env.ask(home, "Another Body?", "This outfit was saved on another body model. It may not fit.", "Wear It Anyway", function()
                wear()
                screen():go(home, -1)
            end, "Leave It")
            return
        end
        wear()
    end

    local function save_current()
        if #outfits >= MAX_OUTFITS then
            env.tell("All " .. MAX_OUTFITS .. " outfits are used. Delete or overwrite one first.")
            return
        end
        env.ask_name("Name this outfit", free_name("Outfit " .. (#outfits + 1)), nil, function(name)
            local outfit = { name = name, who = who, model = model, look = now }
            outfits[#outfits + 1] = outfit
            if save() then
                env.tell("Saved \"" .. name .. "\" with " .. #now .. " pieces.")
            end
            home.keep, home.dirty = outfit, true
        end, outfits)
    end

    local function open_options(outfit)
        local page
        local function back()
            home.keep = outfit
            screen():go(home, -1)
        end
        page = {
            title = outfit.name, note = Dress.NAMES[outfit.who] .. ", " .. #outfit.look .. " pieces",
            rows = function()
                return {
                    { id = "wear", label = "Wear", accept = function()
                        back()
                        wear_saved(outfit)
                    end },
                    { id = "over", label = "Overwrite With Current Outfit", accept = function()
                        env.ask(page, "Overwrite?", outfit.name .. " will be replaced by what you wear", "Overwrite", function()
                            outfit.who, outfit.model, outfit.look = who, model, now
                            if save() then
                                env.tell("\"" .. outfit.name .. "\" now is what you wear.")
                            end
                            back()
                        end)
                    end },
                    { id = "name", label = "Rename", accept = function()
                        env.ask_name("Rename outfit", outfit.name, outfit, function(name)
                            outfit.name, page.title = name, name
                            save()
                        end, outfits)
                    end },
                    { id = "delete", label = "Delete", accept = function()
                        env.ask(page, "Delete?", outfit.name .. " will be gone for good", "Delete", function()
                            local at = table.find(outfits, outfit)
                            if at ~= nil then
                                table.remove(outfits, at)
                            end
                            if save() then
                                env.tell("Deleted \"" .. outfit.name .. "\".")
                            end
                            home.keep = outfits[1] or "save"
                            screen():go(home, -1)
                        end)
                    end },
                }
            end,
            on_hover = function() end,
            on_back = back,
        }
        screen():go(page, 1)
    end

    -- The first page ------------------------------------------------------

    local FOCUS = { tops = "T", bottoms = "L", shoes = "F", head = "H", masks = "M", glasses = "G" }
    local COVERS = { tops = "TOVB", bottoms = "L", shoes = "FS", head = "H", masks = "M", glasses = "G", extras = "WNKIDJUPEAQ", full = "ZYX" }

    local function clothes_rows()
        local rows = { { id = "ready", label = "Ready-Made Outfits", value = "Military, Hood ...", accept = open_ready, title = "Ready-Made Outfits",
            about = "Military, hood, gangs, police" } }
        for _, group in ipairs(Data.GROUPS) do
            local any = false
            for _, sub in ipairs(group.subs) do
                any = any or Data.has(who, sub.id)
            end
            if any then
                local worn = worn_in(COVERS[group.id])
                rows[#rows + 1] = { id = group.id, label = group.name, value = worn, title = group.name, about = worn ~= "None" and worn or nil,
                    layer = FOCUS[group.id], accept = function() open_group(group) end }
            end
        end
        rows[#rows + 1] = { header = true, label = "Your Outfit" }
        if Keep.is_on(who) then
            rows[#rows + 1] = { id = "kept", label = "Back To The Game's Outfit", value = "Yours stays on", title = "Your outfit stays on",
                about = "In missions and after a restart. This takes it off", accept = function()
                    wear_games()
                    home.dirty = true
                end }
        else
            local look = Keep.my_look(who)
            rows[#rows + 1] = { id = "kept", label = "Wear My Outfit Again", value = "The game's outfit", dim = look == nil, title = "The game's outfit",
                about = look ~= nil and "This puts yours back on, and it stays on" or "Pick any clothes and they stay on", accept = function()
                    if look ~= nil then
                        wear_mine_again()
                        home.dirty = true
                    else
                        env.tell("Pick any clothes first. They stay on.", 3)
                    end
                end }
        end
        rows[#rows + 1] = { header = true, label = "More" }
        rows[#rows + 1] = { id = "search", label = "Search All Clothes", accept = open_search, title = "Search", about = "By name, kind or color" }
        local changed = not Dress.same(now, before)
        rows[#rows + 1] = { id = "undo", label = "Undo My Changes", dim = not changed, title = "Undo My Changes",
            about = changed and "Back to what you wore before you opened the wardrobe" or "You have not changed anything yet",
            accept = function()
                if changed then
                    keep(before)
                    if not was_kept then
                        Keep.pause(who)
                    end
                    home.dirty = true
                    env.tell("Back to what you wore before.", 3)
                else
                    env.tell("You have not changed anything yet.", 2)
                end
            end }
        return rows
    end

    local function outfit_rows()
        local rows = {}
        for i, outfit in ipairs(outfits) do
            rows[i] = { id = outfit, label = outfit.name, value = Dress.NAMES[outfit.who], outfit = outfit, dim = outfit.who ~= who,
                mark = outfit.who == who and Dress.same(now, outfit.look), title = outfit.name,
                about = outfit.who == who and #outfit.look .. " pieces" or "Only for " .. Dress.NAMES[outfit.who],
                accept = function() wear_saved(outfit) end }
        end
        rows[#rows + 1] = { header = true, label = #outfits .. " of " .. MAX_OUTFITS .. " used" }
        rows[#rows + 1] = { id = "save", label = "Save Current Outfit", accept = save_current, title = "What you wear now",
            about = now ~= nil and #now .. " pieces" or nil }
        return rows
    end

    local CLOTHES_HINTS = { { "tab_right", "My Outfits" }, { "accept", "Open" }, { "btn_rs", "Turn" }, { "back", "Back" } }
    local OUTFIT_HINTS = { { "tab_right", "Clothes" }, { "accept", "Wear" }, { "alt", "Options" }, { "back", "Back" } }
    home = {
        title = "Clothes", tabs = { "Shop", "My Outfits" }, tab = 1, hints = CLOTHES_HINTS,
        rows = function(self)
            self.hints = self.tab == 1 and CLOTHES_HINTS or OUTFIT_HINTS
            if now == nil or who == nil then
                return { { id = "none", label = "Reading what you wear ...", dim = true } }
            end
            return self.tab == 1 and clothes_rows() or outfit_rows()
        end,
        on_tab = function(self, dir)
            put_back()
            self.tab = 3 - self.tab
            self.last = nil
            screen():go(self, dir)
        end,
        on_hover = function(_, row)
            if row == nil then
                return
            end
            show(row.title, row.about, row.layer)
            if row.outfit ~= nil and row.outfit.who == who then
                try(row.outfit.look, false)
            else
                put_back()
            end
        end,
        on_alt = function(_, row)
            if row ~= nil and row.outfit ~= nil then
                put_back()
                open_options(row.outfit)
            end
        end,
        on_back = function()
            put_back()
            env.leave()
        end,
    }

    -----------------------------------------------------------------------
    -- What the main script calls
    -----------------------------------------------------------------------

    local read_at, reads = nil, 0

    -- Forgets the picked colours, so the worn ones show again.
    local function fresh_picks()
        for person = 1, 2 do
            for _, group in ipairs(Data.GROUPS) do
                group.last = nil
                for _, sub in ipairs(group.subs) do
                    if Data.is_open(person, sub.id) then
                        for _, piece in ipairs(Data.pieces(person, sub.id)) do
                            piece.at, piece.style = nil, nil
                        end
                    end
                end
            end
        end
    end

    function Wardrobe.open(dir)
        is_open = true
        now, before, try_look, try_at = nil, nil, nil, nil
        who = nil
        read_at, reads = clock, 0
        table.clear(Dress.missing)
        fresh_picks()
        show(nil, nil, nil)
        View.open()
        home.tab, home.last = 1, nil
        screen():go(home, dir)
    end

    -- What was only tried on comes off; this goes on after the menu is closed.
    function Wardrobe.close()
        is_open = false
        put_back()
        if try_at ~= nil then
            try_at = clock
        end
        View.close()
        read_at = nil
    end

    -- A saved outfit from outside the menu.
    function Wardrobe.wear_now(outfit)
        local person = Dress.person()
        if person.who ~= outfit.who then
            env.tell("\"" .. outfit.name .. "\" is made for " .. Dress.NAMES[outfit.who] .. ".", 5)
            return
        elseif outfit.model ~= "" and person.model ~= "" and outfit.model ~= person.model then
            env.tell("\"" .. outfit.name .. "\" was saved on another body model. Wear it from the menu.", 5)
            return
        end
        Dress.wear(outfit.look)
        Keep.choose(person.who, person.model, outfit.look)
        env.tell("Wearing \"" .. outfit.name .. "\".", 4)
    end

    function Wardrobe.info()
        local note = shown.note
        if Dress.problem ~= nil then
            note = Dress.problem
        elseif View.message ~= nil and shown.note == nil then
            note = View.message
        end
        return { title = shown.title, note = note, count = 0, at = 0 }
    end

    function Wardrobe.input(turn, lean, closer, dt)
        View.input(turn, lean, closer, dt)
    end

    function Wardrobe.tick(dt, center, aspect)
        clock = clock + dt
        View.center, View.aspect = center, aspect
        View.tick(dt)
        if read_at ~= nil and clock >= read_at and not Dress.busy() then
            read_at = nil
            local person = Dress.person()
            who, model = person.who, person.model
            now = Keep.whole(who, Dress.read())
            before, Dress.last, fails = now, now, Dress.fails
            was_kept = Keep.is_on(who)
            Keep.note_game(who, model, now)
            reads = reads + 1
            if now ~= nil then
                home.dirty = true
                screen():refresh()
                screen():hover()
            elseif reads < 5 then
                read_at = clock + 0.4
            else
                show("Clothes", who == nil and "This only works with Jason or Lucia" or "What you wear could not be read", nil)
            end
        end
        if try_at ~= nil and clock >= try_at then
            try_at = nil
            local look = try_look
            if look ~= nil and not Dress.same(look, Dress.goal()) then
                Dress.wear(look)
            end
        end
        Dress.tick(dt)
        Keep.tick(dt, is_open or try_at ~= nil)
        if Dress.refused ~= refusals then
            refusals = Dress.refused
            if is_open and screen().is_open and screen().page ~= nil then
                screen().page.dirty = true
            end
        end
        if Dress.fails ~= fails and now ~= nil then
            fails = Dress.fails
            -- Kept, but the game would not have it: go by what is really worn.
            if not Dress.same(now, Dress.last) and not Dress.busy() then
                now = Dress.read() or now
                Dress.last = now
                -- Picked in the menu and refused: what is worn is what stays on, not the refused one.
                if is_open and Keep.is_on(who) then
                    Keep.choose(who, model, now)
                end
                if screen().is_open and screen().page ~= nil then
                    screen().page.dirty = true
                end
            end
        end
    end

    function Wardrobe.stop()
        View.close()
        Dress.stop(false)
    end

    Wardrobe.home = home
    return Wardrobe
end
