extends Node2D

var direction: Vector2

@onready var bullet_sprite: Sprite2D = $BulletSprite


func _ready():
	var tween = get_tree().create_tween()
	tween.tween_property(bullet_sprite, 'scale', Vector2(1.0, 1.0), .4).from(Vector2(0.0, 0.0))


func setup(pos: Vector2, dir: Vector2):
	position = pos + dir * 16
	direction = dir


func  _physics_process(delta: float) -> void:
	position += direction * 30 * delta
