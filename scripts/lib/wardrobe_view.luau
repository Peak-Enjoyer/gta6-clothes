-- The live view of the wardrobe of scripts/weapon_loadouts.luau: a camera in front of your own
-- character. It goes to the place that is being dressed: the head for hats, the feet for shoes.
--
-- View.open() / View.close()       start and stop it
-- View.focus(layer)                what to look at, by what a piece covers (see wardrobe_data), or nil
-- View.tick(dt)                    once per script tick
-- View.input(turn, lean, zoom, dt) the player's own turning, moving up and down and zooming, -1..1

local View = {}

local ROT_ORDER = 2
local SCRIPTED_CAMERA = vise.joaat("DEFAULT_SCRIPTED_CAMERA")
local HUD_ENABLED = "0xE51744387071BD00" -- the switch VISE's photo_mode_director uses
local LENS = 38                -- degrees; a wall behind the camera makes it wider
local WIDEST = 80

View.center = 0.5              -- where the character stands, as a share of the screen's width
View.aspect = 16 / 9
View.message = nil             -- why there is no view, or nil

local reported = {}
local function call(name, sig, ...)
    local ok, a, b, c = pcall(vise.native.call, name, sig, ...)
    if not ok then
        if not reported[name] then
            reported[name] = true
            vise.log(string.sub("weapon_loadouts: wardrobe view: " .. name .. " failed: " .. tostring(a), 1, 250))
        end
        return nil
    end
    return a, b, c
end

local function me()
    local ped = call("PLAYER::PLAYER_PED_ID", "->h")
    return ped ~= nil and vise.native.handle_valid(ped) and ped or nil
end

local function ease(a, b, speed, dt)
    return a + (b - a) * (1 - math.exp(-speed * dt))
end

-- Metres from the middle of the body, and how many metres of the picture's height to show.
local WHOLE = { z = -0.08, height = 2.3 }
local PLACES = {
    T = { z = 0.27, height = 1.25 }, O = { z = 0.2, height = 1.45 }, V = { z = 0.27, height = 1.25 },
    B = { z = 0.27, height = 1.15 }, A = { z = 0.27, height = 1.25 }, L = { z = -0.42, height = 1.35 },
    F = { z = -0.8, height = 0.8 }, S = { z = -0.75, height = 0.9 }, H = { z = 0.68, height = 0.7 },
    M = { z = 0.62, height = 0.6 }, G = { z = 0.64, height = 0.55 }, E = { z = 0.64, height = 0.6 },
    J = { z = 0.6, height = 0.4 }, D = { z = 0.62, height = 0.5 }, N = { z = 0.42, height = 0.7 },
    W = { z = 0.02, height = 1.0 }, K = { z = 0.02, height = 1.0 }, I = { z = -0.05, height = 0.9 },
    U = { z = 0, height = 1.0 }, P = { z = 0.2, height = 1.45 },
}

local running, rendering = false, false
local camera = nil
local clock = 0
local at = nil                 -- where the character stands, eased
local facing = 0
local spin, spin_goal = 0, 0
local look = { z = WHOLE.z, height = WHOLE.height }
local goal = WHOLE
local lift, lift_goal, zoom, zoom_goal = 0, 0, 1, 1
local room, room_goal, next_ray = 10, 10, 0 -- metres free behind the camera

local function turn_to(a, b, speed, dt)
    local d = (b - a + math.pi) % (2 * math.pi) - math.pi
    return a + d * (1 - math.exp(-speed * dt))
end

-- How far a wall is from the character towards the camera. The same ray Real Guns Sound uses.
local function free_way(ped, x, y, z, dx, dy, far)
    local ray = call("SHAPETEST::START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE", "v3,v3,i32,h,i32->i32",
        x, y, z, x + dx * far, y + dy * far, z, 1, ped, 7)
    if type(ray) ~= "number" or ray == 0 then
        return far
    end
    local hit, spot, normal, entity = buffer.create(16), buffer.create(16), buffer.create(16), buffer.create(16)
    local state = call("SHAPETEST::GET_SHAPE_TEST_RESULT", "i32,buf,buf,buf,buf,b->u32", ray, hit, spot, normal, entity, false)
    if state ~= 2 or buffer.readu8(hit, 0) == 0 then
        return far
    end
    local hx, hy = buffer.readf32(spot, 0) - x, buffer.readf32(spot, 4) - y
    local d = math.sqrt(hx * hx + hy * hy)
    return d == d and math.clamp(d - 0.2, 0.45, far) or far
end

function View.focus(layer)
    goal = layer ~= nil and PLACES[string.sub(layer, 1, 1)] or WHOLE
    lift_goal = 0
end

function View.open()
    if running then
        return
    end
    View.message = nil
    local ped = me()
    if ped == nil then
        View.message = "No character to show."
        return
    elseif call("PED::IS_PED_IN_ANY_VEHICLE", "h,b,b,b->b", ped, false, false, false) == true then
        View.message = "Get out of the vehicle to see yourself."
        return
    end
    local x, y, z = call("ENTITY::GET_ENTITY_COORDS", "h,b->v3", ped, true)
    if type(x) ~= "number" or type(z) ~= "number" then
        View.message = "No character to show."
        return
    end
    at = { x = x, y = y, z = z }
    facing = call("ENTITY::GET_ENTITY_HEADING", "h->f32", ped) or 0
    running, goal = true, WHOLE
    spin, spin_goal, lift, lift_goal, zoom, zoom_goal = 0.9, 0.25, 0, 0, 0.8, 1
    look.z, look.height = WHOLE.z, WHOLE.height
    room, room_goal, next_ray = 10, 10, 0
