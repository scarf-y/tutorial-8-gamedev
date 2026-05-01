extends RigidBody2D

@export var speed: float = 200.0
@export var direction: Vector2 = Vector2(-1, 0)

@onready var sprite = $Sprite2D

func _ready():
	if sprite:
		sprite.flip_h = direction.x > 0
	
	# Initial push
	linear_velocity = direction * speed
	
	# Connect collision signal
	contact_monitor = true
	max_contacts_reported = 1
	body_entered.connect(_on_body_entered)

func _physics_process(_delta):
	# Maintain horizontal speed while allowing gravity to handle the vertical part
	linear_velocity.x = direction.x * speed

func _on_body_entered(body):
	if body.name == "Player" or body.is_in_group("player"):
		get_tree().reload_current_scene()
