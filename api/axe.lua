---@meta

---A key bind as returned by `config.binds`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/config#bind_info)
---@class bind_info
---@field id integer Internal id of the bind.
---@field hash integer Hash of the setting path.
---@field key integer Virtual key code, see `input.vk`.
---@field value number Value the bind applies.
---@field mode integer How the key works (hold, toggle and so on), as a number.
---@field display boolean Whether the bind is shown in the keybind list.
---@field type integer Kind of value the bind changes, as a number.
---@field active boolean Whether the bind is currently applied.
---@field menu_name string Name of the setting in the menu.
---@field text string Value as shown in the keybind list.
local bind_info_type = {}

---A simulated throw. The table is empty when there is nothing to simulate.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/grenade-prediction#nade_path)
---@class nade_path
---@field points vec3[]|nil Points along the flight.
---@field bounce_points vec3[]|nil Points where the grenade bounces.
---@field bounces integer|nil Number of bounces.
---@field type integer|nil One of `nade.type`.
---@field detonate_pos vec3|nil Where it goes off.
local nade_path_type = {}

---One stored moment of a player.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/lagcomp#lag_record)
---@class lag_record
---@field tick integer Tick of the record.
---@field sim_time number Simulation time of the player.
---@field choked_ticks integer Ticks between this record and the one before it.
---@field speed number Movement speed.
---@field flags integer Player flags, see `defs.flags`.
---@field valid boolean Whether the server would still accept a hit on it.
---@field usable boolean Whether the aimbot can use it.
---@field immune boolean Whether the player had spawn protection.
---@field broke_lag_comp boolean Whether the player moved too far for lag compensation.
---@field origin vec3 Networked position.
---@field abs_origin vec3 Rendered position.
---@field velocity vec3 Velocity.
---@field eye_angles vec3 View angles.
---@field mins vec3 Lowest corner of the bounding box.
---@field maxs vec3 Highest corner of the bounding box.
---@field bone_count integer Number of bones.
---@field bones table<integer, vec3>|nil Bone positions by bone number, starting at `0`. Missing with `bones = false`.
local lag_record_type = {}

---Settings for one player.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_scan_context)
---@class aim_scan_context
---@field target entity Pawn that is about to be scanned.
---@field min_damage number Minimum damage, from 0 to 300.
---@field hitchance number Hit chance in percent, from 0 to 100.
---@field point_scale number Size of the multipoint area in percent, from 0 to 100. Also sets `head_point_scale` unless you set that yourself.
---@field head_point_scale number The same for head and neck.
local aim_scan_context_type = {}

---A shot that is about to be fired.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_point_context)
---@class aim_point_context
---@field target entity Pawn that is aimed at.
---@field point vec3 Point that is aimed at.
---@field hitbox string Name of the hitbox.
---@field damage number Expected damage.
---@field hitchance number Hit chance the shot has to pass.
---@field backtrack integer How many ticks the shot goes back.
---@field extrapolated integer How many ticks ahead the player is predicted, `0` for a normal shot.
---@field record_tick integer Tick of the record that is aimed at.
local aim_point_context_type = {}

---Angles of the current command.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#anti_aim_context)
---@class anti_aim_context
---@field yaw number Yaw that will be sent.
---@field pitch number Pitch that will be sent, from -89 to 89.
---@field side integer Side to hide the head on: `-1`, `0` or `1`.
---@field base_yaw number Yaw before jitter and other modifiers.
---@field freestand_side integer Side that freestanding prefers.
---@field manual boolean Whether a manual direction key is active.
---@field jitter_phase integer Current step of the jitter.
---@field threat entity|nil Pawn the anti-aim is facing away from.
local anti_aim_context_type = {}

---A possible target.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_candidate)
---@class aim_candidate
---@field entity entity The pawn.
---@field index integer Entity index.
---@field fov number Angle between your crosshair and the player, in degrees.
---@field distance number Distance in units.
---@field health integer Health of the player.
---@field visible boolean Whether the player is visible.
local aim_candidate_type = {}

---A shot the ragebot fired.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_shot)
---@class aim_shot
---@field id integer Number of the shot.
---@field target entity Pawn that was aimed at.
---@field point vec3 Point that was aimed at.
---@field hitbox string Name of the hitbox.
---@field damage number Expected damage.
---@field hitchance number Hit chance the shot had to pass.
---@field backtrack integer How many ticks the shot went back.
---@field extrapolated integer How many ticks ahead the player was predicted, `0` for a normal shot.
---@field tick integer Tick the shot was fired for.
---@field shoot_pos vec3 Where the bullet started.
local aim_shot_type = {}

---What became of a shot.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_result)
---@class aim_result
---@field id integer Number of the shot, the same as in `aim_fire`.
---@field target entity|nil Pawn that was aimed at, or `nil` when it is gone.
---@field result string What happened, see below.
---@field hitbox string Name of the hitbox that was aimed at.
---@field damage number Damage that was dealt.
---@field predicted_damage number Damage that was expected.
---@field backtrack integer How many ticks the shot went back.
---@field extrapolated integer How many ticks ahead the player was predicted, `0` for a normal shot.
---@field tick integer Tick the shot was fired for.
---@field shoot_pos vec3 Where the bullet started.
---@field point vec3 Point that was aimed at.
---@field hitgroup integer|nil Body part that was hit.
---@field hitgroup_name string|nil Its name.
---@field health_left integer|nil Health the player has left.
---@field impact vec3|nil Where the bullet landed.
local aim_result_type = {}

---Counters returned by `ragebot.stats`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#rage_stats)
---@class rage_stats
---@field shots integer Shots fired.
---@field hits integer Shots that hit.
---@field head_hits integer Hits on the head.
---@field misses table<string, integer> Number of misses for each reason. The keys are the miss reasons of `aim_ack`, such as `spread`.
local rage_stats_type = {}

---Result of `trace.line` and `trace.hull`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/trace#trace_result)
---@class trace_result
---@field fraction number How much of the way was free, from 0 to 1.
---@field start_pos vec3 Where the trace started.
---@field end_pos vec3 Where it stopped.
---@field normal vec3 Direction the hit surface faces.
---@field hit boolean Whether anything was hit.
---@field hit_world boolean Whether the map was hit.
---@field entity entity|nil Entity that was hit.
---@field hitgroup integer Body part that was hit, see `defs.hitgroup`.
---@field hitbox integer Hitbox that was hit, see `defs.hitbox`.
---@field contents integer Contents of the surface that was hit.
---@field start_solid boolean Whether the trace started inside something solid.
---@field all_solid boolean Whether the whole trace was inside something solid.
local trace_result_type = {}

---Result of `trace.bullet`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/trace#bullet_result)
---@class bullet_result
---@field damage number Damage to the player that was hit. `0` when nobody was hit.
---@field hitgroup integer Body part that was hit, see `defs.hitgroup`.
---@field hitbox integer Hitbox that was hit, see `defs.hitbox`.
---@field penetrated_walls boolean Whether the bullet went through a wall.
---@field impact boolean Whether the bullet hit something.
---@field end_pos vec3 Where the bullet stopped.
---@field normal vec3 Direction the hit surface faces.
---@field entity entity|nil Player that was hit.
local bullet_result_type = {}

---Answer to a request.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/http#http_response)
---@class http_response
---@field ok boolean Whether an answer arrived at all.
---@field status integer HTTP status code, for example `200` or `404`.
---@field body string Content of the answer.
---@field headers table<string, string> Headers of the answer. The names are in lower case.
---@field error string|nil What went wrong when `ok` is `false`.
local http_response_type = {}

---Parts of a date, as returned by `utils.get_time`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#local_time)
---@class local_time
---@field year integer Year, for example `2026`.
---@field month integer Month, from 1 to 12.
---@field month_day integer Day of the month.
---@field week_day integer Day of the week, from 1 (Sunday) to 7.
---@field year_day integer Day of the year, from 1.
---@field hour integer Hour, from 0 to 23.
---@field min integer Minute.
---@field sec integer Second.
local local_time_type = {}

---Creates a colour. Without arguments it is opaque white.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#color)
---@class color
---@field r number Red.
---@field g number Green.
---@field b number Blue.
---@field a number Alpha.
local color_type = {}

---Box on the screen, as returned by `entity:bbox`.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#screen_box)
---@class screen_box
---@field x number Left edge.
---@field y number Top edge.
---@field w number Width.
---@field h number Height.
local screen_box_type = {}

