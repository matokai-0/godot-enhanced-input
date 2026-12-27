class_name EnhancedInput
extends Node

var key_gd = preload("key.gd").new()
var motion_gd = preload("motion.gd").new()
var filter_gd = preload("filter.gd").new(self)

func _ready():
	add_child(filter_gd)

	#test
	preload("../test.gd").new(self)
