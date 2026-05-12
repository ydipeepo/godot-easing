extends "../_Power.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return 1.0 - _get_value_in(1.0 - x)

func get_slope(x: float) -> float:
	return _get_slope_in(1.0 - x)

#-------------------------------------------------------------------------------

var _exponent: float

func _get_value_in(x: float) -> float:
	return pow(x, _exponent)

func _get_slope_in(x: float) -> float:
	return _exponent * pow(x, _exponent - 1.0)

func _init(exponent: float) -> void:
	_exponent = exponent

func _to_string() -> String:
	return &"<EasingFunction#Power-Out>"
