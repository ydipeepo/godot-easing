extends "../_Back.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return (_overshoot + 1.0) * x * x * x - _overshoot * x * x

func get_slope(x: float) -> float:
	return 3.0 * (_overshoot + 1.0) * x * x - 2.0 * _overshoot * x

#-------------------------------------------------------------------------------

var _overshoot: float

func _init(overshoot: float) -> void:
	_overshoot = overshoot

func _to_string() -> String:
	return &"<EasingFunction#Back-In>"
