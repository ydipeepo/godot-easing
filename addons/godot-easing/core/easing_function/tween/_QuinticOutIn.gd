extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	x *= 2.0
	return \
		0.5 * _get_value_out(x) \
		if x < 1.0 else \
		0.5 * _get_value_in(x - 1) + 0.5

func get_slope(x: float) -> float:
	x *= 2.0
	return \
		_get_slope_out(x) \
		if x < 1.0 else \
		_get_slope_in(x - 1)

#-------------------------------------------------------------------------------

static func _get_value_in(x: float) -> float:
	return x * x * x * x * x

static func _get_slope_in(x: float) -> float:
	return 5.0 * x * x * x * x

static func _get_value_out(x: float) -> float:
	x = 1.0 - x
	return 1.0 - x * x * x * x * x

static func _get_slope_out(x: float) -> float:
	x -= 1.0
	return 5.0 * x * x * x * x

func _to_string() -> String:
	return &"<EasingFunction#Tween-Quintic-OutIn>"