---Creates a 64-bit number.
---
---[Open the docs](https://lua.axeprimecs.com/types/u64#u64)
---@class u64
local u64_type = {}

---A row you added to the menu.
---
---[Open the docs](https://lua.axeprimecs.com/types/ui-element#ui_element)
---@class ui_element
---@field value any Current value. Assign to it to change it.
---@field name string Label of the element.
---@field visible boolean Whether the row is shown.
---@field disabled boolean Whether the row is greyed out.
---@field index integer Combo only: number of the choice, starting at `1`.
---@field items string[] Combo and multi only: names of the choices.
local ui_element_type = {}

---A setting of the cheat, returned by `ui.find`.
---
---[Open the docs](https://lua.axeprimecs.com/types/ui-element#ui_setting)
---@class ui_setting
---@field path string Path of the setting.
---@field value any Current value: a number, or a `color` for colour settings. Assigning changes the user's setting.
---@field override any Temporary value on top of the setting. `nil` gives the setting back.
local ui_setting_type = {}

---Fields of a command.
---
---[Open the docs](https://lua.axeprimecs.com/types/user-cmd#user_cmd)
---@class user_cmd
---@field command_number integer Number of the command.
---@field tick_count integer Tick the command was made for.
---@field random_seed integer Seed the game uses for spread.
---@field view_angles vec3 Direction you look in. Pitch is limited to ±89 and roll to ±50, yaw is wrapped.
---@field forward_move number Forwards (`1`) and backwards (`-1`).
---@field side_move number Right (`1`) and left (`-1`).
---@field buttons u64 Pressed buttons as bits. Numbers can be assigned as well.
local user_cmd_type = {}

---Creates a vector. Without arguments, both parts are `0`.
---
---[Open the docs](https://lua.axeprimecs.com/types/vec2#vec2)
---@class vec2
---@field x number Horizontal part.
---@field y number Vertical part.
---@operator add(vec2): vec2
---@operator sub(vec2): vec2
---@operator mul(number): vec2
local vec2_type = {}

---Creates a vector. Without arguments, all parts are `0`.
---
---[Open the docs](https://lua.axeprimecs.com/types/vec3#vec3)
---@class vec3
---@field x number X, or the pitch of angles.
---@field y number Y, or the yaw of angles.
---@field z number Height, or the roll of angles.
---@operator add(vec3): vec3
---@operator sub(vec3): vec3
---@operator mul(number): vec3
---@operator div(number): vec3
local vec3_type = {}

---The camera, passed to `events.override_view`. Assign to a field to change it.
---
---[Open the docs](https://lua.axeprimecs.com/types/view-setup#view_setup)
---@class view_setup
---@field fov number Field of view in degrees.
---@field viewmodel_fov number Field of view of the weapon model.
---@field origin vec3 Position of the camera.
---@field angles vec3 Direction of the camera.
local view_setup_type = {}

---The weapon model, passed to `events.override_viewmodel`.
---
---[Open the docs](https://lua.axeprimecs.com/types/view-setup#viewmodel_setup)
---@class viewmodel_setup
---@field stage string `"offset"` or `"angles"`. Tells you which of the other fields are set.
---@field origin vec3|nil Offset of the model. Only in the `offset` stage.
---@field fov number|nil Field of view of the model. Only in the `offset` stage.
---@field angles vec3|nil Rotation of the model. Only in the `angles` stage.
local viewmodel_setup_type = {}

---@class event
---@field name string The name the event was looked up with.
local event_type = {}

---@class aim_target_context
local aim_target_context_type = {}

---@class convar
---@field name string Name of the variable.
local convar_type = {}

---@class zip_archive
local zip_archive_type = {}

---@class indicator
local indicator_type = {}

---@class ui_panel
---@field id string Id of the panel. An empty string when the panel no longer exists.
local ui_panel_type = {}

---@class particle
local particle_type = {}

---@class ui_tab
---@field name string Title of the tab.
local ui_tab_type = {}

---@class ui_group
---@field name string Title of the group.
local ui_group_type = {}

---@class module_t
local module_t_type = {}

---@class pointer_t
local pointer_t_type = {}

---@class resource_system_t
local resource_system_t_type = {}

---@class entity
---@field [string] any
local entity_type = {}

---@class game_event
---@field name string Name of the event.
local game_event_type = {}

---@class font
local font_type = {}

---@class texture
local texture_type = {}

---@class gif
local gif_type = {}

---@class event_render: event
---@field set fun(self: event_render, fn: fun()) Fires once per frame. This is the only place where the drawing functions of `render` work.
---@field unset fun(self: event_render, fn: fun()) Removes the callback.

---@class event_pre_prediction: event
---@field set fun(self: event_pre_prediction, fn: fun(cmd: user_cmd)) Fires first, before the game and the cheat fill in the command.
---@field unset fun(self: event_pre_prediction, fn: fun(cmd: user_cmd)) Removes the callback.

---@class event_create_move: event
---@field set fun(self: event_create_move, fn: fun(cmd: user_cmd)) Fires after aimbot, anti-aim and movement have written the command and before it is checked and sent. Change movement, buttons or angles here.
---@field unset fun(self: event_create_move, fn: fun(cmd: user_cmd)) Removes the callback.

---@class event_post_create_move: event
---@field set fun(self: event_post_create_move, fn: fun(cmd: user_cmd)) Fires after the cheat has finished its own changes to the command. Use it to read the values or to make a last correction.
---@field unset fun(self: event_post_create_move, fn: fun(cmd: user_cmd)) Removes the callback.

---@class event_mouse_input: event
---@field set fun(self: event_mouse_input, fn: fun(pitch_delta: number, yaw_delta: number): boolean|nil) Fires when mouse movement turns the camera.
---@field unset fun(self: event_mouse_input, fn: fun(pitch_delta: number, yaw_delta: number): boolean|nil) Removes the callback.

---@class event_override_view: event
---@field set fun(self: event_override_view, fn: fun(view: view_setup)) Fires when the camera is set up. Change the field of view, the position or the angles of the view.
---@field unset fun(self: event_override_view, fn: fun(view: view_setup)) Removes the callback.

---@class event_override_viewmodel: event
---@field set fun(self: event_override_viewmodel, fn: fun(vm: viewmodel_setup)) Fires when the weapon model is placed. It runs twice per frame, once for the offset and once for the angles, so check `vm.stage`.
---@field unset fun(self: event_override_viewmodel, fn: fun(vm: viewmodel_setup)) Removes the callback.

---@class event_level_init: event
---@field set fun(self: event_level_init, fn: fun(map: string)) Fires when a map has loaded.
---@field unset fun(self: event_level_init, fn: fun(map: string)) Removes the callback.

---@class event_level_shutdown: event
---@field set fun(self: event_level_shutdown, fn: fun()) Fires when the current map is left.
---@field unset fun(self: event_level_shutdown, fn: fun()) Removes the callback.

---@class event_frame_stage: event
---@field set fun(self: event_frame_stage, fn: fun(stage: integer, pre: boolean)) Fires before and after each stage of the client frame. Useful when the exact moment inside a frame matters.
---@field unset fun(self: event_frame_stage, fn: fun(stage: integer, pre: boolean)) Removes the callback.

---@class event_post_network_update: event
---@field set fun(self: event_post_network_update, fn: fun()) Fires when a server update has been received and applied. Entity data is fresh here.
---@field unset fun(self: event_post_network_update, fn: fun()) Removes the callback.

---@class event_entity_created: event
---@field set fun(self: event_entity_created, fn: fun(ent: entity)) Fires after an entity was added to the world.
---@field unset fun(self: event_entity_created, fn: fun(ent: entity)) Removes the callback.

---@class event_entity_deleted: event
---@field set fun(self: event_entity_deleted, fn: fun(ent: entity)) Fires right before an entity is removed.
---@field unset fun(self: event_entity_deleted, fn: fun(ent: entity)) Removes the callback.

---@class event_shutdown: event
---@field set fun(self: event_shutdown, fn: fun()) Fires in your script when it is being stopped or reloaded. Settings overrides, timers, ESP items and particles are cleaned up for you; use this event for anything else.
---@field unset fun(self: event_shutdown, fn: fun()) Removes the callback.

---@class event_config_state: event
---@field set fun(self: event_config_state, fn: fun(state: string)) Fires around loading and saving a config.
---@field unset fun(self: event_config_state, fn: fun(state: string)) Removes the callback.

---@class event_console_input: event
---@field set fun(self: event_console_input, fn: fun(text: string): boolean|nil) Fires when a known console command is about to run, whether it was typed, bound to a key or executed from a config.
---@field unset fun(self: event_console_input, fn: fun(text: string): boolean|nil) Removes the callback.

---@class event_aim_target: event
---@field set fun(self: event_aim_target, fn: fun(ctx: aim_target_context)) Fires before the ragebot chooses whom to shoot.
---@field unset fun(self: event_aim_target, fn: fun(ctx: aim_target_context)) Removes the callback.

---@class event_aim_scan: event
---@field set fun(self: event_aim_scan, fn: fun(ctx: aim_scan_context)) Fires before a player's hitboxes are checked. Change the damage, hit chance or hitboxes for this player.
---@field unset fun(self: event_aim_scan, fn: fun(ctx: aim_scan_context)) Removes the callback.

---@class event_aim_point: event
---@field set fun(self: event_aim_point, fn: fun(ctx: aim_point_context)) Fires when the ragebot has settled on a point, right before it shoots.
---@field unset fun(self: event_aim_point, fn: fun(ctx: aim_point_context)) Removes the callback.

---@class event_aim_fire: event
---@field set fun(self: event_aim_fire, fn: fun(shot: aim_shot)) Fires when the ragebot has fired.
---@field unset fun(self: event_aim_fire, fn: fun(shot: aim_shot)) Removes the callback.

---@class event_aim_ack: event
---@field set fun(self: event_aim_ack, fn: fun(ack: aim_result)) Fires when the result of a shot is known.
---@field unset fun(self: event_aim_ack, fn: fun(ack: aim_result)) Removes the callback.

---@class event_anti_aim: event
---@field set fun(self: event_anti_aim, fn: fun(ctx: anti_aim_context)) Fires when the anti-aim has chosen its angles.
---@field unset fun(self: event_anti_aim, fn: fun(ctx: anti_aim_context)) Removes the callback.

---@class event_game: event
---@field set fun(self: event_game, fn: fun(event: game_event|table)) Adds a callback for an event of the game or a script.
---@field unset fun(self: event_game, fn: function) Removes the callback.

---@class events_module
---@field render event_render Fires once per frame. This is the only place where the drawing functions of `render` work.
---@field pre_prediction event_pre_prediction Fires first, before the game and the cheat fill in the command.
---@field create_move event_create_move Fires after aimbot, anti-aim and movement have written the command and before it is checked and sent. Change movement, buttons or angles here.
---@field post_create_move event_post_create_move Fires after the cheat has finished its own changes to the command. Use it to read the values or to make a last correction.
---@field mouse_input event_mouse_input Fires when mouse movement turns the camera.
---@field override_view event_override_view Fires when the camera is set up. Change the field of view, the position or the angles of the view.
---@field override_viewmodel event_override_viewmodel Fires when the weapon model is placed. It runs twice per frame, once for the offset and once for the angles, so check `vm.stage`.
---@field level_init event_level_init Fires when a map has loaded.
---@field level_shutdown event_level_shutdown Fires when the current map is left.
---@field frame_stage event_frame_stage Fires before and after each stage of the client frame. Useful when the exact moment inside a frame matters.
---@field post_network_update event_post_network_update Fires when a server update has been received and applied. Entity data is fresh here.
---@field entity_created event_entity_created Fires after an entity was added to the world.
---@field entity_deleted event_entity_deleted Fires right before an entity is removed.
---@field shutdown event_shutdown Fires in your script when it is being stopped or reloaded. Settings overrides, timers, ESP items and particles are cleaned up for you; use this event for anything else.
---@field config_state event_config_state Fires around loading and saving a config.
---@field console_input event_console_input Fires when a known console command is about to run, whether it was typed, bound to a key or executed from a config.
---@field aim_target event_aim_target Fires before the ragebot chooses whom to shoot.
---@field aim_scan event_aim_scan Fires before a player's hitboxes are checked. Change the damage, hit chance or hitboxes for this player.
---@field aim_point event_aim_point Fires when the ragebot has settled on a point, right before it shoots.
---@field aim_fire event_aim_fire Fires when the ragebot has fired.
---@field aim_ack event_aim_ack Fires when the result of a shot is known.
---@field anti_aim event_anti_aim Fires when the anti-aim has chosen its angles.
---@field [string] event_game
events = {}

---@class defs_module
defs = {}

---@class config_module
config = {}

---@class engine_module
engine = {}

---@class globals_module
globals = {}

---@class script_module
script = {}

---@class time_module
time = {}

---@class entity_module
entity = {}

---@class game_rules_module
game_rules = {}

---@class nade_module
nade = {}

---@class lagcomp_module
lagcomp = {}

---@class prediction_module
prediction = {}

---@class ragebot_module
ragebot = {}

---@class trace_module
trace = {}

---@class cvar_module
cvar = {}

---@class input_module
input = {}

---@class clipboard_module
clipboard = {}

---@class base64_module
base64 = {}

---@class fs_module
fs = {}

---@class hash_module
hash = {}

---@class http_module
http = {}

---@class json_module
json = {}

---@class net_module
net = {}

---@class network_client_module
network_client = {}

---@class resources_module
resources = {}

---@class zip_module
zip = {}

---@class chams_module
chams = {}

---@class esp_module
esp = {}

---@class indicators_module
indicators = {}

---@class game_ui_module
game_ui = {}

---@class panorama_module
panorama = {}

---@class particles_module
particles = {}

---@class render_module
render = {}

---@class ui_module
ui = {}

---@class schema_module
schema = {}

---@class resource_system_module
resource_system = {}

---@class sound_module
sound = {}

---@class utils_module
utils = {}

---@overload fun(r: number, g: number, b: number, a?: number): color
---@overload fun(hex: string): color
---@overload fun(): color
---@class color_module
color = {}

---Teams, as returned by `entity:team`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#team)
defs.team = {
    unk = 0,
    spectator = 1,
    tt = 2,
    ct = 3,
}

---State flags of a player, as returned by `entity:flags`. Test them with `bit.band`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#flags)
defs.flags = {
    onground = 1,
    ducking = 2,
    animducking = 4,
    waterjump = 8,
    frozen = 32,
    atcontrols = 64,
    client = 128,
    fakeclient = 256,
}

---Hitboxes, for `entity:hitbox_pos`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#hitbox)
defs.hitbox = {
    head = 0,
    neck = 1,
    pelvis = 2,
    stomach = 3,
    chest = 4,
    lower_chest = 5,
    upper_chest = 6,
    right_thigh = 7,
    left_thigh = 8,
    right_calf = 9,
    left_calf = 10,
    right_foot = 11,
    left_foot = 12,
    right_hand = 13,
    left_hand = 14,
    right_upper_arm = 15,
    right_forearm = 16,
    left_upper_arm = 17,
    left_forearm = 18,
    max = 19,
}

---Body parts that damage is counted for.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#hitgroup)
defs.hitgroup = {
    generic = 0,
    head = 1,
    chest = 2,
    stomach = 3,
    left_arm = 4,
    right_arm = 5,
    left_leg = 6,
    right_leg = 7,
    neck = 8,
    gear = 10,
}

---Bones, for `entity:bone_pos`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#bone)
defs.bone = {
    head = 7,
    neck_0 = 6,
    spine_1 = 4,
    spine_2 = 3,
    pelvis = 1,
    arm_upper_l = 9,
    arm_lower_l = 10,
    hand_l = 11,
    arm_upper_r = 13,
    arm_lower_r = 14,
    hand_r = 15,
    leg_upper_l = 17,
    leg_lower_l = 18,
    ankle_l = 19,
    leg_upper_r = 20,
    leg_lower_r = 21,
    ankle_r = 22,
}

---How an entity moves.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#movetype)
defs.movetype = {
    none = 0,
    walk = 2,
    fly = 3,
    flygravity = 4,
    vphysics = 5,
    push = 6,
    noclip = 7,
    ladder = 9,
    observer = 8,
    custom = 10,
    last = 11,
    max_bits = 5,
}

---How a dead player is watching.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#observer_mode)
defs.observer_mode = {
    none = 0,
    fixed = 1,
    in_eye = 2,
    chase = 3,
    roaming = 4,
    num_modes = 5,
}

---Kinds of weapon.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#weapon_type)
defs.weapon_type = {
    knife = 0,
    pistol = 1,
    smg = 2,
    rifle = 3,
    shotgun = 4,
    sniper_rifle = 5,
    mg = 6,
    c4 = 7,
    taser = 8,
    grenade = 9,
    equipment = 10,
    stackableitem = 11,
    unknown = 12,
}

---Weapons and items, as returned by `entity:item_index`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#item_index)
defs.item_index = {
    weapon_none = 0,
    weapon_deagle = 1,
    weapon_elite = 2,
    weapon_fiveseven = 3,
    weapon_glock = 4,
    weapon_ak47 = 7,
    weapon_aug = 8,
    weapon_awp = 9,
    weapon_famas = 10,
    weapon_g3sg1 = 11,
    weapon_galilar = 13,
    weapon_m249 = 14,
    weapon_m4a1 = 16,
    weapon_mac10 = 17,
    weapon_p90 = 19,
    weapon_zone_repulsor = 20,
    weapon_mp5sd = 23,
    weapon_ump45 = 24,
    weapon_xm1014 = 25,
    weapon_bizon = 26,
    weapon_mag7 = 27,
    weapon_negev = 28,
    weapon_sawedoff = 29,
    weapon_tec9 = 30,
    weapon_taser = 31,
    weapon_hkp2000 = 32,
    weapon_mp7 = 33,
    weapon_mp9 = 34,
    weapon_nova = 35,
    weapon_p250 = 36,
    weapon_shield = 37,
    weapon_scar20 = 38,
    weapon_sg553 = 39,
    weapon_ssg08 = 40,
    weapon_knifegg = 41,
    weapon_knife = 42,
    weapon_flashbang = 43,
    weapon_hegrenade = 44,
    weapon_smokegrenade = 45,
    weapon_molotov = 46,
    weapon_decoy = 47,
    weapon_incgrenade = 48,
    weapon_c4 = 49,
    weapon_healthshot = 57,
    weapon_knife_t = 59,
    weapon_m4a1_silencer = 60,
    weapon_usp_silencer = 61,
    weapon_cz75a = 63,
    weapon_revolver = 64,
    weapon_tagrenade = 68,
    weapon_fists = 69,
    weapon_breachcharge = 70,
    weapon_tablet = 72,
    weapon_melee = 74,
    weapon_axe = 75,
    weapon_hammer = 76,
    weapon_spanner = 78,
    weapon_knife_ghost = 80,
    weapon_firebomb = 81,
    weapon_diversion = 82,
    weapon_frag_grenade = 83,
    weapon_snowball = 84,
    weapon_bumpmine = 85,
    weapon_knife_bayonet = 500,
    weapon_knife_css = 503,
    weapon_knife_flip = 505,
    weapon_knife_gut = 506,
    weapon_knife_karambit = 507,
    weapon_knife_m9_bayonet = 508,
    weapon_knife_tactical = 509,
    weapon_knife_falchion = 512,
    weapon_knife_survival_bowie = 514,
    weapon_knife_butterfly = 515,
    weapon_knife_push = 516,
    weapon_knife_cord = 517,
    weapon_knife_canis = 518,
    weapon_knife_ursus = 519,
    weapon_knife_gypsy_jackknife = 520,
    weapon_knife_outdoor = 521,
    weapon_knife_stiletto = 522,
    weapon_knife_widowmaker = 523,
    weapon_knife_skeleton = 525,
    glove_studded_bloodhound = 5027,
    glove_t_side = 5028,
    glove_ct_side = 5029,
    glove_sporty = 5030,
    glove_slick = 5031,
    glove_leather_wrap = 5032,
    glove_motorcycle = 5033,
    glove_specialist = 5034,
    glove_hydra = 5035,
}

---Button bits of `cmd.buttons`. The global table `buttons` is the same. Some are too large for `bit.band`; use `cmd:button(name)` to test them.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#buttons)
defs.buttons = {
    attack = 1,
    jump = 2,
    duck = 4,
    forward = 8,
    back = 16,
    use = 32,
    cancel = 64,
    left = 128,
    right = 256,
    move_left = 512,
    move_right = 1024,
    second_attack = 2048,
    run = 4096,
    reload = 8192,
    left_alt = 16384,
    right_alt = 32768,
    speed = 65536,
    walk = 262144,
    zoom = 17179869184,
    first_weapon = 1048576,
    second_weapon = 2097152,
    bullrush = 4194304,
    first_grenade = 8388608,
    second_grenade = 16777216,
    middle_attack = 33554432,
    use_or_reload = 4294967296,
    score = 8589934592,
}

---What happened to a button within one tick.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#button_state)
defs.button_state = {
    up = 0,
    down = 1,
    down_up = 2,
    up_down = 3,
    up_down_up = 4,
    down_up_down = 5,
    down_up_down_up = 6,
    up_down_up_down = 7,
}

---Stages of a frame, for the `frame_stage` event.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#frame_stage)
defs.frame_stage = {
    start = 0,
    net_update_start = 1,
    net_update_postdataupdate_start = 2,
    net_update_postdataupdate_end = 3,
    net_update_end = 4,
    render_start = 5,
    render_end = 6,
    snet_full_update_start = 7,
    snet_full_update_end = 8,
    restore_server_state = 10,
}

---Direction of network traffic.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#flow)
defs.flow = {
    outgoing = 0,
    incoming = 1,
}

---Kinds of entity the cheat tells apart.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#entity_type)
defs.entity_type = {
    unknown = 0,
    player_controller = 1,
    player_pawn = 2,
    preview_player = 3,
    team_preview_pos = 4,
    planted_c4 = 5,
    bomb = 6,
    projectile = 7,
    he_projectile = 8,
    smoke_projectile = 9,
    molotov_projectile = 10,
    weapon = 11,
    inferno = 12,
    sky = 13,
    world = 14,
    other = 15,
    color_correction = 16,
    volumetric_fog = 17,
}

---Ready-made masks for the `mask` option of `trace.line` and `trace.hull`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#trace_mask)
defs.trace_mask = {
    none = 0,
    player_visible = 1839107,
    player_visible_block_los = 1839171,
    shot = 1847307,
    camera_collision = 98304,
    visibility_cone = 536577,
    knife_or_melee = 798721,
    pick_or_shot = 1847307,
}

---Single contents, to build a mask of your own with `utils.flags`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#trace_contents)
defs.trace_contents = {
    solid = 1,
    hitbox = 2,
    grate = 8,
    block_los = 64,
    window = 4096,
    ignore_nodraw_opaque = 8192,
    player = 262144,
    npc = 524288,
    debris = 1048576,
}

---Shapes of a trace.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#ray_type)
defs.ray_type = {
    line = 0,
    sphere = 1,
    hull = 2,
    capsule = 3,
    mesh = 4,
}

---Contents flags in the older Source layout. For `trace`, use `trace_contents`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#contents)
defs.contents = {
    empty = 0,
    solid = 1,
    window = 2,
    aux = 4,
    grate = 8,
    slime = 16,
    water = 32,
    blocklos = 64,
    opaque = 128,
    testfogvolume = 256,
    unused = 512,
    blocklight = 1024,
    team1 = 2048,
    team2 = 4096,
    ignore_nodraw_opaque = 8192,
    moveable = 16384,
    areaportal = 32768,
    playerclip = 65536,
    monsterclip = 131072,
    current_0 = 262144,
    current_90 = 524288,
    current_180 = 1048576,
    current_270 = 2097152,
    current_up = 4194304,
    current_down = 8388608,
    origin = 16777216,
    monster = 33554432,
    debris = 67108864,
    detail = 134217728,
    translucent = 268435456,
    ladder = 536870912,
    hitbox = 1073741824,
}

---Masks in the older Source layout. For `trace`, use `trace_mask`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#mask)
defs.mask = {
    all = 4294967295,
    solid = 33570827,
    playersolid = 33636363,
    npcsolid = 33701899,
    npcfluid = 33701899,
    water = 16432,
    opaque = 16513,
    opaque_and_npcs = 33570945,
    blocklos = 16449,
    blocklos_and_npcs = 33570881,
    visible = 24705,
    visible_and_npcs = 33579137,
    shot = 1174421507,
    shot_brushonly = 67125251,
    shot_hull = 100679691,
    shot_portal = 33570819,
    solid_brushonly = 16395,
    playersolid_brushonly = 81931,
    npcsolid_brushonly = 147467,
    npcworldstatic = 131083,
    npcworldstatic_fluid = 131075,
    splitareportal = 48,
    current = 16515072,
    deadsolid = 65547,
}

---Paths of ready-made effects, for `particles.create`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#particles)
defs.particles = {
    explosion_he_brief = "particles/explosions_fx/explosion_hegrenade_brief.vpcf",
    explosion_he_dirt = "particles/explosions_fx/explosion_hegrenade_dirt.vpcf",
    explosion_he_snow = "particles/explosions_fx/explosion_hegrenade_snow.vpcf",
    explosion_basic = "particles/explosions_fx/explosion_basic.vpcf",
    explosion_water = "particles/explosions_fx/explosion_basic_water.vpcf",
    explosion_smoke = "particles/explosions_fx/explosion_smokegrenade.vpcf",
    explosion_flashbang = "particles/explosions_fx/explosion_flashbang.vpcf",
    explosion_c4 = "particles/explosions_fx/explosion_c4_500.vpcf",
    explosion_default = "particles/entity/env_explosion/explosion_default.vpcf",
    molotov_air = "particles/inferno_fx/explosion_molotov_air.vpcf",
    incend_air = "particles/inferno_fx/explosion_incend_air.vpcf",
    molotov_thrown = "particles/weapons/cs_weapon_fx/weapon_molotov_thrown.vpcf",
    burning_character = "particles/burning_fx/burning_character.vpcf",
    burning_gib = "particles/fire_01/burning_gib_01.vpcf",
    blood_red = "particles/blood_impact/blood_impact_red_01.vpcf",
    blood_green = "particles/blood_impact/blood_impact_green_01.vpcf",
    blood_yellow = "particles/blood_impact/blood_impact_yellow_01.vpcf",
    tracer = "particles/fx/fx_tracer.vpcf",
    tracer_taser = "particles/weapons/cs_weapon_fx/weapon_tracers_taser.vpcf",
    muzzleflash = "particles/generic_fx/fx_muzzleflash.vpcf",
    muzzleflash_smg = "particles/weapon_fx/muzzleflash_smgs.vpcf",
    electric_spark = "particles/generic_fx/fx_electricspark.vpcf",
    metal_spark = "particles/generic_fx/fx_metalspark.vpcf",
    impact_wallbang_heavy = "particles/impact_fx/impact_wallbang_heavy.vpcf",
    impact_wallbang_light = "particles/impact_fx/impact_wallbang_light.vpcf",
    impact_helmet_headshot = "particles/impact_fx/impact_helmet_headshot.vpcf",
    water_splash = "particles/water_impact/water_splash_01.vpcf",
    water_wake_splash = "particles/water_fx/water_wake_splash.vpcf",
    player_ping = "particles/overhead_icon_fx/player_ping.vpcf",
    beam = "particles/beams/default_beam.vpcf",
    spectator_trail = "particles/entity/spectator_utility_trail.vpcf",
    error = "particles/error/error.vpcf",
}

---Control points that many effects share, for `particle:set_control`.
---
---[Open the docs](https://lua.axeprimecs.com/enums/defs#particle_cp)
defs.particle_cp = {
    position = 0,
    generic_1 = 1,
    density = 2,
    info = 3,
    tint = 9,
    color = 16,
    unknown_28 = 28,
}

---Lists setting paths.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/config#configlist)
---@param prefix? string Only paths that start with this text.
---@return string[] # Sorted list of paths.
function config.list(prefix) end

---Whether a path exists.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/config#configexists)
---@param path string Setting path from `config.list`.
---@return boolean
function config.exists(path) end

---Reads a setting as a number.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/config#configget)
---@param path string Setting path.
---@return number|nil # The value, or `nil` when the path does not exist.
function config.get(path) end

---Reads a setting as a boolean.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/config#configget_bool)
---@param path string Setting path.
---@return boolean
function config.get_bool(path) end

---Lists the key binds the user has set up.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/config#configbinds)
---@return bind_info[] # One entry per bind.
function config.binds() end

---Changes a setting.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/config#configset)
---@param path string Setting path.
---@param value number|boolean New value.
---@return boolean # `false` when the path does not exist.
function config.set(path, value) end

---Puts a temporary value on top of a setting. It is never saved and is removed when the script stops.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/config#configoverride)
---@param path string Setting path.
---@param value number|boolean|nil Temporary value, or `nil` to give the setting back.
---@return boolean # `false` when the path does not exist.
function config.override(path, value) end

---Whether you are on a map.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/engine#enginein_game)
---@return boolean
function engine.in_game() end

---Whether you are connected to a server. This becomes `true` earlier than `engine.in_game`, while the map is still loading.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/engine#engineconnected)
---@return boolean
function engine.connected() end

---Name of the current map.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/engine#enginemap)
---@return string
function engine.map() end

---Address of the current server.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/engine#engineserver)
---@return string
function engine.server() end

---One-way network delay to the server, half of the round trip.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/engine#enginelatency)
---@return number # Seconds. `0` when not connected.
function engine.latency() end

---Size of the game window.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/engine#enginescreen)
---@return vec2 # Width and height in pixels.
function engine.screen() end

---Runs a command in the game console.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/engine#engineexec)
---@param command string Command with its arguments.
function engine.exec(command) end

---Subscribes a function. Several functions can listen to one event; setting the same function twice has no effect.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/events#eventset)
---@param fn function Callback. Its arguments depend on the event.
function event_type:set(fn) end

---Removes a function that was subscribed with `:set`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/events#eventunset)
---@param fn function The same function value that was passed to `:set`.
function event_type:unset(fn) end

---Raises a custom event in every running script, including your own.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/events#eventfire)
---@param ... any Payload. Booleans, numbers, strings, tables, `vec2`, `vec3`, `color`, `u64` and entities are copied to each listener.
function event_type:fire(...) end

---Time since the game was started. Keeps running in menus and while the game is paused.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/globals#globalsrealtime)
---@return number # Seconds.
function globals.realtime() end

---Server time as the client sees it. Compare it with game times such as a weapon's next attack.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/globals#globalscurtime)
---@return number # Seconds.
function globals.curtime() end

---Duration of the last frame.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/globals#globalsframetime)
---@return number # Seconds.
function globals.frametime() end

---Current tick.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/globals#globalstickcount)
---@return integer
function globals.tickcount() end

---Number of frames drawn since the game was started.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/globals#globalsframecount)
---@return integer
function globals.framecount() end

---Length of one tick, `1 / 64` of a second.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/globals#globalsinterval)
---@return number # Seconds, always `0.015625`.
function globals.interval() end

---Player limit of the current server.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/globals#globalsmaxclients)
---@return integer
function globals.maxclients() end

---Name of the AxePrime account that is signed in.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/globals#globalsuser)
---@return string
function globals.user() end

---Version of the cheat.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/globals#globalsversion)
---@return string
function globals.version() end

---Writes a line to the script's console. Values are joined with spaces.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/script#print)
---@param ... any Any values.
function print(...) end

---Writes a highlighted warning to the script's console.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/script#warn)
---@param ... any Any values.
function warn(...) end

---Unique id of the script: `local:<name>` for a file or folder of yours, `market:<id>` for a market script.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/script#scriptid)
---@type string
script.id = nil

---Name of the script. For a package this is the `name` from its `script.json`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/script#scriptname)
---@type string
script.name = nil

---Whether the script was installed from the market.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/script#scriptmarket)
---@type boolean
script.market = nil

---Version of the scripting API. This reference describes version `2`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/script#scriptapi)
---@type integer
script.api = nil

---Stops this script. The current callback finishes, then the `shutdown` event fires.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/script#scriptunload)
function script.unload() end

---Stops this script and starts it again.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/script#scriptreload)
function script.reload() end

---Checks whether a permission was granted, without raising an error when it was not.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/script#scripthas_permission)
---@param name string `"http"`, `"file"`, `"sound"`, `"rage"`, `"ffi"` or `"insecure"`.
---@return boolean # `true` when the script may use that part of the API.
function script.has_permission(name) end

---Runs a function once after a delay.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/time#timeafter)
---@param seconds number Delay in seconds.
---@param fn fun() Function to run.
---@return integer # Timer id for `time.cancel`.
function time.after(seconds, fn) end

---Runs a function again and again at a fixed interval.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/time#timeevery)
---@param seconds number Interval in seconds. Timers are checked once per frame, so very short intervals run once per frame.
---@param fn fun() Function to run.
---@return integer # Timer id for `time.cancel`.
function time.every(seconds, fn) end

---Stops a timer. Ids of finished timers and of other scripts are ignored.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/time#timecancel)
---@param id integer Id returned by `time.after` or `time.every`.
function time.cancel(id) end

---High-resolution clock for measuring durations. The starting point is arbitrary; only differences mean something.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/time#timenow)
---@return number # Seconds.
function time.now() end

---Current time as a Unix timestamp.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/time#timeunix)
---@return integer # Seconds since 1 January 1970, UTC.
function time.unix() end

---Formats the current local time.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/core/time#timedate)
---@param format? string A `strftime` format. Default: `"%Y-%m-%d %H:%M:%S"`.
---@return string # The formatted time.
function time.date(format) end

---Your own pawn.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/entity#entitylocal_pawn)
---@return entity|nil # Your pawn, or `nil` when you are not in a match.
function entity.local_pawn() end

---Your own controller.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/entity#entitylocal_controller)
---@return entity|nil # Your controller, or `nil` when you are not in a match.
function entity.local_controller() end

---@class entity_players_filter
---@field enemy? boolean `true` for enemies only, `false` for teammates only. Both when left out.
---@field alive? boolean Leave out dead players.
---@field dormant? boolean Include players the server is not sending updates for.

---Lists player pawns.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/entity#entityplayers)
---@param filter? entity_players_filter
---@return entity[] # List of pawns.
function entity.players(filter) end

---Lists the controllers of all players on the server, dead ones included.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/entity#entitycontrollers)
---@return entity[] # List of controllers.
function entity.controllers() end

---Gets an entity by its index.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/entity#entityget)
---@param index integer Entity index.
---@return entity|nil
function entity.get(index) end

---Gets an entity by its handle, as returned by `ent:handle()`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/entity#entityfrom_handle)
---@param handle number Entity handle.
---@return entity|nil # The entity, or `nil` when it no longer exists.
function entity.from_handle(handle) end

---Lists all entities of a class.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/entity#entityby_class)
---@param name string Class name such as `C_SmokeGrenadeProjectile`, or a designer name such as `smokegrenade_projectile`.
---@return entity[] # List of entities.
function entity.by_class(name) end

---Whether the round is being played, after the freeze time.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesis_round_live)
---@return boolean
function game_rules.is_round_live() end

---Whether it is freeze time.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesfreeze_period)
---@return boolean
function game_rules.freeze_period() end

---Whether it is warmup.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_ruleswarmup_period)
---@return boolean
function game_rules.warmup_period() end

---Whether the match has started.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_ruleshas_match_started)
---@return boolean
function game_rules.has_match_started() end

---Whether the bomb is planted.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesbomb_planted)
---@return boolean
function game_rules.bomb_planted() end

---Whether the bomb lies on the ground.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesbomb_dropped)
---@return boolean
function game_rules.bomb_dropped() end

---Whether you play on an official server.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesvalve_dedicated)
---@return boolean
function game_rules.valve_dedicated() end

---Phase of the match.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesgame_phase)
---@return integer # One of `game_phase`.
function game_rules.game_phase() end

---Number of rounds that were played.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulestotal_rounds_played)
---@return integer
function game_rules.total_rounds_played() end

