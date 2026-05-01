extends CharacterBody2D
const ACCELERATION = 400.0
const DECELERATION = 400.0
@export var speed: float = 400.0
@export var GRAVITY: int = 1000
@export var jump_speed: int = -600

const UP = Vector2(0, -1)
@onready var particle = $GPUParticles2D
@onready var animator = self.get_node("Animator")
@onready var sprite = self.get_node("Sprite2D")


func _ready():
	add_to_group("player")


func get_input():
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_speed
	if Input.is_action_pressed("right"):
		sprite.flip_h = false
		velocity.x = lerp(velocity.x, speed, ACCELERATION / speed)
	elif Input.is_action_pressed("left"):
		sprite.flip_h = true
		velocity.x = lerp(velocity.x, -speed, ACCELERATION / speed)
	else:
		velocity.x = lerp(velocity.x, 0.0, DECELERATION / speed)


func set_particles():
	if abs(velocity.x) == speed and is_on_floor():
		particle.set_emitting(true)
	else:
		particle.set_emitting(false)


func _physics_process(delta):
	velocity.y += delta * GRAVITY
	get_input()
	set_particles()
	set_velocity(velocity)
	set_up_direction(UP)
	move_and_slide()
	velocity = velocity


func _process(delta: float) -> void:
	if velocity.y != 0:
		animator.play("Jump")
	elif velocity.x != 0:
		animator.play("Walk")
		if velocity.x > 0:
			sprite.flip_h = false
		else:
			sprite.flip_h = true
	else:
		animator.play("Idle")
