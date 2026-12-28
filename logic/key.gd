class_name EnhancedInputKey
extends RefCounted

## Manages action press and release bindings.

var _pressed_bindings: Dictionary[StringName, Array] = {} # Array[Callable]
var _released_bindings: Dictionary[StringName, Array] = {} # Array[Callable]

## Clears all press and release bindings.
func clear() -> void:
	_pressed_bindings.clear()
	_released_bindings.clear()

## Calls all functions bound to the pressed event of the given action.
func call_pressed(action_name: StringName) -> void:
	if _pressed_bindings.has(action_name):
		for function in _pressed_bindings[action_name]:
			if function.is_valid():
				function.call()

## Calls all functions bound to the released event of the given action.
func call_released(action_name: StringName) -> void:
	if _released_bindings.has(action_name):
		for function in _released_bindings[action_name]:
			if function.is_valid():
				function.call()

## Binds a function to be called when the action is pressed.
func bind_pressed(action_name: StringName, function: Callable) -> void:
	if not _pressed_bindings.has(action_name):
		_pressed_bindings[action_name] = []
	if not _pressed_bindings[action_name].has(function):
		_pressed_bindings[action_name].append(function)

## Binds a function to be called when the action is released.
func bind_released(action_name: StringName, function: Callable) -> void:
	if not _released_bindings.has(action_name):
		_released_bindings[action_name] = []
	if not _released_bindings[action_name].has(function):
		_released_bindings[action_name].append(function)

## Unbinds a function from the action's pressed event.
func unbind_pressed(action_name: StringName, function: Callable) -> void:
	if _pressed_bindings.has(action_name):
		_pressed_bindings[action_name].erase(function)
		if _pressed_bindings[action_name].is_empty():
			_pressed_bindings.erase(action_name)

## Unbinds a function from the action's released event.
func unbind_released(action_name: StringName, function: Callable) -> void:
	if _released_bindings.has(action_name):
		_released_bindings[action_name].erase(function)
		if _released_bindings[action_name].is_empty():
			_released_bindings.erase(action_name)
