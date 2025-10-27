class_name Level extends Node2D



func _ready():
	self.y_sort_enabled = true
	PlayerManager.set_as_parent(self)
	LevelManager.level_load_started.connect(_free_level)
	pass

func _free_level():
	# make sure player is not destroyed before queueing free
	PlayerManager.unparent_player(self)
	queue_free()
