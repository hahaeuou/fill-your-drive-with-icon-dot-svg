extends Control

var game = preload("res://node.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CheckBox.text += " ({0})".format([OS.get_executable_path().get_base_dir()])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_check_box_toggled(toggled_on: bool) -> void:
	$Button.disabled = false if toggled_on else true


func _on_button_pressed() -> void:
	$CheckBox.queue_free()
	$Button.queue_free()
	add_child(game.instantiate())
