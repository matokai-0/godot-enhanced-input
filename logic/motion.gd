extends Node

var functions: Array[Callable] = []

func call_functions(data_in: Vector2):
	for function in functions:
		function.call(data_in)

#region public
func bind(function_in: Callable):
	functions.push_back(function_in)

func unbind(function_in: Callable):
	functions.erase(function_in)

func clear():
	functions.clear()
#endregion
