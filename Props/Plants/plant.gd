class_name Plant extends Node2D

func _ready():
	$HitBox.damaged.connect(take_damage)

func take_damage(_damage: HurtBox):
	queue_free()
