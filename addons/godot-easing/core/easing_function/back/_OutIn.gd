extends "../_Back.gd"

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

var _overshoot: float

func _get_value_in(x: float) -> float:
	return (_overshoot + 1.0) * x * x * x - _overshoot * x * x

func _get_slope_in(x: float) -> float:
	return 3.0 * (_overshoot + 1.0) * x * x - 2.0 * _overshoot * x

func _get_value_out(x: float) -> float:
	return 1.0 - _get_value_in(1.0 - x)

func _get_slope_out(x: float) -> float:
	return _get_slope_in(1.0 - x)

func _init(overshoot: float) -> void:
	_overshoot = overshoot

func _to_string() -> String:
	return &"<EasingFunction#Back-OutIn>"