---Round number the game keeps.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesround_number)
---@return integer
function game_rules.round_number() end

---Team that won the last round.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesround_win_status)
---@return integer
function game_rules.round_win_status() end

---Why the last round ended, as a number of the game.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesround_win_reason)
---@return integer
function game_rules.round_win_reason() end

---When the round started.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesround_start_time)
---@return number # Game time in seconds.
function game_rules.round_start_time() end

---When the match started.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_rulesmatch_start_time)
---@return number # Game time in seconds.
function game_rules.match_start_time() end

---When the warmup ends.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_ruleswarmup_period_end)
---@return number # Game time in seconds.
function game_rules.warmup_period_end() end

---Phases returned by `game_rules.game_phase`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/game-rules#game_phase)
game_phase = {
    warmup = 0, -- Warmup.
    playing_standard = 1, -- A mode without halves.
    playing_first_half = 2, -- First half.
    playing_second_half = 3, -- Second half.
    halftime = 4, -- Break between the halves.
    match_ended = 5, -- The match is over.
}

---Simulates the grenade a player is holding, thrown the way the player is aiming now.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/grenade-prediction#nadesimulate_held)
---@param ent? entity Pawn that holds the grenade. You when left out.
---@return nade_path # The path. Empty when no grenade is held.
function nade.simulate_held(ent) end

