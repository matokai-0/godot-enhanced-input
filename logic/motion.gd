extends Node

var functions: Array[Callable] = []

func call_functions(data_in: Vector2):
	for f in functions:
		f.call(data_in)

#region public
func bind(function_in: Callable):
	functions.insert(functions.bsearch(function_in), function_in)

func unbind(function_in: Callable):
	functions.erase(function_in)
#endregion
