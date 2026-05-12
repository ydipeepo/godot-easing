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

const _HALF_PI := 0.5 * PI

static func _get_value_in(x: float) -> float:
	return 1.0 - cos(_HALF_PI * x)

static func _get_slope_in(x: float) -> float:
	return _HALF_PI * sin(_HALF_PI * x)

static func _get_value_out(x: float) -> float:
	return sin(_HALF_PI * x)

static func _get_slope_out(x: float) -> float:
	return _HALF_PI * cos(_HALF_PI * x)

func _to_string() -> String:
	return &"<EasingFunction#Tween-Sinusoidal-InOut>"