---Simulates a throw from any point.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/grenade-prediction#nadesimulate)
---@param type integer|string One of `nade.type`, or its name. `"he"`, `"molotov"` and `"incendiary"` work as names too.
---@param start vec3 Where the grenade leaves the hand.
---@param velocity vec3 Its speed and direction in units per second.
---@return nade_path # The path.
function nade.simulate(type, start, velocity) end

---The path the cheat has already worked out for your held grenade. Cheaper than simulating it again.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/grenade-prediction#nadelocal_path)
---@return nade_path # The path. Empty when no grenade is held.
function nade.local_path() end

---Grenade types.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/grenade-prediction#nadetype)
nade.type = {
    explosive = 0, -- HE grenade.
    flash = 0, -- Flashbang.
    fire = 0, -- Molotov or incendiary.
    decoy = 0, -- Decoy.
    smoke = 0, -- Smoke grenade.
}

---@class lagcomp_records_options
---@field bones? boolean Include bone positions. Pass `false` when you do not need them, it is much cheaper.

---Lists the stored records of a player. The list is empty when there are none.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/lagcomp#lagcomprecords)
---@param ent entity Player pawn.
---@param options? lagcomp_records_options
---@return lag_record[] # List of records.
function lagcomp.records(ent, options) end

---Whether the game is predicting movement right now.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/prediction#predictionin_prediction)
---@return boolean
function prediction.in_prediction() end

---Whether the current command is predicted for the first time. Effects that must happen once per command belong here.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/prediction#predictionfirst_time)
---@return boolean
function prediction.first_time() end

---Whether prediction is paused.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/prediction#predictionengine_paused)
---@return boolean
function prediction.engine_paused() end

---The client's own tick.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/prediction#predictionclient_tick)
---@return integer
function prediction.client_tick() end

---Whether the ragebot is active.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#ragebotenabled)
---@return boolean
function ragebot.enabled() end

---The player the ragebot is aiming at.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#ragebottarget)
---@return entity|nil # Pawn of the target, or `nil`.
function ragebot.target() end

---Whether your weapon could fire right now.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#ragebotcan_fire)
---@return boolean
function ragebot.can_fire() end

---Counts the shots, hits and misses of the current round.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#ragebotstats)
---@return rage_stats # The counters.
function ragebot.stats() end

---Lists the players that can be chosen.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_target_contextcandidates)
---@return aim_candidate[] # List of candidates.
function aim_target_context_type:candidates() end

---Removes a player from the choice.
---
---Needs the `rage` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_target_contextskip)
---@param ent entity Pawn to leave out.
function aim_target_context_type:skip(ent) end

---Makes the ragebot consider only this player.
---
---Needs the `rage` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_target_contextforce)
---@param ent entity Pawn to aim at. Ignored when it is not among the candidates.
function aim_target_context_type:force(ent) end

---Lists the hitbox groups that will be checked.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_scan_contexthitboxes)
---@return string[] # Names out of `"head"`, `"neck"`, `"chest"`, `"stomach"`, `"legs"`, `"arms"` and `"body"`.
function aim_scan_context_type:hitboxes() end

---Chooses the hitbox groups to check.
---
---Needs the `rage` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_scan_contextset_hitboxes)
---@param names string[] Group names, see `:hitboxes()`.
function aim_scan_context_type:set_hitboxes(names) end

---Lists the hitbox groups that are preferred over the others.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_scan_contextpriority)
---@return string[] # Group names, see `:hitboxes()`.
function aim_scan_context_type:priority() end

---Chooses the hitbox groups to prefer. A group that is not among the hitboxes to check is ignored.
---
---Needs the `rage` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_scan_contextset_priority)
---@param names string[] Group names, see `:hitboxes()`. An empty table removes the priority.
function aim_scan_context_type:set_priority(names) end

---Lists the hitbox groups that are checked at several points instead of only the centre.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_scan_contextmultipoint)
---@return string[] # Group names, see `:hitboxes()`.
function aim_scan_context_type:multipoint() end

---Chooses the hitbox groups to check at several points. A group that is not among the hitboxes to check is ignored.
---
---Needs the `rage` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_scan_contextset_multipoint)
---@param names string[] Group names, see `:hitboxes()`. An empty table turns multipoint off.
function aim_scan_context_type:set_multipoint(names) end

---Stops the shot.
---
---Needs the `rage` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/ragebot#aim_point_contextcancel)
function aim_point_context_type:cancel() end

---@class trace_line_options
---@field mask? number|u64 What stops the trace, see `defs.trace_mask`.
---@field ignore? entity|entity[] Entity or list of entities to pass through.
---@field flags? integer Filter flags of the engine.

---Traces a straight line.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/trace#traceline)
---@param from vec3 Start point.
---@param to vec3 End point.
---@param options? trace_line_options
---@return trace_result # The result.
function trace.line(from, to, options) end

---@class trace_hull_options
---@field mask? number|u64 What stops the trace.
---@field ignore? entity|entity[] Entity or list of entities to pass through.
---@field flags? integer Filter flags of the engine.

---Traces a box. Use it to check whether something with a size fits, such as a player.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/trace#tracehull)
---@param from vec3 Start point.
---@param to vec3 End point.
---@param mins vec3 Lowest corner of the box, relative to the point.
---@param maxs vec3 Highest corner of the box, relative to the point.
---@param options? trace_hull_options
---@return trace_result # The result.
function trace.hull(from, to, mins, maxs, options) end

---Whether nothing blocks the line between two points. Your own pawn is ignored.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/trace#tracevisible)
---@param from vec3 Start point.
---@param to vec3 End point.
---@param target? entity Entity the line may end in, for example the player you are looking at.
---@return boolean
function trace.visible(from, to, target) end

---@class trace_bullet_options
---@field shooter? entity Pawn that shoots; its weapon is used. Your own pawn when left out.
---@field target? entity Only count hits on this pawn.
---@field accurate? boolean Trace against exact hitboxes.

---Simulates a bullet, including wall penetration, armour and falloff.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/game/trace#tracebullet)
---@param from vec3 Where the bullet starts.
---@param to vec3 A point the bullet flies through. The path continues up to the weapon's range.
---@param options? trace_bullet_options
---@return bullet_result # The result.
function trace.bullet(from, to, options) end

---Looks a console variable up.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/cvar#cvarfind)
---@param name string Name of the variable.
---@return convar|nil # The variable, or `nil` when there is none with this name.
function cvar.find(name) end

---Value as a whole number.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/cvar#convarint)
---@return integer
function convar_type:int() end

---Value as a decimal number.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/cvar#convarfloat)
---@return number
function convar_type:float() end

---Whether the value is anything but `0`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/cvar#convarbool)
---@return boolean
function convar_type:bool() end

---Value as text.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/cvar#convarstring)
---@return string
function convar_type:string() end

---Changes the value.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/cvar#convarset)
---@param value number|boolean New value.
function convar_type:set(value) end

---Whether a key is held.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputkey_down)
---@param key integer One of `input.vk`.
---@return boolean
function input.key_down(key) end

---Whether a key went down in this frame.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputkey_pressed)
---@param key integer One of `input.vk`.
---@return boolean
function input.key_pressed(key) end

---Whether a key went up in this frame.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputkey_released)
---@param key integer One of `input.vk`.
---@return boolean
function input.key_released(key) end

---Virtual key codes.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputvk)
---@type table<string, integer>
input.vk = nil

---Position of the cursor.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputmouse_pos)
---@return vec2 # Position in screen pixels.
function input.mouse_pos() end

---Whether a mouse button is held.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputmouse_down)
---@param button integer `0` left, `1` right, `2` middle, `3` and `4` side buttons.
---@return boolean
function input.mouse_down(button) end

---Whether a mouse button went down in this frame.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputmouse_clicked)
---@param button integer `0` left, `1` right, `2` middle, `3` and `4` side buttons.
---@return boolean
function input.mouse_clicked(button) end

---Whether a mouse button went up in this frame.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputmouse_released)
---@param button integer `0` left, `1` right, `2` middle, `3` and `4` side buttons.
---@return boolean
function input.mouse_released(button) end

---How far the mouse wheel was turned in this frame.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputwheel)
---@return number # Positive when scrolling up, negative when scrolling down.
function input.wheel() end

---Your view angles.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputview_angles)
---@return vec3 # Pitch, yaw and roll as `x`, `y` and `z`.
function input.view_angles() end

---Turns your view.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputset_view_angles)
---@param angles vec3 Pitch, yaw and roll as `x`, `y` and `z`.
function input.set_view_angles(angles) end

---Whether the camera is in third person.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputthird_person)
---@return boolean
function input.third_person() end

---Whether the menu is open.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputmenu_open)
---@return boolean
function input.menu_open() end

---Size of the drawing area.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputdisplay_size)
---@return vec2 # Width and height in pixels.
function input.display_size() end

---Duration of the last frame.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#inputdelta_time)
---@return number # Seconds.
function input.delta_time() end

---Copies text to the clipboard.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#clipboardset)
---@param text string The text.
function clipboard.set(text) end

---Reads the clipboard.
---
---Needs the `insecure` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/input/input#clipboardget)
---@return string # Text in the clipboard.
function clipboard.get() end

---Encodes text or binary data.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/base64#base64encode)
---@param data string Data to encode.
---@return string
function base64.encode(data) end

---Decodes Base64 text.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/base64#base64decode)
---@param text string Text to decode.
---@return string
function base64.decode(text) end

---Use it like a table with string keys. Set a key to `nil` to delete it.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/db#db)
---@type table<string, any>
db = {}

---Reads a whole file.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/filesystem#fsread)
---@param path string Path of the file.
---@return string|nil # Content of the file, or `nil` when it could not be read.
function fs.read(path) end

