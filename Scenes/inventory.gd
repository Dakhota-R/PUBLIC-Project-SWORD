extends Control

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		toggle_inventory()


func toggle_inventory():
	self.visible = !self.visible
