class_name EnhancedInputFilter
extends Node

## Filters input events and dispatches them to key and motion handlers.

var enhanced_input: EnhancedInput
var actions: Array[StringName] = []
var ignore_built_in_actions: bool = false:
	set(value):
		ignore_built_in_actions = value
		reload()

func _init(enhanced_input_in: EnhancedInput) -> void:
	enhanced_input = enhanced_input_in

func _ready() -> void:
	reload()

func _unhandled_input(event: InputEvent) -> void:
	filter_input(event)

## Filters and processes an input event against the InputMap actions.
func filter_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		enhanced_input.motion.call_functions(event.screen_velocity)
	else:
		for action in actions:
			if event.is_action(action):
				execute_key(event, action)

## Executes pressed or released callbacks for the given action.
func execute_key(event: InputEvent, action_name: StringName) -> void:
	if event.is_pressed():
		enhanced_input.key.call_pressed(action_name)
	else:
		enhanced_input.key.call_released(action_name)

## Reloads the list of actions from the InputMap.
func reload() -> void:
	actions.clear()
	for action_name in InputMap.get_actions():
		if ignore_built_in_actions and action_name.begins_with("ui_"):
			continue
		actions.append(action_name)
	actions.sort()
