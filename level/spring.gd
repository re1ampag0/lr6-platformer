extends Area2D
## Пружина подбрасывает игрока вверх.

const JUMP_SPEED = -1150.0


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.velocity.y = JUMP_SPEED
