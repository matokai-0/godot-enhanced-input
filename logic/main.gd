class_name EnhancedInput
extends Node

var key = preload("key.gd").new()
var motion = preload("motion.gd").new()
var filter = preload("filter.gd").new(self)

func _ready():
	add_child(filter)
