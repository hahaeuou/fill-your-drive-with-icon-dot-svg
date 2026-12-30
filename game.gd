extends VBoxContainer
var unities = 0.0
var unities_per_click = 1.0
var a
var b
var answer
var prize
var unities_chance = 0.0
signal button_unlock

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_mult()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label.text = "It is required for the player to have greater than or equal to one hundred thousand unities to stop the generation of godots\nThere are {0} unities in the player's possession".format([snapped(unities, 0.01)])
	$Button.text = "Get {0} unities".format([snapped(unities_per_click, 0.01)])
	$Label3.text = "There are {0} unities at the mercy of chance".format([snapped(unities_chance, 0.01)])
	if unities >= 100_000:
		emit_signal("button_unlock")


func _on_button_pressed() -> void:
	unities += unities_per_click


func new_mult():
	a = randi_range(1, 2**16)
	b = randi_range(1, 2**16)
	answer = a * b
	prize = snapped(log(answer), 0.01)
	$Label2.text = "Calculate some products for free unities\nEnter {0} * {1} for {2} unities".format([a, b, prize])


func _on_line_edit_text_submitted(new_text: String) -> void:
	$LineEdit.clear()
	if int(new_text) == answer:
		unities += prize
		$LineEdit.placeholder_text = "correct!"
	else:
		$LineEdit.placeholder_text = "that's not right"
	new_mult()


func _on_chance() -> void:
	unities_chance += unities
	unities = 0.0


func _on_timer_timeout() -> void:
	unities_chance *= sqrt(2.0) if randf() > 0.2 else 0.1


func _on_button_2_pressed() -> void:
	unities += unities_chance
	unities_chance = 0.0
