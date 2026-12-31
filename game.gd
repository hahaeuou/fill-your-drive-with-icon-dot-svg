extends VBoxContainer
var unities = 0.0
var unities_per_click = 1.0
var a
var b
var answer
var prize
var unities_chance = 0.0
var chance = 0.5
var primes = preload("res://primes.tres").data
var factorization = []
var number: int
var facs_in_a_row = 0

var new_stuff = preload("res://2.tscn")
signal button_unlock

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_mult()
	new_facs()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label.text = "It is required for the player to have greater than or equal to one hundred thousand unities to stop the generation of godots\nThere are {0} unities in the player's possession".format([snapped(unities, 0.01)])
	$Button.text = "Get {0} unities".format([snapped(unities_per_click, 0.01)])
	$Label3.text = "There are {0} unities at the mercy of chance".format([snapped(unities_chance, 0.01)])
	if facs_in_a_row < 5:
		$Label4.text = "Factor some integers for new stuff ({0}/5 in a row)\nFind the factors of {1} from least to greatest".format([facs_in_a_row, str(number)])
	if unities >= 100_000:
		emit_signal("button_unlock")


func _on_button_pressed() -> void:
	unities += unities_per_click


func new_mult():
	a = randi_range(1, 2**24)
	b = randi_range(1, 2**24)
	answer = a * b
	prize = snapped(log(answer) / log(2.0), 0.01)
	$Label2.text = "Calculate some products for free unities\nEnter {0} * {1} for {2} unities".format([a, b, prize])


func new_facs():
	factorization.clear()
	$SpinBox.value = 0
	$SpinBox2.value = 0
	$SpinBox3.value = 0
	$SpinBox4.value = 0
	for i in range(4):
		factorization.append(primes.pick_random())
	factorization.sort()
	number = 1
	for i in factorization:
		number *= i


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
	unities_chance *= sqrt(2.0) if randf() < chance else 0.1


func _on_button_2_pressed() -> void:
	unities += unities_chance
	unities_chance = 0.0


func _on_button_2_2_pressed() -> void:
	if [int($SpinBox.value), int($SpinBox2.value), int($SpinBox3.value), int($SpinBox4.value)] == factorization:
		print("you did it")
		facs_in_a_row += 1
	else:
		print("no")
		facs_in_a_row = 0
	if facs_in_a_row >= 5:
		$Label4.queue_free()
		$SpinBox.queue_free()
		$SpinBox2.queue_free()
		$SpinBox3.queue_free()
		$SpinBox4.queue_free()
		$Button2.queue_free()
		add_child(new_stuff.instantiate())
	new_facs()


func _on_convenient_button_pressed() -> void:
	facs_in_a_row = 5
	$Label4.queue_free()
	$SpinBox.queue_free()
	$SpinBox2.queue_free()
	$SpinBox3.queue_free()
	$SpinBox4.queue_free()
	$Button2.queue_free()
	add_child(new_stuff.instantiate())
