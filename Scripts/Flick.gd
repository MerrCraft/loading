extends Node

# Signal and bool
var canFlick: bool = true;
signal flick

# Input function
func _input(event) -> void:
	if event is InputEventMouseMotion and event.screen_velocity.abs() > Vector2(5000,5000) and canFlick:
		print("Flicked!")
		print(event.screen_velocity)
		canFlick = false
		flick.emit()
