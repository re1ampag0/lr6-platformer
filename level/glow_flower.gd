extends Area2D
## Цветок загорается, когда к нему подходит игрок.

var lit := false

@onready var light := $Light as PointLight2D


func _on_body_entered(body: Node2D) -> void:
	if body is Player and not lit:
		lit = true
		create_tween().tween_property(light, "energy", 1.5, 0.4)
