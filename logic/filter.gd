extends Node
#region private
var enhanced_input: EnhancedInput
var actions: Array[StringName] = []
var ignore_built_in_actions = false

func _init(enhanced_input_in: EnhancedInput):
	enhanced_input = enhanced_input_in
	reload()

func _unhandled_input(event: InputEvent):
	filter_input(event)

#search InputMap event
func filter_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		enhanced_input.motion.call_functions(event.screen_velocity)
	else:
		for action in actions:
			if event.is_action(action):
				execute_key(event, action)

func execute_key(event: InputEvent, name_in: StringName) -> void:
	if event.is_pressed():
		enhanced_input.key.call_pressed(name_in)
	else:
		enhanced_input.key.call_released(name_in)
#endregion

#region public
func reload():
	actions.clear()
	for action_name in InputMap.get_actions():
		# filter from default engine input preset
		if ignore_built_in_actions:
			if action_name.begins_with("ui_"): continue
		actions.append(action_name)
	actions.sort()
#endregion
