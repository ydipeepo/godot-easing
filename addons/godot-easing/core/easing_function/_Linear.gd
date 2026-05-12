extends EasingFunction

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

static func create(
	y_array: Array[float],
	fill_start: bool,
	fill_end: bool) -> EasingFunction:

	var y_array_to_set: Array[float]
	if fill_start:
		y_array_to_set.append(0.0)
	y_array_to_set.append_array(y_array)
	if fill_end:
		y_array_to_set.append(1.0)

	if y_array_to_set.size() < 2:
		_AUTOLOAD_CLASS.print_error(&"BAD_Y_ARRAY")
		return null

	return new(y_array_to_set)

func get_value(x: float) -> float:
	if 1.0 <= x:
		return 1.0
	var count := _y_array.size() - 1
	var i1 := floori(x * count)
	var i2 := i1 + 1
	return lerpf(_y_array[i1], _y_array[i2], fmod(x * count, 1.0))

func get_slope(x: float) -> float:
	var count := _y_array.size() - 1
	var i1 := \
		count - 1 \
		if 1.0 <= x else \
		floori(x * count)
	var i2 := i1 + 1
	return (_y_array[i2] - _y_array[i1]) * count

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _y_array: Array[float]

func _init(y_array: Array[float]) -> void:
	_y_array = y_array

func _to_string() -> String:
	return &"<EasingFunction#Linear>"