---Writes a file and replaces what was in it.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/filesystem#fswrite)
---@param path string Path of the file.
---@param content string New content.
---@return boolean # Whether it worked.
function fs.write(path, content) end

---Adds text to the end of a file. The file is created when it does not exist.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/filesystem#fsappend)
---@param path string Path of the file.
---@param content string Text to add.
---@return boolean # Whether it worked.
function fs.append(path, content) end

---Whether a file or folder exists.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/filesystem#fsexists)
---@param path string Path to check.
---@return boolean
function fs.exists(path) end

---Whether the path is a file.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/filesystem#fsis_file)
---@param path string Path to check.
---@return boolean
function fs.is_file(path) end

---Whether the path is a folder.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/filesystem#fsis_dir)
---@param path string Path to check.
---@return boolean
function fs.is_dir(path) end

---Lists the names of the files and folders in a folder.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/filesystem#fslist)
---@param path? string Path of the folder. The script's own folder when left out.
---@return string[] # List of names.
function fs.list(path) end

---Creates a folder.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/filesystem#fsmkdir)
---@param path string Path of the folder.
---@return boolean # Whether it worked.
function fs.mkdir(path) end

---Deletes a file or folder.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/filesystem#fsremove)
---@param path string Path to delete.
---@return boolean # Whether it worked.
function fs.remove(path) end

---SHA-256, for checking whether data was changed.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/hash#hashsha256)
---@param data string Data to hash.
---@return string # 64 hexadecimal digits.
function hash.sha256(data) end

---FNV-1a, 32 bits. The cheat uses it for setting paths and interface names.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/hash#hashfnv)
---@param text string Text to hash.
---@return integer
function hash.fnv(text) end

---MurmurHash, 64 bits. The game uses it for resource names.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/hash#hashmurmur)
---@param text string Text to hash.
---@return u64
function hash.murmur(text) end

---@class http_get_options
---@field headers? table<string, string> Headers to send, at most 32. `Host` and `Content-Length` are set for you.

---Sends a GET request.
---
---Needs the `http` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/http#httpget)
---@param url string Address, starting with `http://` or `https://`.
---@param options? http_get_options
---@param callback fun(response: http_response) Receives the response.
---@return integer # Request id for `http.cancel`.
---@overload fun(url: string, callback: fun(response: http_response)): integer
function http.get(url, options, callback) end

---@class http_post_options
---@field headers? table<string, string> Headers to send, at most 32.

---Sends a POST request.
---
---Needs the `http` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/http#httppost)
---@param url string Address, starting with `http://` or `https://`.
---@param body string Text to send.
---@param options? http_post_options
---@param callback fun(response: http_response) Receives the response.
---@return integer # Request id for `http.cancel`.
---@overload fun(url: string, body: string, callback: fun(response: http_response)): integer
function http.post(url, body, options, callback) end

---Forgets a request. Its callback will not run.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/http#httpcancel)
---@param id integer Id returned by `http.get` or `http.post`.
function http.cancel(id) end

---Converts a value to JSON.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/json#jsonencode)
---@param value any Booleans, numbers, strings and tables.
---@param pretty? boolean Add line breaks and indentation.
---@return string # JSON text.
function json.encode(value, pretty) end

---Converts JSON to a value.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/json#jsondecode)
---@param text string JSON text.
---@return any # The value. `null` becomes `nil`.
---@return string|nil # `"invalid json"` when the text could not be read.
function json.decode(text) end

---Joins a room. You receive its messages from then on.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/net#netjoin)
---@param room string Name of the room, at most 64 characters.
function net.join(room) end

---Leaves a room.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/net#netleave)
---@param room string Name of the room.
function net.leave(room) end

---Sends a value to everybody else in a room. You have to join the room first.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/net#netsend)
---@param room string Name of the room.
---@param value any Anything `json.encode` accepts, at most 16 KB.
---@return boolean # `false` when it was not sent, for example because the cheat is offline or the limit is reached.
function net.send(room, value) end

---Adds a function that receives the messages of all rooms you joined.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/net#neton)
---@param fn fun(room: string, data: any) Receives the name of the room and the value that was sent. At most 16 functions can be added.
function net.on(fn) end

---Removes all functions added with `net.on`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/net#netoff)
function net.off() end

---How far the client shows other players in the past.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/network-client#network_clientinterpolation)
---@return number # Seconds.
function network_client.interpolation() end

---Whether the client should predict movement right now.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/network-client#network_clientshould_predict)
---@return boolean
function network_client.should_predict() end

---Last server tick the client has confirmed.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/network-client#network_clientdelta_tick)
---@return integer
function network_client.delta_tick() end

---Whether a file exists.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/resources#resourcesexists)
---@param path string Path inside `scripts/resources`.
---@return boolean
function resources.exists(path) end

---Reads a file as text.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/resources#resourcesread)
---@param path string Path inside `scripts/resources`.
---@return string|nil # Content of the file, or `nil` when it could not be read.
function resources.read(path) end

---Reads a file as a list of bytes.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/resources#resourcesread_bytes)
---@param path string Path inside `scripts/resources`.
---@return integer[] # Bytes from 0 to 255. Empty when the file could not be read.
function resources.read_bytes(path) end

---Size of a file.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/resources#resourcessize)
---@param path string Path inside `scripts/resources`.
---@return integer # Bytes, `0` when the file does not exist.
function resources.size(path) end

---Full path of a file on the disk.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/resources#resourcespath)
---@param path string Path inside `scripts/resources`.
---@return string # The path, or an empty string when it leads out of the folder.
function resources.path(path) end

---Lists the names of the files in a folder.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/resources#resourceslist)
---@param path? string Folder inside `scripts/resources`. The folder itself when left out.
---@return string[] # List of names.
function resources.list(path) end

---Creates an empty archive in memory.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zipcreate)
---@return zip_archive
function zip.create() end

---Opens an archive from a file.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zipopen)
---@param path string Path of the archive.
---@return zip_archive
function zip.open(path) end

---Opens an archive from memory.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zipopen_stream)
---@param bytes integer[] Content of the archive as bytes, for example from `resources.read_bytes`.
---@return zip_archive
function zip.open_stream(bytes) end

---Lists what is in the archive.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zip_archiveget_files)
---@return string[] # Paths inside the archive.
function zip_archive_type:get_files() end

---Whether the archive contains a file.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zip_archiveexists)
---@param name string Path inside the archive.
---@return boolean
function zip_archive_type:exists(name) end

---Reads a file as text.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zip_archiveread)
---@param name string Path inside the archive.
---@return string
function zip_archive_type:read(name) end

---Reads a file as a list of bytes.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zip_archiveread_stream)
---@param name string Path inside the archive.
---@return integer[] # Bytes from 0 to 255.
function zip_archive_type:read_stream(name) end

---Adds a file with text.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zip_archivewrite)
---@param name string Path inside the archive.
---@param content string Content of the file.
function zip_archive_type:write(name, content) end

---Adds a file from a list of bytes.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zip_archivewrite_stream)
---@param name string Path inside the archive.
---@param bytes integer[] Bytes from 0 to 255.
function zip_archive_type:write_stream(name, bytes) end

---Writes the archive to a file.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zip_archivesave)
---@param path string Path of the new archive.
function zip_archive_type:save(path) end

---Unpacks one file.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zip_archiveextract)
---@param name string Path inside the archive.
---@param path string Where to put it.
function zip_archive_type:extract(name, path) end

---Unpacks everything.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/network/zip#zip_archiveextract_all)
---@param path string Folder to unpack into.
function zip_archive_type:extract_all(path) end

---@class chams_set_options
---@field enabled? boolean Turn chams on or off for this entity. Follows the menu when left out.
---@field material? integer Material index, from 0 to `chams.material_count() - 1`.
---@field visible? color Colour of the parts you can see.
---@field invisible? color Colour of the parts behind walls.

---Sets the material and colours of an entity. Calling it again replaces the previous values.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/chams#chamsset)
---@param ent entity Entity to change.
---@param options chams_set_options
function chams.set(ent, options) end

---Removes the override of one entity.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/chams#chamsremove)
---@param ent entity Entity that was passed to `chams.set`.
function chams.remove(ent) end

---Removes all overrides of your script.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/chams#chamsclear)
function chams.clear() end

---Number of available materials, including the ones created by scripts.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/chams#chamsmaterial_count)
---@return integer
function chams.material_count() end

---Creates a material from a material description.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/chams#chamscreate_material)
---@param name string Name of the material.
---@param kv string Material in the engine's KV3 text format.
---@return integer|nil # Index for `chams.set`, or `nil` when the material could not be created.
function chams.create_material(name, kv) end

---Adds a line of text to every player box. Using the same name again replaces the item.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/esp#esptext)
---@param name string Name of the item, unique within your script.
---@param side string `"top"`, `"bottom"`, `"left"` or `"right"`.
---@param color color Colour of the text when the callback returns none. White when left out.
---@param fn fun(pawn: entity): string|nil, color|nil Returns the text and, if you like, a colour for this player. Return `nil` to hide the item for that player.
---@overload fun(name: string, side: string, fn: fun(pawn: entity): string|nil, color|nil)
function esp.text(name, side, color, fn) end

---Adds a bar to every player box.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/esp#espbar)
---@param name string Name of the item, unique within your script.
---@param side string `"top"`, `"bottom"`, `"left"` or `"right"`.
---@param color color Colour of the bar.
---@param fn fun(pawn: entity): number|nil, color|nil Returns how full the bar is, from 0 to 1, and optionally a colour. Return `nil` to hide the bar for that player.
function esp.bar(name, side, color, fn) end

---Removes an item. Your items also disappear when the script stops.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/esp#espremove)
---@param name string Name the item was added with.
function esp.remove(name) end

---Adds a row to the keybind list. The list has to be enabled in the menu.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/esp#indicatorsadd)
---@param name string Name of the row, unique within your script.
---@param fn fun(): string|nil Returns the text of the row, or `nil` to hide it.
---@return indicator # Handle to remove the row.
function indicators.add(name, fn) end

---Removes the row.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/esp#indicatorremove)
function indicator_type:remove() end

---Shows a notification of the menu.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/game-ui#notify)
---@param text string Text of the notification, at most 256 characters.
---@param type? integer Look of the notification, see `notify_type`. Default: `notify_type.info`.
---@param duration? integer How long it stays, in milliseconds. Default: `3000`.
function notify(text, type, duration) end

---Looks for `notify`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/game-ui#notify_type)
notify_type = {
    none = 0, -- No icon.
    success = 0, -- Something worked.
    warning = 0, -- The user should have a look.
    error = 0, -- Something failed.
    info = 0, -- Neutral information.
}

---Opens a dialog of the game with up to two buttons.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/game-ui#game_uishow_message)
---@param title string Title of the dialog.
---@param message string Text of the dialog.
---@param show_ok? boolean Show the OK button. Default: `true`.
---@param show_cancel? boolean Show the Cancel button. Default: `false`.
---@param ok_command? string Console command to run when OK is pressed.
---@param cancel_command? string Console command to run when Cancel is pressed.
function game_ui.show_message(title, message, show_ok, show_cancel, ok_command, cancel_command) end

---Translates one of the game's text tokens into the language the game is set to.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/game-ui#localize)
---@param token string Token, starting with `#`.
---@return string # The translated text.
function localize(token) end

---Whether the interface is ready to be used.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#panoramais_available)
---@return boolean
function panorama.is_available() end

---Runs JavaScript.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#panoramarun)
---@param js string JavaScript source.
---@param context_id? string Id of the panel to run in. The root panel when left out.
---@return boolean # `false` when the panel was not found or the interface is not ready.
function panorama.run(js, context_id) end

---Looks a panel up by id, in the whole tree.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#panoramafind)
---@param id string Id of the panel.
---@return ui_panel|nil # The panel, or `nil`.
function panorama.find(id) end

---The topmost panel.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#panoramaroot)
---@return ui_panel|nil
function panorama.root() end

---The panel of the main menu.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#panoramamain_menu)
---@return ui_panel|nil
function panorama.main_menu() end

---Sends an event to the interface.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#panoramadispatch_event)
---@param event string Name of the event.
---@param ... any Arguments of the event.
---@return boolean # `false` when the interface or the panel is not available.
function panorama.dispatch_event(event, ...) end

---Whether the panel still exists.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#ui_panelis_valid)
---@return boolean
function ui_panel_type:is_valid() end

---Direct children of the panel.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#ui_panelchildren)
---@return ui_panel[]
function ui_panel_type:children() end

---Looks a panel up inside this one.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#ui_panelfind_child)
---@param id string Id of the panel.
---@return ui_panel|nil
function ui_panel_type:find_child(id) end

---Runs JavaScript in the context of this panel.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#ui_panelrun)
---@param js string JavaScript source.
---@return boolean
function ui_panel_type:run(js) end

---Sends an event to this panel.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#ui_paneldispatch_event)
---@param event string Name of the event.
---@param ... any Arguments of the event.
---@return boolean # `false` when the interface or the panel is not available.
function ui_panel_type:dispatch_event(event, ...) end

---Shows or hides the panel.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#ui_panelset_visible)
---@param visible boolean Whether the panel is shown.
function ui_panel_type:set_visible(visible) end

---Deletes the panel.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#ui_panelremove)
function ui_panel_type:remove() end

---Describes the panel and everything in it. Handy to find ids.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/panorama#ui_paneldump_tree)
---@param depth? integer How many levels to include, at most 32. Default: `8`.
---@return string # One line per panel.
function ui_panel_type:dump_tree(depth) end

---Creates an effect. Place it with `particle:set_control` before it becomes visible.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/particles#particlescreate)
---@param path string Path of a `.vpcf` effect.
---@param duration? number Seconds until the effect is removed. Without it, the effect stays until you destroy it.
---@return particle # The effect. `particle:is_valid()` is `false` when it could not be created.
function particles.create(path, duration) end

