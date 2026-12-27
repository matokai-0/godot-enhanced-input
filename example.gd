extends Node

var enhanced_input: EnhancedInput

func _ready():
	enhanced_input = EnhancedInput.new()
	add_child(enhanced_input)

	binding()
	await get_tree().create_timer(2).timeout
	unbinding()


func binding():
	enhanced_input.key.bind_pressed("ui_accept", self.print_some_pressed)
	enhanced_input.key.bind_released("ui_accept", self.print_some_released)
	enhanced_input.motion.bind(print_vector2)

func unbinding():
	enhanced_input.key.unbind_pressed("ui_accept", self.print_some_pressed)
	enhanced_input.key.unbind_released("ui_accept", self.print_some_released)
	enhanced_input.motion.unbind(print_vector2)

func print_some_pressed():
	print("some pressed")
func print_some_released():
	print("some released")
func print_vector2(data_in: Vector2):
	print("motion: ", data_in)
