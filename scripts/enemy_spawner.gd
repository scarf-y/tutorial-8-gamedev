extends Node2D

@export var rat_scene: PackedScene
@export var spawn_rate: float = 2.0
@export var spawn_direction: Vector2 = Vector2(-1, 0)

@onready var timer = $Timer

func _ready():
	if not rat_scene:
		rat_scene = load("res://scenes/rat.tscn")
	
	timer.wait_time = spawn_rate
	if not timer.is_connected("timeout", _on_timer_timeout):
		timer.connect("timeout", _on_timer_timeout)
	timer.start()

func _on_timer_timeout():
	if rat_scene:
		var rat = rat_scene.instantiate()
		rat.global_position = global_position
		# Pass the spawn direction to the rat
		rat.direction = spawn_direction
		get_parent().add_child(rat)