end

function View.close()
    if rendering then
        rendering = false
        call("CAMERA::RENDER_SCRIPT_CAMS", "b,b,i32,b,b,i32->", false, false, 0, true, false, 0)
        call(HUD_ENABLED, "b->", true)
        call("MAP::_SET_SHOW_MINIMAP_OVERRIDE", "b->", true)
    end
    if camera ~= nil then
        call("CAMERA::SET_CAM_ACTIVE", "i32,b->", camera, false)
        call("CAMERA::DESTROY_CAM", "i32,b->", camera, false)
        camera = nil
    end
    running = false
end

function View.active()
    return running
end

function View.input(turn, lean, closer, dt)
    if turn ~= 0 then
        spin_goal = spin_goal + turn * 3 * dt
    end
    if lean ~= 0 then
        lift_goal = math.clamp(lift_goal + lean * 1.1 * dt, -1.2, 1.2)
    end
    if closer ~= 0 then
        zoom_goal = math.clamp(zoom_goal * (1 + closer * 1.5 * dt), 0.55, 3)
    end
end

function View.tick(dt)
    clock = clock + dt
    if not running then
        return
    end
    local ped = me()
    if ped == nil then
        View.close()
        return
    end
    local x, y, z = call("ENTITY::GET_ENTITY_COORDS", "h,b->v3", ped, true)
    if type(x) ~= "number" or type(z) ~= "number" then
        return
    end
    if math.abs(x - at.x) + math.abs(y - at.y) + math.abs(z - at.z) > 4 then
        at.x, at.y, at.z = x, y, z
    end
    at.x, at.y, at.z = ease(at.x, x, 12, dt), ease(at.y, y, 12, dt), ease(at.z, z, 12, dt)
    facing = turn_to(facing, call("ENTITY::GET_ENTITY_HEADING", "h->f32", ped) or facing, 5, dt)
    spin = ease(spin, spin_goal, 8, dt)
    lift = ease(lift, lift_goal, 8, dt)
    zoom = ease(zoom, zoom_goal, 8, dt)
    look.z, look.height = ease(look.z, goal.z, 7, dt), ease(look.height, goal.height, 7, dt)

    -- The camera looks along `yaw`, at the character's front when spin is 0.
    local yaw = facing + math.pi + spin
    local ahead_x, ahead_y = -math.sin(yaw), math.cos(yaw)
    local right_x, right_y = math.cos(yaw), math.sin(yaw)
    local height = look.height / zoom
    local up = at.z + math.clamp(look.z + lift, -1.05, 0.95)
    local distance = math.max(height / 2 / math.tan(math.rad(LENS / 2)), 0.6)
    if clock >= next_ray then
        next_ray = clock + 0.1
        room_goal = free_way(ped, at.x, at.y, up, -ahead_x, -ahead_y, 8)
    end
    room = room_goal < room and room_goal or ease(room, room_goal, 4, dt)
    distance = math.min(distance, room)
    local lens = math.min(math.deg(2 * math.atan(height / 2 / distance)), WIDEST)
    local shift = 2 * distance * math.tan(math.rad(lens / 2)) * View.aspect * (View.center - 0.5)
    local cx = at.x - ahead_x * distance - right_x * shift
    local cy = at.y - ahead_y * distance - right_y * shift
    if camera == nil then
        camera = call("CAMERA::CREATE_CAMERA_WITH_PARAMS", "u32,v3,v3,f32,b,i32->i32", SCRIPTED_CAMERA, cx, cy, up,
            0, 0, yaw, lens, true, ROT_ORDER)
        if camera == nil or call("CAMERA::DOES_CAM_EXIST", "i32->b", camera) ~= true then
            camera, running = nil, false
            View.message = "The game did not allow a camera here."
            return
        end
        call("CAMERA::SET_CAM_ACTIVE", "i32,b->", camera, true)
    end
    call("CAMERA::SET_CAM_COORD", "i32,v3,b->", camera, cx, cy, up, false)
    call("CAMERA::SET_CAM_ROT", "i32,v3,i32,b->", camera, 0, 0, yaw, ROT_ORDER, false)
    call("CAMERA::SET_CAM_FOV", "i32,f32->", camera, lens)
    if not rendering then
        rendering = true
        call("CAMERA::RENDER_SCRIPT_CAMS", "b,b,i32,b,b,i32->", true, false, 0, true, false, 0)
        call(HUD_ENABLED, "b->", false)
        call("MAP::_SET_SHOW_MINIMAP_OVERRIDE", "b->", false)
    end
    -- A soft light from the front and one from the side, so the clothes also show at night.
    for _, light in ipairs(View.lights) do
        call("GRAPHICS::DRAW_LIGHT_WITH_RANGE", "v3,i32,i32,i32,f32,f32->",
            at.x + right_x * light[1] - ahead_x * light[2], at.y + right_y * light[1] - ahead_y * light[2], at.z + light[3],
            light[4], light[5], light[6], light[7], light[8])
    end
end

-- right, towards the camera, up (metres), r, g, b, range, strength
View.lights = {
    { -1.2, 1.7, 1.0, 255, 244, 228, 4.5, 3.5 },
    { 1.5, 1.4, 0.2, 214, 228, 255, 4.5, 2.2 },
}

return View
