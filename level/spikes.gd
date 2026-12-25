extends Area2D
## Шипы возвращают игрока в начало уровня.

const START_POSITION = Vector2(90, 546)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.velocity = Vector2.ZERO
		body.set_deferred("position", START_POSITION)
