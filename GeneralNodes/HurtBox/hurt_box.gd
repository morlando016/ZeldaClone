class_name HurtBox extends Area2D

@export var damage: int = 1

func _ready() -> void:
	area_entered.connect(Areaentered)
	
func Areaentered(area: Area2D):
	if area is HitBox:
		area.take_damage(self)
