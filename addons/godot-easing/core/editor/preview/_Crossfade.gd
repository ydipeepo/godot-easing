extends "../_EasingPreview.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func is_playable() -> bool:
	return _easing_function != null

func reset() -> void:
	var easing := get_resource() as CrossfadeEasing
	_easing_function = easing.create()

func get_value(x: float) -> float:
	return _easing_function.get_value(x)

func get_slope(x: float) -> float:
	return _easing_function.get_slope(x)

#-------------------------------------------------------------------------------

var _easing_function: EasingFunction
