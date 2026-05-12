extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	x *= 2.0
	return \
		0.5 * _get_value_in(x) \
		if x < 1.0 else \
		0.5 * _get_value_out(x - 1) + 0.5

func get_slope(x: float) -> float:
	x *= 2.0
	return \
		_get_slope_in(x) \
		if x < 1.0 else \
		_get_slope_out(x - 1)

#-------------------------------------------------------------------------------

static func _get_value_in(x: float) -> float:
	return 1.0 - sqrt(1.0 - x * x)

static func _get_slope_in(x: float) -> float:
	return x / sqrt(1.0 - x * x)

static func _get_value_out(x: float) -> float:
	return sqrt((2.0 - x) * x)

static func _get_slope_out(x: float) -> float:
	x -= 1.0
	return -x / sqrt(1.0 - x * x)

func _to_string() -> String:
	return &"<EasingFunction#Tween-Circular-InOut>"
