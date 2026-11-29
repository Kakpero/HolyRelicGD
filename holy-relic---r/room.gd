
# room.gd
extends Node2D

signal door_entered(direction: Vector2i)

@onready var door_blockers := $Walls  # or a separate node holding the gap blockers

func _ready():
	$Doors/DoorUp.body_entered.connect(_on_door.bind(Vector2i.UP))
	$Doors/DoorDown.body_entered.connect(_on_door.bind(Vector2i.DOWN))
	$Doors/DoorLeft.body_entered.connect(_on_door.bind(Vector2i.LEFT))
	$Doors/DoorRight.body_entered.connect(_on_door.bind(Vector2i.RIGHT))

func _on_door(body, dir: Vector2i):
	if body.is_in_group("player"):
		door_entered.emit(dir)
