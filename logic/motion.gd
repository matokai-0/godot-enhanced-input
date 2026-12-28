class_name EnhancedInputMotion
extends RefCounted

## Manages motion / mouse movement callbacks.

var _functions: Array[Callable] = []

## Calls all bound motion functions with the given velocity/data.
func call_functions(data: Vector2) -> void:
	for function in _functions:
		if function.is_valid():
			function.call(data)

## Binds a function to motion events.
func bind(function: Callable) -> void:
	if not _functions.has(function):
		_functions.push_back(function)

## Unbinds a function from motion events.
func unbind(function: Callable) -> void:
	_functions.erase(function)

## Clears all motion bindings.
func clear() -> void:
	_functions.clear()
