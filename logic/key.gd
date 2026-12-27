extends Node

#region private
var actions_pressed: Array[String] = []
var actions_released: Array[String] = []
var functions_pressed: Array[Array] = [[]] # Callable
var functions_released: Array[Array] = [[]] # Callable

# Returns (result, index)
# result:
#   0 = insert position
#   1 = item found
func bsearch_extended(array: Array, data_in: Variant) -> Vector2i:
	if array.is_empty():
		return Vector2i(0, 0)

	var index: int = array.bsearch(data_in)
	# index < array.size() проверяет возможность прочитать существующий элемент
	var found: bool = index < array.size() and array[index] == data_in

	return Vector2i(int(found), index)
#endregion


#region public
# other
func clear():
	actions_pressed.clear()
	actions_released.clear()
	functions_pressed.clear()
	functions_released.clear()

# calling
func call_pressed(name_in: String):
	var bsearch_result = bsearch_extended(actions_pressed, name_in)
	if bsearch_result.x:
		for function in functions_pressed[bsearch_result.y]:
			function.call()

func call_released(name_in: String):
	var bsearch_result = bsearch_extended(actions_released, name_in)
	if bsearch_result.x:
		for function in functions_released[bsearch_result.y]:
			function.call()

# binding
func bind_pressed(name_in: String, function_in: Callable):
	var bsearch_result = bsearch_extended(actions_pressed, name_in)
	if bsearch_result.x:
		functions_pressed[bsearch_result.y].append(function_in)
	else: #not found
		actions_pressed.insert(bsearch_result.y, name_in)
		functions_pressed.insert(bsearch_result.y, [function_in])

func bind_released(name_in: String, function_in: Callable):
	var bsearch_result = bsearch_extended(actions_released, name_in)
	if bsearch_result.x:
		functions_released[bsearch_result.y].append(function_in)
	else: #not found
		actions_released.insert(bsearch_result.y, name_in)
		functions_released.insert(bsearch_result.y, [function_in])


# unbinding
func unbind_pressed(name_in: String, function_in: Callable):
	var bsearch_result = bsearch_extended(actions_pressed, name_in)
	assert(bsearch_result.x, "unbind can only valid value")
	functions_pressed[bsearch_result.y].erase(function_in)

func unbind_released(name_in: String, function_in: Callable):
	var bsearch_result = bsearch_extended(actions_released, name_in)
	assert(bsearch_result.x, "unbind can only valid value")
	functions_released[bsearch_result.y].erase(function_in)
#endregion
