extends CharacterBody3D

@onready var anim_player: AnimationPlayer = $MarioCapoeira2/AnimationPlayer
@onready var anim_tree: AnimationTree = $MarioCapoeira2/AnimationTree

enum {GINGA, MEIALUA}
var cur_anim = GINGA

var play_animation = false
var meia_lua_val = 0.0

@export var blend_speed = 5

func update_tree():
	anim_tree["parameters/Meia Lua/blend_amount"] = meia_lua_val
	
func handle_animations(delta):
	match cur_anim:
		GINGA:
			meia_lua_val = lerpf(meia_lua_val, 0.0, blend_speed*delta)
		MEIALUA:
			meia_lua_val = lerpf(meia_lua_val, 1.0, blend_speed*delta)
	
func _physics_process(delta):
	if (Input.is_action_just_pressed("play_meia_lua")):
		cur_anim = MEIALUA
	
	handle_animations(delta)
	update_tree()

func _on_animation_tree_animation_finished(anim_name: StringName) -> void:
	if (anim_name == "meialuacompasso"):
		cur_anim = GINGA
		
