extends CharacterBody2D

var direction_x := 0.0

const SPEED := 50
const GUN_DIRECTIONS = {
	Vector2i(1,0): 0,
	Vector2i(1,1): 1,
	Vector2i(0, 1): 2,
	Vector2i(-1,1): 3,
	Vector2i(-1,0): 4, 
	Vector2i(-1,-1): 5, 
	Vector2i(0,-1): 6, 
	Vector2i(1,-1): 7,
}

@export var gravity := 10
@export var jump_strength := 10

@onready var reload_timer: Timer = $ReloadTimer
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var legs: Sprite2D = $Legs
@onready var torso: Sprite2D = $Torso
@onready var marker: Sprite2D = $Marker


signal shoot(pos: Vector2, dir: Vector2)


func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	get_input()
	velocity.x = direction_x * SPEED 
	move_and_slide()
	handle_animation()
	handle_torso()
	update_marker()

func get_input():
	direction_x= Input.get_axis("left", "right")
	if Input.is_action_just_pressed("jump"):
		velocity.y = -jump_strength
	if Input.is_action_just_pressed("shoot") and reload_timer.time_left == 0:
		shoot.emit(position, get_local_mouse_position().normalized())
		reload_timer.start()
		var tween = get_tree().create_tween()
		tween.tween_property(marker, "scale", Vector2(0.1, 0.1), 0.2)
		tween.tween_property(marker, "scale", Vector2(0.5, 0.5), 0.4)


func apply_gravity(delta):
	velocity.y += gravity * delta


func handle_animation():
	if is_on_floor() == false:
		animation_player.current_animation = 'jump'
	else:
		if direction_x != 0:
			animation_player.current_animation = 'run'
		else:
			animation_player.current_animation = 'idle'
	
	if direction_x < 0:
		legs.flip_h = true
	elif direction_x > 0:
		legs.flip_h = false


func handle_torso():
	var raw_dir = get_local_mouse_position().normalized()
	var adjusted_dir = Vector2i(round(raw_dir.x), round(raw_dir.y))
	torso.frame = GUN_DIRECTIONS[adjusted_dir]


func update_marker():
	marker.position = get_local_mouse_position().normalized() * 40
