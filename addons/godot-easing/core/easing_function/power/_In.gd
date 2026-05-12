extends "../_Power.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return pow(x, _exponent)

func get_slope(x: float) -> float:
	return _exponent * pow(x, _exponent - 1.0)

#-------------------------------------------------------------------------------

var _exponent: float

func _init(exponent: float) -> void:
	_exponent = exponent

func _to_string() -> String:
	return &"<EasingFunction#Power-In>"
