# player.gd
extends CharacterBody2D

@export var speed := 400.0
@export var max_health := 6
var health := max_health

func _ready():
	add_to_group("player")
	$Hurtbox.area_entered.connect(_on_hurtbox_area_entered)

func _physics_process(_delta):
	var dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = dir * speed
	move_and_slide()

func _on_hurtbox_area_entered(area: Area2D):
	if area.is_in_group("enemy_attack"):
		take_damage(1)

func take_damage(amount: int):
	health -= amount
	print("Lich hit! Health: ", health)
	if health <= 0:
		print("Lich died")
