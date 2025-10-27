extends Node

var player: Player
var player_spawned: bool = false

const PLAYER = preload("uid://be28c838ohfua")
const INVENTORY_DATA: InventoryData = preload("res://GUI/pause_menu/inventory/player_inventory.tres")

signal interact_pressed

func _ready():
	add_player_instance()
	await get_tree().create_timer(0.2).timeout
	player_spawned = true

func add_player_instance():
	player = PLAYER.instantiate()
	add_child(player)
	pass

func set_health(hp: int, max_hp: int):
	player.max_hp = max_hp
	player.hp = hp
	player.update_hp(0) # make sure to update UI
	
func set_player_position(_new_pos: Vector2):
	player.global_position = _new_pos
	pass

func set_as_parent(_p: Node2D):
	if player.get_parent():
		player.get_parent().remove_child(player)
		
	_p.add_child(player)
	
func unparent_player(_p: Node2D):
	_p.remove_child(player)
