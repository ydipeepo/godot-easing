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

const _LN2 := log(2.0)

static func _get_value_in(x: float) -> float:
	return 0.0 if x == 0.0 else 2.0 ** (10.0 * x - 10.0)

static func _get_slope_in(x: float) -> float:
	return 0.0 if x == 0.0 else 5.0 * _LN2 * 2.0 ** (10.0 * x - 9.0)

static func _get_value_out(x: float) -> float:
	return 1.0 if x == 1.0 else 1.0 - 2.0 ** (-10.0 * x)

static func _get_slope_out(x: float) -> float:
	return 0.0 if x == 1.0 else 5.0 * _LN2 * 2.0 ** (1.0 - 10.0 * x)

func _to_string() -> String:
	return &"<EasingFunction#Tween-Exponential-OutIn>"
