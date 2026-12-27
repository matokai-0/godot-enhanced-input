extends Node

var main_gd

func _init(main):
	main_gd = main
	test()

func test():
	main_gd.key_gd.bind_true("ui_left", self.print_some_pressed)
	main_gd.key_gd.bind_false("ui_left", self.print_some_released)
	main_gd.motion_gd.bind(print_vector2)
	pass

func print_some_pressed():
	print("some pressed")
func print_some_released():
	print("some released")
func print_vector2(data_in: Vector2):
	print("motion: ", data_in)
