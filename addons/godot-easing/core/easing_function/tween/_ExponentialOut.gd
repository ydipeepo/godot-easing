extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return 1.0 if x == 1.0 else 1.0 - 2.0 ** (-10.0 * x)

func get_slope(x: float) -> float:
	return 0.0 if x == 1.0 else 5.0 * _LN2 * 2.0 ** (1.0 - 10.0 * x)

#-------------------------------------------------------------------------------

const _LN2 := log(2.0)

func _to_string() -> String:
	return &"<EasingFunction#Tween-Exponential-Out>"
