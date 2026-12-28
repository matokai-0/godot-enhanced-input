extends Node

var enhanced_input: EnhancedInput

func _ready() -> void:
	enhanced_input = EnhancedInput.new()
	add_child(enhanced_input)

	binding()
	await get_tree().create_timer(2.0).timeout
	unbinding()

func binding() -> void:
	enhanced_input.key.bind_pressed("ui_accept", print_some_pressed)
	enhanced_input.key.bind_released("ui_accept", print_some_released)
	enhanced_input.motion.bind(print_vector2)

func unbinding() -> void:
	enhanced_input.key.unbind_pressed("ui_accept", print_some_pressed)
	enhanced_input.key.unbind_released("ui_accept", print_some_released)
	enhanced_input.motion.unbind(print_vector2)

func print_some_pressed() -> void:
	print("some pressed")

func print_some_released() -> void:
	print("some released")

func print_vector2(data_in: Vector2) -> void:
	print("motion: ", data_in)
