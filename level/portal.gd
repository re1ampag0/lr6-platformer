extends Area2D
## Портал появляется, когда горят все цветы.

@onready var message := $Message as Label


func _ready() -> void:
	hide()


func _process(_delta: float) -> void:
	for flower in get_tree().get_nodes_in_group("flowers"):
		if not flower.lit:
			return
	show()


func _on_body_entered(body: Node2D) -> void:
	if visible and body is Player:
		message.show()