---Creates an effect at a position.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/particles#particlescreate_at)
---@param path string Path of a `.vpcf` effect.
---@param position vec3 Position in the game world.
---@param duration? number Seconds until the effect is removed.
---@return particle # The effect. `particle:is_valid()` is `false` when it could not be created.
function particles.create_at(path, position, duration) end

---Removes every effect your script created.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/particles#particlesdestroy_all)
function particles.destroy_all() end

---Whether the effect still exists.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/particles#particleis_valid)
---@return boolean
function particle_type:is_valid() end

---Sets one of the effect's control points. What each point does depends on the effect; point `0` is usually its position.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/particles#particleset_control)
---@param index integer Control point, see `defs.particle_cp`.
---@param value vec3 Position, colour or other value, packed into a vector.
function particle_type:set_control(index, value) end

---Feeds a path to effects that follow one, such as tracers and trails.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/particles#particleinitialize)
---@param points vec3[] Points of the path.
---@param times? number[] Time of each point in seconds. Ignored unless it has as many entries as `points`.
function particle_type:initialize(points, times) end

---Removes the effect.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/particles#particledestroy)
function particle_type:destroy() end

---Draws the outline of a rectangle.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderrect)
---@param pos vec2 Top-left corner.
---@param size vec2 Width and height.
---@param color color Outline colour.
---@param rounding? number Corner radius. Default: `0`.
---@param thickness? number Line width. Default: `1`.
function render.rect(pos, size, color, rounding, thickness) end

---Draws a filled rectangle.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderrect_filled)
---@param pos vec2 Top-left corner.
---@param size vec2 Width and height.
---@param color color Fill colour.
---@param rounding? number Corner radius. Default: `0`.
function render.rect_filled(pos, size, color, rounding) end

---Fills a rectangle with a colour in each corner. The colours go clockwise, starting at the top left.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendergradient)
---@param pos vec2 Top-left corner.
---@param size vec2 Width and height.
---@param top_left color Colour of the top-left corner.
---@param top_right color Colour of the top-right corner.
---@param bottom_right color Colour of the bottom-right corner.
---@param bottom_left color Colour of the bottom-left corner.
function render.gradient(pos, size, top_left, top_right, bottom_right, bottom_left) end

---Draws a straight line.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderline)
---@param from vec2 Start point.
---@param to vec2 End point.
---@param color color Line colour.
---@param thickness? number Line width. Default: `1`.
function render.line(from, to, color, thickness) end

---Draws a line that fades from one colour to another.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderline_gradient)
---@param from vec2 Start point.
---@param to vec2 End point.
---@param from_color color Colour at the start.
---@param to_color color Colour at the end.
---@param thickness? number Line width. Default: `1`.
function render.line_gradient(from, to, from_color, to_color, thickness) end

---Draws a dashed line.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderdashed_line)
---@param from vec2 Start point.
---@param to vec2 End point.
---@param color color Line colour.
---@param thickness? number Line width. Default: `1`.
---@param dash? number Length of each dash. Default: `5`.
---@param gap? number Space between dashes. Default: `5`.
function render.dashed_line(from, to, color, thickness, dash, gap) end

---Draws a line with an arrow head at its end.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderarrow)
---@param from vec2 Start point.
---@param to vec2 Tip of the arrow.
---@param color color Line colour.
---@param thickness? number Line width. Default: `1`.
---@param head_size? number Size of the head. Default: `10`.
function render.arrow(from, to, color, thickness, head_size) end

---Draws the outline of a circle.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendercircle)
---@param center vec2 Centre point.
---@param radius number Radius.
---@param color color Outline colour.
---@param segments? integer Number of edges; more edges look rounder. Default: `36`.
---@param thickness? number Line width. Default: `1`.
function render.circle(center, radius, color, segments, thickness) end

---Draws a filled circle.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendercircle_filled)
---@param center vec2 Centre point.
---@param radius number Radius.
---@param color color Fill colour.
---@param segments? integer Number of edges. Default: `36`.
function render.circle_filled(center, radius, color, segments) end

---Draws a part of a circle's outline.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderarc)
---@param center vec2 Centre point.
---@param radius number Radius.
---@param from_angle number Start angle in radians. `0` points right, angles grow clockwise.
---@param to_angle number End angle in radians.
---@param color color Line colour.
---@param thickness? number Line width. Default: `1`.
---@param segments? integer Number of edges. Default: `36`.
function render.arc(center, radius, from_angle, to_angle, color, thickness, segments) end

---Draws a soft circle that fades from its centre to its edge.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderglow_circle)
---@param center vec2 Centre point.
---@param radius number Radius.
---@param inner color Colour in the centre.
---@param outer color Colour at the edge.
---@param intensity? number Strength of the glow. Default: `1`.
function render.glow_circle(center, radius, inner, outer, intensity) end

---Draws the outline of a triangle.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendertriangle)
---@param a vec2 First corner.
---@param b vec2 Second corner.
---@param c vec2 Third corner.
---@param color color Outline colour.
---@param thickness? number Line width. Default: `1`.
function render.triangle(a, b, c, color, thickness) end

---Draws a filled triangle.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendertriangle_filled)
---@param a vec2 First corner.
---@param b vec2 Second corner.
---@param c vec2 Third corner.
---@param color color Fill colour.
function render.triangle_filled(a, b, c, color) end

---Draws a shape through a list of points.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderpolygon)
---@param points vec2[] At least 2 and at most 512 points.
---@param color color Line or fill colour.
---@param filled? boolean Fill the shape instead of drawing its outline. Default: `false`.
---@param thickness? number Line width of the outline. Default: `1`.
function render.polygon(points, color, filled, thickness) end

---Draws a soft shadow around a rectangle. Draw it before the rectangle it belongs to.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendershadow)
---@param pos vec2 Top-left corner of the rectangle.
---@param size vec2 Width and height of the rectangle.
---@param color color Shadow colour.
---@param radius number How far the shadow spreads.
---@param rounding? number Corner radius of the rectangle. Default: `0`.
function render.shadow(pos, size, color, radius, rounding) end

---Blurs the game behind a rectangle.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderblur)
---@param pos vec2 Top-left corner.
---@param size vec2 Width and height.
---@param strength? number Strength of the blur. Default: `2.25`.
function render.blur(pos, size, strength) end

---Limits the following drawing to a rectangle, until `render.unclip` is called.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderclip)
---@param pos vec2 Top-left corner of the visible area.
---@param size vec2 Width and height of the visible area.
function render.clip(pos, size) end

---Ends the area started by the last `render.clip`. Areas left open are closed at the end of the frame.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderunclip)
function render.unclip() end

---Draws text.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendertext)
---@param font font|nil Font from `render.font`, or `nil` for the default Verdana.
---@param pos vec2 Top-left corner of the text, or its centre when a `center` flag is used.
---@param color color Text colour.
---@param text string The text.
---@param flags? integer Sum of `render.text_flags`. Default: `0`.
function render.text(font, pos, color, text, flags) end

---Measures text.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendertext_size)
---@param font font|nil Font from `render.font`, or `nil` for the default Verdana.
---@param text string The text to measure.
---@return vec2 # Width and height. `vec2(0, 0)` until the font is ready.
function render.text_size(font, text) end

---Loads a font. Call it once and keep the result; do not call it every frame.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderfont)
---@param name string Name of a built-in font, or the path of a font file in your script's folder.
---@param size? number Height in pixels. Required for font files.
---@param flags? integer Sum of `render.font_flags`. Defaults to `outline`.
---@return font # Font handle. It may take a frame until it is ready.
function render.font(name, size, flags) end

---Options for `render.text` and `render.world_text`. Combine them with `utils.flags`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendertext_flags)
render.text_flags = {
    none = 0, -- Plain text.
    center_x = 0, -- Centre horizontally on the position.
    center_y = 0, -- Centre vertically on the position.
    outline = 0, -- Dark outline around the text.
    shadow = 0, -- Drop shadow below the text.
}

---Options for `render.font`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderfont_flags)
render.font_flags = {
    none = 0, -- Smooth text without an outline.
    mono = 0, -- No smoothing, for pixel fonts.
    no_hint = 0, -- Turn hinting off.
    bold = 0, -- Bolder glyphs.
    italic = 0, -- Slanted glyphs.
    sharp = 0, -- Sharper edges.
    outline = 0, -- Outline baked into the glyphs.
}

---Loads an image file.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendertexture)
---@param path string Image path, relative to your script's folder.
---@param width? integer Width to rasterise an SVG at. `128` when left out.
---@param height? integer Height to rasterise an SVG at. `128` when left out.
---@return texture # Texture handle. It loads in the background, see `texture:ready()`.
function render.texture(path, width, height) end

---Draws a texture.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderimage)
---@param texture texture Texture from `render.texture`.
---@param pos vec2 Top-left corner.
---@param size vec2 Width and height to draw at.
---@param tint? color Colour the image is multiplied with. White when left out.
---@param uv_min? vec2 Top-left corner of the part to draw, from 0 to 1.
---@param uv_max? vec2 Bottom-right corner of the part to draw, from 0 to 1.
function render.image(texture, pos, size, tint, uv_min, uv_max) end

---Loads an animated GIF.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendergif)
---@param path string Path of the GIF, relative to your script's folder.
---@return gif # Animation handle, see `gif`.
function render.gif(path) end

---Draws the current frame of an animation.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#rendergif_draw)
---@param gif gif Animation from `render.gif`.
---@param pos vec2 Top-left corner.
---@param size vec2 Width and height to draw at.
---@param tint? color Colour the image is multiplied with.
function render.gif_draw(gif, pos, size, tint) end

---Converts a world position to a screen position.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderworld_to_screen)
---@param world vec3 Position in the game world.
---@return vec2|nil # Screen position, or `nil` when the point is behind the camera.
function render.world_to_screen(world) end

---Draws text at a world position.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderworld_text)
---@param font font|nil Font from `render.font`, or `nil` for the default Verdana.
---@param world vec3 Position in the game world.
---@param color color Text colour.
---@param text string The text.
---@param flags? integer Sum of `render.text_flags`.
function render.world_text(font, world, color, text, flags) end

---Draws a flat circle on the ground plane.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderworld_circle)
---@param origin vec3 Centre of the circle.
---@param radius number Radius in game units.
---@param color color Circle colour.
---@param filled? boolean Fill the circle. Default: `false`.
function render.world_circle(origin, radius, color, filled) end

---Draws the edges of a box.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderworld_box)
---@param mins vec3 Lowest corner, in world coordinates.
---@param maxs vec3 Highest corner, in world coordinates.
---@param color color Line colour.
---@param thickness? number Line width. Default: `1`.
function render.world_box(mins, maxs, color, thickness) end

---Draws a ring with a colour gradient that can be partly complete.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderworld_ring)
---@param origin vec3 Centre of the ring.
---@param radius number Radius in game units.
---@param points integer Number of edges.
---@param from_color color Colour at the start.
---@param to_color color Colour at the end.
---@param thickness number Line width.
---@param progress? number How much of the ring is drawn, from 0 to 1. Default: `1`.
function render.world_ring(origin, radius, points, from_color, to_color, thickness, progress) end

---Size of the area you can draw on.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderscreen)
---@return vec2 # Width and height in pixels.
function render.screen() end

---Duration of the last rendered frame.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderframe_time)
---@return number # Seconds.
function render.frame_time() end

---Current frame rate.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/render#renderfps)
---@return number # Frames per second.
function render.fps() end

---Adds an entry to the menu's sidebar, or attaches to a built-in one.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#uitab)
---@param name string Title of the tab. `"visuals"`, `"misc"`, `"world"` and `"scripts"` add your groups to that built-in section instead.
---@param icon? string One character from the menu's icon font. A default icon is used when left out.
---@return ui_tab # The tab.
function ui.tab(name, icon) end

---Adds a group to your script's entry in the **Scripts** tab. The quickest choice for a small script.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#uigroup)
---@param name string Title of the group.
---@return ui_group # The group.
function ui.group(name) end

---Adds a group to a tab.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_tabgroup)
---@param name string Title of the group.
---@return ui_group # The group.
function ui_tab_type:group(name) end

---Adds a switch. The user can bind it to a key in the menu.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_grouptoggle)
---@param label string Text of the row.
---@param default? boolean Initial value. Default: `false`.
---@return ui_element # Element whose value is a `boolean`.
function ui_group_type:toggle(label, default) end

---Adds a slider.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_groupslider)
---@param label string Text of the row.
---@param min number Lowest value.
---@param max number Highest value.
---@param default? number Initial value. `min` when left out.
---@param format? string How the value is shown, for example `"%d ms"` or `"%.1f"`.
---@return ui_element # Element whose value is a `number`.
function ui_group_type:slider(label, min, max, default, format) end

---Adds a dropdown with one choice.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_groupcombo)
---@param label string Text of the row.
---@param items string[] Names of the choices.
---@param default? string|integer Name or 1-based index of the initial choice. The first one when left out.
---@return ui_element # Element whose value is the chosen name.
function ui_group_type:combo(label, items, default) end

---Adds a dropdown with several choices.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_groupmulti)
---@param label string Text of the row.
---@param items string[] Names of the choices, at most 31.
---@param default? string[] Names that are selected at first.
---@return ui_element # Element whose value is a table with `true` for every selected name.
function ui_group_type:multi(label, items, default) end

---Adds a colour picker.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_groupcolor)
---@param label string Text of the row.
---@param default? color Initial colour.
---@param alpha? boolean Let the user change the opacity. Default: `true`.
---@return ui_element # Element whose value is a `color`.
function ui_group_type:color(label, default, alpha) end

---Adds a button.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_groupbutton)
---@param label string Text of the button.
---@param fn? fun(element: ui_element) Function to run on a click. `:on_change` works as well.
---@return ui_element # The element. It has no value.
function ui_group_type:button(label, fn) end

---Adds a text field. Its content is saved for the script and restored the next time it loads. It is not part of the config, so switching configs does not change it.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_grouptext)
---@param label string Text of the row.
---@param default? string Text used until something has been saved.
---@return ui_element # Element whose value is a `string` of at most 256 characters.
function ui_group_type:text(label, default) end

