# main.gd
extends Node2D

const ROOM_SCENE := preload("res://room.tscn")

@onready var player := $Player
var grid_pos := Vector2i.ZERO
var current_room: Node2D

func _ready():
	load_room(Vector2i.ZERO)

func load_room(from_dir: Vector2i):
	if current_room:
		current_room.queue_free()
	current_room = ROOM_SCENE.instantiate()
	add_child(current_room)
	move_child(current_room, 0)  # keep player drawn on top
	current_room.door_entered.connect(_on_door_entered)

	var spawn := {
		Vector2i.UP: "FromDown", Vector2i.DOWN: "FromUp",
		Vector2i.LEFT: "FromRight", Vector2i.RIGHT: "FromLeft",
	}
	if from_dir != Vector2i.ZERO:
		player.global_position = current_room.get_node("SpawnPoints/" + spawn[from_dir]).global_position

func _on_door_entered(dir: Vector2i):
	grid_pos += dir
	load_room.call_deferred(dir)
