extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	x *= 2.0
	return \
		0.5 * _get_value_out(x) \
		if x < 1.0 else \
		0.5 * _get_value_in(x - 1.0) + 0.5

func get_slope(x: float) -> float:
	x *= 2.0
	return \
		_get_slope_out(x) \
		if x < 1.0 else \
		_get_slope_in(x - 1.0)

#-------------------------------------------------------------------------------

const _C1 := 1.70158
const _C3 := _C1 + 1.0

static func _get_value_in(x: float) -> float:
	return _C3 * x * x * x - _C1 * x * x

static func _get_slope_in(x: float) -> float:
	return x * (3.0 * _C3 * x - 2.0 * _C1)

static func _get_value_out(x: float) -> float:
	x -= 1.0
	return 1.0 + _C3 * x * x * x + _C1 * x * x

static func _get_slope_out(x: float) -> float:
	x -= 1.0
	return x * (3.0 * _C3 * x + 2.0 * _C1)

func _to_string() -> String:
	return &"<EasingFunction#Tween-Back-OutIn>"
