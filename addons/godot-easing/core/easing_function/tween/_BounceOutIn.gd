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
	return 1.0 - _get_value_out(1.0 - x)

static func _get_slope_in(x: float) -> float:
	return _get_slope_out(1.0 - x)

static func _get_value_out(x: float) -> float:
	if x < 1.0 / 2.75:
		return 7.5625 * x * x
	if x < 2.0 / 2.75:
		x -= 1.5 / 2.75
		return 7.5625 * x * x + 0.75
	if x < 2.5 / 2.75:
		x -= 2.25 / 2.75
		return 7.5625 * x * x + 0.9375
	x -= 2.625 / 2.75
	return 7.5625 * x * x + 0.984375

static func _get_slope_out(x: float) -> float:
	if x < 1.0 / 2.75:
		return 121.0 * x / 8.0
	if x < 2.0 / 2.75:
		return (121.0 * x - 66.0) / 8.0
	if x < 2.5 / 2.75:
		return (121.0 * x - 99.0) / 8.0
	return (242.0 * x - 231.0) / 16.0

func _to_string() -> String:
	return &"<EasingFunction#Tween-Bounce-OutIn>"
