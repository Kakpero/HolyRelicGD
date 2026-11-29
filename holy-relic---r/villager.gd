# villager.gd
extends CharacterBody2D

@export var speed := 180.0        # slower than the player (200) so you can escape
@export var stop_distance := 160.0  # how close it gets before stopping
@export var max_health := 3

var health := max_health
var target: Node2D

func _ready():
	add_to_group("enemy")
	target = get_tree().get_first_node_in_group("player")
	$Hurtbox.area_entered.connect(_on_hurtbox_area_entered)

func _physics_process(_delta):
	if target == null:
		target = get_tree().get_first_node_in_group("player")
		return

	var to_target := target.global_position - global_position

	if to_target.length() > stop_distance:
		velocity = to_target.normalized() * speed
	else:
		velocity = Vector2.ZERO   # in range — pike thrust will go here

	move_and_slide()

	# face left or right toward the lich (drawing faces left)
	$Sprite2D.flip_h = to_target.x > 0

func _on_hurtbox_area_entered(area: Area2D):
	if area.is_in_group("player_attack"):
		take_damage(1)

func take_damage(amount: int):
	health -= amount
	print("Villager hit! Health: ", health)
	if health <= 0:
		queue_free()   # villager dies and disappears
