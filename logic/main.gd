class_name EnhancedInput
extends Node

## Main EnhancedInput controller node.

var key: EnhancedInputKey = EnhancedInputKey.new()
var motion: EnhancedInputMotion = EnhancedInputMotion.new()
var filter: EnhancedInputFilter = EnhancedInputFilter.new(self)

func _ready() -> void:
	add_child(filter)