---Adds a line of text.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_grouplabel)
---@param text string The text.
---@return ui_element # The element.
function ui_group_type:label(text) end

---Adds a dividing line.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#ui_groupseparator)
function ui_group_type:separator() end

---Looks up one of the cheat's settings.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#uifind)
---@param path string Setting path, see `ui.paths`.
---@return ui_setting|nil # The setting, or `nil` when the path does not exist.
function ui.find(path) end

---Lists the paths `ui.find` accepts.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#uipaths)
---@param prefix? string Only paths that start with this text.
---@return string[] # Sorted list of paths.
function ui.paths(prefix) end

---Whether the menu is open.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/render/ui#uimenu_open)
---@return boolean
function ui.menu_open() end

---Offset of a field inside a class of the game.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#schemaoffset)
---@param module string Module the class belongs to, for example `client.dll`.
---@param class string Name of the class.
---@param field string Name of the field.
---@return integer|nil # Offset in bytes, or `nil` when the field does not exist.
function schema.offset(module, class, field) end

---Gets a loaded module.
---
---Needs the `ffi or insecure` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#module)
---@param name string File name, for example `client.dll`.
---@return module_t
function module(name) end

---File name of the module.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#module_tname)
---@return string
function module_t_type:name() end

---Address the module is loaded at.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#module_tbase)
---@return u64
function module_t_type:base() end

---Handle of the module.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#module_thandle)
---@return u64
function module_t_type:handle() end

---Searches the module for a byte pattern.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#module_tscan_pattern)
---@param pattern string Bytes in hexadecimal, with `?` for any byte.
---@return u64 # Address of the first match, or `0`.
function module_t_type:scan_pattern(pattern) end

---Address of an interface.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#module_tget_interface)
---@param hash integer `hash.fnv` of the interface name.
---@return u64
function module_t_type:get_interface(hash) end

---Address of an exported function.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#module_tget_export_address)
---@param name string Name of the export.
---@return u64
function module_t_type:get_export_address(name) end

---Address of an exported function, looked up by Windows.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#module_tget_proc_address)
---@param name string Name of the export.
---@return u64
function module_t_type:get_proc_address(name) end

---Looks the module up again, for modules that are loaded later.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#module_tretrieve)
---@return boolean
function module_t_type:retrieve() end

---Wraps an address.
---
---Needs the `ffi or insecure` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#pointer)
---@param address? u64|number Address to start at.
---@return pointer_t
function pointer(address) end

---Whether the pointer is not empty.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#pointer_tis_valid)
---@return boolean
function pointer_t_type:is_valid() end

---The address.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#pointer_tget)
---@return u64
function pointer_t_type:get() end

---Moves the pointer.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#pointer_toffset)
---@param bytes integer Distance in bytes.
---@return pointer_t
function pointer_t_type:offset(bytes) end

---Follows the pointer.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#pointer_tdereference)
---@param count? integer How often to follow it. Default: `1`.
---@return pointer_t
function pointer_t_type:dereference(count) end

---Resolves a relative address inside an instruction.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#pointer_tabsolute)
---@param pre integer Bytes before the relative address.
---@param post integer Bytes after it.
---@return pointer_t
function pointer_t_type:absolute(pre, post) end

---New pointer at a distance from this one.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#pointer_tget_field_ptr)
---@param bytes integer Distance in bytes.
---@return pointer_t
function pointer_t_type:get_field_ptr(bytes) end

---Whether the script may use the resource system.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#resource_systemis_allowed)
---@return boolean
function resource_system.is_allowed() end

---The game's resource system.
---
---Needs the `insecure` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#resource_systemget)
---@return resource_system_t|nil
function resource_system.get() end

---Packs four characters into a number, as used for resource types.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#resource_systemmake_tag)
---@param tag string Exactly four characters.
---@return integer # The number, or `0` when the length is wrong.
function resource_system.make_tag(tag) end

---Loads a resource.
---
---Needs the `insecure` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#resource_system_tload_resource)
---@param name string Path of the resource.
---@param extension number|u64 Resource type from `resource_system.make_tag`.
---@return boolean
function resource_system_t_type:load_resource(name, extension) end

---Loads a resource ahead of time.
---
---Needs the `insecure` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#resource_system_tpre_cache)
---@param name string Path of the resource.
---@param extension number|u64 Resource type from `resource_system.make_tag`.
---@return boolean
function resource_system_t_type:pre_cache(name, extension) end

---Name of the resource that belongs to a hash.
---
---Needs the `insecure` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/advanced-apis#resource_system_tfind_or_register_by_hash)
---@param hash number|u64 Hash of the resource, see `hash.murmur`.
---@return string
function resource_system_t_type:find_or_register_by_hash(hash) end

---Keeps a number inside a range.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathclamp)
---@param value number The number.
---@param min number Lowest result.
---@param max number Highest result.
---@return number
function math.clamp(value, min, max) end

---Blends between two numbers.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathlerp)
---@param from number Result at `t = 0`.
---@param to number Result at `t = 1`.
---@param t number Position between the two. Values outside 0 to 1 go beyond them.
---@return number
function math.lerp(from, to, t) end

---Moves a number from one range to another.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathremap)
---@param value number The number.
---@param in_min number Start of the range it is in.
---@param in_max number End of the range it is in.
---@param out_min number Start of the new range.
---@param out_max number End of the new range.
---@return number
function math.remap(value, in_min, in_max, out_min, out_max) end

---Like `math.remap`, but the result never leaves the new range.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathremap_clamped)
---@param value number The number.
---@param in_min number Start of the range it is in.
---@param in_max number End of the range it is in.
---@param out_min number Start of the new range.
---@param out_max number End of the new range.
---@return number
function math.remap_clamped(value, in_min, in_max, out_min, out_max) end

---Brings a yaw into the range from -180 to 180.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathnormalize_yaw)
---@param yaw number Yaw in degrees.
---@return number
function math.normalize_yaw(yaw) end

---Shortest way from one angle to another.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathangle_diff)
---@param a number Target angle in degrees.
---@param b number Starting angle in degrees.
---@return number # `a - b`, brought into the range from -180 to 180.
function math.angle_diff(a, b) end

---Limits the pitch to ±89 and brings the yaw into the range from -180 to 180. The roll stays.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathnormalize)
---@param angles vec3 Angles in degrees.
---@return vec3
function math.normalize(angles) end

---Wraps pitch and yaw into their ranges and sets the roll to `0`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathnormalize_angles)
---@param angles vec3 Angles in degrees.
---@return vec3
function math.normalize_angles(angles) end

---Limits the pitch to ±89 and the yaw to ±180, and sets the roll to `0`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathclamp_angles)
---@param angles vec3 Angles in degrees.
---@return vec3
function math.clamp_angles(angles) end

---Angles that look from one point to another.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathcalc_angle)
---@param from vec3 Point to look from.
---@param to vec3 Point to look at.
---@return vec3 # Angles in degrees.
function math.calc_angle(from, to) end

---How far two directions are apart.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathget_fov)
---@param view vec3 First angles.
---@param aim vec3 Second angles.
---@return number # Degrees, at most 180.
function math.get_fov(view, aim) end

---Turns angles towards others by a limited amount. Call it once per command for smooth movement.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathapproach_angles)
---@param from vec3 Current angles.
---@param to vec3 Wanted angles.
---@param speed number Largest change per axis, in degrees.
---@return vec3
function math.approach_angles(from, to, speed) end

---Direction that angles point to.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathangle_vectors)
---@param angles vec3 Angles in degrees.
---@return vec3 # Vector of length 1. Multiply it with a distance.
function math.angle_vectors(angles) end

---Direction that angles point to, the same as `math.angle_vectors`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathfrom_angle)
---@param angles vec3 Angles in degrees.
---@return vec3 # Vector of length 1.
function math.from_angle(angles) end

---All three directions of a view.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathangle_vectors_full)
---@param angles vec3 Angles in degrees.
---@return vec3 # Forward.
---@return vec3 # Right.
---@return vec3 # Up.
function math.angle_vectors_full(angles) end

---Angles of a direction. The opposite of `math.angle_vectors`.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathvector_angles)
---@param forward vec3 Direction.
---@return vec3 # Angles in degrees. The yaw goes from 0 to 360.
function math.vector_angles(forward) end

---Sine and cosine in one call.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathsincos)
---@param angle number Angle in radians.
---@return number # Sine.
---@return number # Cosine.
function math.sincos(angle) end

---Shortest distance between two line segments.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathsegment_to_segment)
---@param a_start vec3 Start of the first segment.
---@param a_end vec3 End of the first segment.
---@param b_start vec3 Start of the second segment.
---@param b_end vec3 End of the second segment.
---@return number
function math.segment_to_segment(a_start, a_end, b_start, b_end) end

---Whether a line crosses a box.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/math#mathintersect_line_with_bb)
---@param from vec3 A point on the line.
---@param to vec3 Another point on the line.
---@param mins vec3 Lowest corner of the box.
---@param maxs vec3 Highest corner of the box.
---@return boolean
function math.intersect_line_with_bb(from, to, mins, maxs) end

---Plays a WAV file from `scripts/resources`.
---
---Needs the `sound` permission.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/sound#soundplay)
---@param path string Path inside `scripts/resources`.
---@param volume? number Loudness, from 0 to 1. Default: `1`.
---@return boolean # Whether the file could be played.
function sound.play(path, volume) end

---Random whole number.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsrandom_int)
---@param min integer Lowest result.
---@param max integer Highest result, which can come up as well.
---@return integer
function utils.random_int(min, max) end

---Random decimal number.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsrandom_float)
---@param min number Lowest result.
---@param max number Highest result.
---@return number
function utils.random_float(min, max) end

---Moves a number towards a target by a limited amount.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsapproach)
---@param current number Current value.
---@param target number Value to reach.
---@param delta number Largest change.
---@return number
function utils.approach(current, target, delta) end

---Keeps a number inside a range.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsclamp)
---@param value number The number.
---@param min number Lowest result.
---@param max number Highest result.
---@return number
function utils.clamp(value, min, max) end

---Blends between two numbers.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilslerp)
---@param from number Result at `t = 0`.
---@param to number Result at `t = 1`.
---@param t number Position between the two.
---@return number
function utils.lerp(from, to, t) end

---Moves a number from one range to another.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsremap)
---@param value number The number.
---@param in_min number Start of the range it is in.
---@param in_max number End of the range it is in.
---@param out_min number Start of the new range.
---@param out_max number End of the new range.
---@return number
function utils.remap(value, in_min, in_max, out_min, out_max) end

---Combines flags into one number.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsflags)
---@param ... integer Flags to combine.
---@return integer
function utils.flags(...) end

---Local date and time, split into parts.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsget_time)
---@return local_time # The parts.
function utils.get_time() end

---Writes text to the game console.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsprint_console)
---@param format string Text, with placeholders as in `string.format`.
---@param ... any Values for the placeholders.
---@return boolean # Whether the text was written.
function utils.print_console(format, ...) end

---Writes coloured text to the game console.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsprint_console_colored)
---@param color color Text colour.
---@param format string Text, with placeholders as in `string.format`.
---@param ... any Values for the placeholders.
---@return boolean # Whether the text was written.
function utils.print_console_colored(color, format, ...) end

---Writes a line made of parts in different colours.
---
---[Open the docs](https://lua.axeprimecs.com/global-functions/utils/utils#utilsprint_console_segments)
---@param ... color|string Pairs of a colour and a text.
---@return boolean # Whether the line was written.
function utils.print_console_segments(...) end

---Creates a colour from hue, saturation and brightness.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorfrom_hsv)
---@param hue number From 0 to 360.
---@param saturation number From 0 to 1.
---@param value number Brightness, from 0 to 1.
---@param alpha? number From 0 to 255. Default: `255`.
---@return color
function color.from_hsv(hue, saturation, value, alpha) end

---Creates a colour from a number.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorfrom_hex)
---@param value integer `0xRRGGBB` or `0xAARRGGBB`.
---@return color
function color.from_hex(value) end

---Creates a colour between red and green, for health and similar values.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorpercent)
---@param fraction number `0` is red, `1` is green.
---@param alpha? number From 0 to 255. Default: `255`.
---@return color
function color.percent(fraction, alpha) end

---Creates a grey.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorgray)
---@param brightness number `0` is black, `1` is white.
---@param alpha? number From 0 to 255. Default: `255`.
---@return color
function color.gray(brightness, alpha) end

---Opaque white.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorwhite)
---@return color
function color.white() end

---Opaque black.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorblack)
---@return color
function color.black() end

---White with an alpha of `0`, for fading out.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorwhite_transparent)
---@return color
function color.white_transparent() end

---Black with an alpha of `0`, for fading out.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorblack_transparent)
---@return color
function color.black_transparent() end

---Blends two colours. `color.interpolate` does the same.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorlerp)
---@param from color Result at `t = 0`.
---@param to color Result at `t = 1`.
---@param t number Position between the two.
---@return color
function color.lerp(from, to, t) end

---Blends two colours, the same as `color.lerp`.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorinterpolate)
---@param from color Result at `t = 0`.
---@param to color Result at `t = 1`.
---@param t number Position between the two.
---@return color
function color.interpolate(from, to, t) end

---Same colour with another alpha.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorwith_alpha)
---@param alpha number From 0 to 255.
---@return color
function color_type:with_alpha(alpha) end

---Multiplies the alpha.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colormod_a)
---@param factor number For example `0.5` for half as visible.
---@return color
function color_type:mod_a(factor) end

---Darkens the colour.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colordarken)
---@param amount number From 0 to 1.
---@return color
function color_type:darken(amount) end

---Lightens the colour.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorlighten)
---@param amount number From 0 to 1.
---@return color
function color_type:lighten(amount) end

---Same colour with another red.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorset_r)
---@param value number From 0 to 255.
---@return color
function color_type:set_r(value) end

