@tool
class_name LinearEasing extends Easing

#-------------------------------------------------------------------------------
#	PROPERTIES
#-------------------------------------------------------------------------------

@export
var y_array: Array[float]:
	set = set_y_array,
	get = get_y_array

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func set_y_array(value: Array[float]) -> void:
	if _y_array != value:
		_y_array = value
		_easing_dirty = true
		emit_changed()

func get_y_array() -> Array[float]:
	return _y_array

func create() -> EasingFunction:
	if _easing_dirty:
		_easing_dirty = false
		_easing = EasingFunction.create_linear(
			_y_array,
			true,
			true)
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _y_array: Array[float]
