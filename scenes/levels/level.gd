extends Node2D

@onready var bullets: Node2D = $Bullets

var bullet_scene: PackedScene = preload("uid://b1oy5gaoemhos")

func _on_player_shoot(pos: Vector2, dir: Vector2) -> void:
	var bullet = bullet_scene.instantiate() as Area2D
	bullet.setup(pos, dir)
	bullets.add_child(bullet)