---Same colour with another green.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorset_g)
---@param value number From 0 to 255.
---@return color
function color_type:set_g(value) end

---Same colour with another blue.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorset_b)
---@param value number From 0 to 255.
---@return color
function color_type:set_b(value) end

---Same colour with another alpha.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorset_a)
---@param value number From 0 to 255.
---@return color
function color_type:set_a(value) end

---Red as a whole number.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorget_r)
---@return integer
function color_type:get_r() end

---Green as a whole number.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorget_g)
---@return integer
function color_type:get_g() end

---Blue as a whole number.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorget_b)
---@return integer
function color_type:get_b() end

---Alpha as a whole number.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorget_a)
---@return integer
function color_type:get_a() end

---Hue.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorget_hue)
---@return integer # From 0 to 360.
function color_type:get_hue() end

---Saturation.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorget_saturation)
---@return number # From 0 to 1.
function color_type:get_saturation() end

---Brightness.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorget_brightness)
---@return number # From 0 to 1.
function color_type:get_brightness() end

---Packs the colour into a number, red first.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorto_rgba)
---@return integer # `0xRRGGBBAA`.
function color_type:to_rgba() end

---Packs the colour into a number, alpha first.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorto_argb)
---@return integer # `0xAARRGGBB`.
function color_type:to_argb() end

---Packs the colour into a number, blue first.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorto_bgra)
---@return integer # `0xBBGGRRAA`.
function color_type:to_bgra() end

---Packs the colour into a number, alpha first and red last.
---
---[Open the docs](https://lua.axeprimecs.com/types/color#colorto_abgr)
---@return integer # `0xAABBGGRR`.
function color_type:to_abgr() end

---Reads a field, and raises an error when it does not exist. Use it to notice typing mistakes.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityget)
---@param field string Name of the field, for example `m_iHealth`.
---@return any
function entity_type:get(field) end

---Writes a field.
---
---Needs the `insecure` permission.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityset)
---@param field string Name of the field.
---@param value any New value.
function entity_type:set(field, value) end

---Whether the entity still exists.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityvalid)
---@return boolean
function entity_type:valid() end

---Index of the entity.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityindex)
---@return integer
function entity_type:index() end

---Handle of the entity. It stays the same for as long as the entity exists; `entity.from_handle` takes you back.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityhandle)
---@return number
function entity_type:handle() end

---Class in the game's code, for example `C_CSPlayerPawn`.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityclass_name)
---@return string
function entity_type:class_name() end

---Name in the map and in the game's files, for example `weapon_ak47`.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entitydesigner_name)
---@return string
function entity_type:designer_name() end

---Position. For players, this is the point between their feet.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityorigin)
---@return vec3
function entity_type:origin() end

---Speed and direction, in units per second.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityvelocity)
---@return vec3
function entity_type:velocity() end

---Health.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityhealth)
---@return integer
function entity_type:health() end

---Highest possible health.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entitymax_health)
---@return integer
function entity_type:max_health() end

---Whether the entity is alive.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityalive)
---@return boolean
function entity_type:alive() end

---Whether the server has stopped sending updates for the entity. Its data is old then.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entitydormant)
---@return boolean
function entity_type:dormant() end

---Team of the entity.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityteam)
---@return integer # One of `defs.team`.
function entity_type:team() end

---State flags, such as standing on the ground.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityflags)
---@return integer # Sum of `defs.flags`.
function entity_type:flags() end

---Entity this one belongs to, for example the player who threw a grenade.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityowner)
---@return entity|nil
function entity_type:owner() end

---Whether the entity is a player pawn.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityis_player)
---@return boolean
function entity_type:is_player() end

---Whether the entity is a player controller.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityis_controller)
---@return boolean
function entity_type:is_controller() end

---Whether the entity is a weapon.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityis_weapon)
---@return boolean
function entity_type:is_weapon() end

---Whether the entity is an enemy.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityis_enemy)
---@param other? entity Whose enemy. Yours when left out.
---@return boolean
function entity_type:is_enemy(other) end

---Controller of the player, which knows the name and Steam ID.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entitycontroller)
---@return entity|nil
function entity_type:controller() end

---Position of the eyes, where bullets start.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityeye_pos)
---@return vec3
function entity_type:eye_pos() end

---Direction the player looks in.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityeye_angles)
---@return vec3 # Pitch, yaw and roll as `x`, `y` and `z`.
function entity_type:eye_angles() end

---Weapon in the player's hands.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityweapon)
---@return entity|nil
function entity_type:weapon() end

---All weapons the player carries.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityweapons)
---@return entity[]
function entity_type:weapons() end

---Armour.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityarmor)
---@return integer
function entity_type:armor() end

---Whether the player wears a helmet.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityhas_helmet)
---@return boolean
function entity_type:has_helmet() end

---Whether the player carries a defuse kit.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityhas_defuser)
---@return boolean
function entity_type:has_defuser() end

---Whether the player looks through a scope.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityscoped)
---@return boolean
function entity_type:scoped() end

---How far the player is ducked.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityduck_amount)
---@return number # From `0` (standing) to `1` (ducked).
function entity_type:duck_amount() end

---Box around the player on the screen, the same one the ESP uses.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entitybbox)
---@return screen_box|nil # The box, or `nil` when the player is not on the screen.
function entity_type:bbox() end

---Centre of a hitbox.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityhitbox_pos)
---@param hitbox integer One of `defs.hitbox`.
---@return vec3|nil
function entity_type:hitbox_pos(hitbox) end

---Position of a bone.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entitybone_pos)
---@param bone integer One of `defs.bone`.
---@return vec3|nil
function entity_type:bone_pos(bone) end

---Name of the player, for controllers and pawns. For weapons, the name of the weapon. For anything else, the class name of the entity.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityname)
---@return string
function entity_type:name() end

---Steam ID of the player.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entitysteam_id)
---@return u64
function entity_type:steam_id() end

---Pawn of the player.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entitypawn)
---@return entity|nil
function entity_type:pawn() end

---Whether this is you.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityis_local)
---@return boolean
function entity_type:is_local() end

---Ping shown on the scoreboard, in milliseconds.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityping)
---@return integer
function entity_type:ping() end

---Bullets in the magazine.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityclip)
---@return integer
function entity_type:clip() end

---Bullets in reserve.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityreserve)
---@return integer
function entity_type:reserve() end

---Number of the weapon type.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityitem_index)
---@return integer # One of `defs.item_index`.
function entity_type:item_index() end

---Whether the weapon is a knife.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityis_knife)
---@return boolean
function entity_type:is_knife() end

---Whether the weapon is a grenade.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityis_grenade)
---@return boolean
function entity_type:is_grenade() end

---Current inaccuracy from movement, jumping and firing.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityinaccuracy)
---@return number
function entity_type:inaccuracy() end

---Spread the weapon always has.
---
---[Open the docs](https://lua.axeprimecs.com/types/entity#entityspread)
---@return number
function entity_type:spread() end

---Reads a whole number.
---
---[Open the docs](https://lua.axeprimecs.com/types/game-event#game_eventint)
---@param key string Name of the field.
---@return integer
function game_event_type:int(key) end

---Reads a decimal number.
---
---[Open the docs](https://lua.axeprimecs.com/types/game-event#game_eventfloat)
---@param key string Name of the field.
---@return number
function game_event_type:float(key) end

---Reads a boolean.
---
---[Open the docs](https://lua.axeprimecs.com/types/game-event#game_eventbool)
---@param key string Name of the field.
---@return boolean
function game_event_type:bool(key) end

---Reads text.
---
---[Open the docs](https://lua.axeprimecs.com/types/game-event#game_eventstring)
---@param key string Name of the field.
---@return string
function game_event_type:string(key) end

---Reads a player and returns its controller.
---
---[Open the docs](https://lua.axeprimecs.com/types/game-event#game_eventplayer)
---@param key string Name of the field, usually `userid`, `attacker` or `assister`.
---@return entity|nil # The controller, or `nil` when there is no such player.
function game_event_type:player(key) end

---Reads a player and returns its pawn.
---
---[Open the docs](https://lua.axeprimecs.com/types/game-event#game_eventpawn)
---@param key string Name of the field.
---@return entity|nil # The pawn, or `nil` when there is no such player.
function game_event_type:pawn(key) end

---Whether the font can be used. Text drawn before that does not appear.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#fontready)
---@return boolean
function font_type:ready() end

---Height of the font.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#fontsize)
---@return number # Pixels.
function font_type:size() end

---Whether the image has been loaded.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#textureready)
---@return boolean
function texture_type:ready() end

---Size of the image.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#texturesize)
---@return vec2 # Width and height in pixels.
function texture_type:size() end

---Whether the first frame can be drawn.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#gifready)
---@return boolean
function gif_type:ready() end

---Whether all frames have been loaded.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#gifloaded)
---@return boolean
function gif_type:loaded() end

---Size of the animation.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#gifsize)
---@return vec2 # Width and height in pixels.
function gif_type:size() end

---Number of frames.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#gifframe_count)
---@return integer
function gif_type:frame_count() end

---Length of the animation.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#gifduration)
---@return integer # Milliseconds.
function gif_type:duration() end

---Starts the animation from the beginning.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#gifreset)
function gif_type:reset() end

---Draws the current frame, the same as `render.gif_draw`.
---
---Only works inside `events.render`.
---
---[Open the docs](https://lua.axeprimecs.com/types/render-handles#gifdraw)
---@param pos vec2 Top-left corner.
---@param size vec2 Width and height to draw at.
---@param tint? color Colour the image is multiplied with.
function gif_type:draw(pos, size, tint) end

---Creates a 64-bit number.
---
---[Open the docs](https://lua.axeprimecs.com/types/u64#u64)
---@param value integer|string|u64 A number, or digits as text: decimal, or hexadecimal with `0x`.
---@return u64
function u64(value) end

---Converts to a Lua number. Values above 2^53 lose their last digits.
---
---[Open the docs](https://lua.axeprimecs.com/types/u64#u64number)
---@return number
function u64_type:number() end

---Hexadecimal text with 16 digits.
---
---[Open the docs](https://lua.axeprimecs.com/types/u64#u64hex)
---@return string # For example `"0x0110000100000001"`.
function u64_type:hex() end

---The lower 32 bits.
---
---[Open the docs](https://lua.axeprimecs.com/types/u64#u64low)
---@return integer
function u64_type:low() end

---The upper 32 bits.
---
---[Open the docs](https://lua.axeprimecs.com/types/u64#u64high)
---@return integer
function u64_type:high() end

---Current value, the same as `.value`.
---
---[Open the docs](https://lua.axeprimecs.com/types/ui-element#ui_elementget)
---@return any
function ui_element_type:get() end

---Changes the value, the same as assigning to `.value`.
---
---[Open the docs](https://lua.axeprimecs.com/types/ui-element#ui_elementset)
---@param value any New value.
function ui_element_type:set(value) end

---Whether a choice of a `multi` element is selected.
---
---[Open the docs](https://lua.axeprimecs.com/types/ui-element#ui_elementhas)
---@param item string Name of the choice.
---@return boolean
function ui_element_type:has(item) end

---Runs a function whenever the value changes, whether the user or a script changed it. For buttons, it runs on a click.
---
---[Open the docs](https://lua.axeprimecs.com/types/ui-element#ui_elementon_change)
---@param fn fun(element: ui_element) Receives the element.
---@return ui_element # The element itself, so calls can be chained.
function ui_element_type:on_change(fn) end

---Current value as a boolean, for switches.
---
---[Open the docs](https://lua.axeprimecs.com/types/ui-element#ui_settingget_bool)
---@return boolean
function ui_setting_type:get_bool() end

---Runs a function whenever the setting changes.
---
---[Open the docs](https://lua.axeprimecs.com/types/ui-element#ui_settingon_change)
---@param fn fun(setting: ui_setting) Receives the setting.
function ui_setting_type:on_change(fn) end

---Whether a button is pressed.
---
---[Open the docs](https://lua.axeprimecs.com/types/user-cmd#user_cmdbutton)
---@param name string One of the button names.
---@return boolean
function user_cmd_type:button(name) end

---Presses or releases a button.
---
---[Open the docs](https://lua.axeprimecs.com/types/user-cmd#user_cmdset_button)
---@param name string One of the button names.
---@param pressed boolean Whether the button should be pressed.
function user_cmd_type:set_button(name, pressed) end

---Creates a vector. Without arguments, both parts are `0`.
---
---[Open the docs](https://lua.axeprimecs.com/types/vec2#vec2)
---@param x number Horizontal part.
---@param y number Vertical part.
---@return vec2
---@overload fun(): vec2
function vec2(x, y) end

---Length of the vector.
---
---[Open the docs](https://lua.axeprimecs.com/types/vec2#vec2length)
---@return number
function vec2_type:length() end

---Creates a vector. Without arguments, all parts are `0`.
---
---[Open the docs](https://lua.axeprimecs.com/types/vec3#vec3)
---@param x number X, or the pitch of angles.
---@param y number Y, or the yaw of angles.
---@param z number Height, or the roll of angles.
---@return vec3
---@overload fun(): vec3
function vec3(x, y, z) end

---Length of the vector.
---
---[Open the docs](https://lua.axeprimecs.com/types/vec3#vec3length)
---@return number
function vec3_type:length() end

---Length without the height. Use it for running speed.
---
---[Open the docs](https://lua.axeprimecs.com/types/vec3#vec3length_2d)
---@return number
function vec3_type:length_2d() end

---Distance to another point.
---
---[Open the docs](https://lua.axeprimecs.com/types/vec3#vec3dist_to)
---@param other vec3 The other point.
---@return number
function vec3_type:dist_to(other) end

---Dot product with another vector.
---
---[Open the docs](https://lua.axeprimecs.com/types/vec3#vec3dot)
---@param other vec3 The other vector.
---@return number
function vec3_type:dot(other) end

buttons = defs.buttons
