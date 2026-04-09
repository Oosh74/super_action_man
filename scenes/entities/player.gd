extends CharacterBody2D

const SPEED := 50
var direction_x := 0.0
@export var gravity := 10
@export var jump_strength := 10
@onready var reload_timer: Timer = $ReloadTimer

func _physics_process(delta: float) -> void:
	get_input()
	velocity.x = direction_x * SPEED 
	apply_gravity(delta)
	move_and_slide()

func get_input():
	direction_x= Input.get_axis("left", "right" )
	if Input.is_action_just_pressed("jump"):
		velocity.y = -jump_strength
	if Input.is_action_just_pressed("shoot") and reload_timer.time_left == 0:
		print('bang bang') 
		reload_timer.start()

func apply_gravity(delta):
	velocity.y += gravity * delta
