extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return 0.0 if x == 0.0 else 2.0 ** (10.0 * x - 10.0)

func get_slope(x: float) -> float:
	return 0.0 if x == 0.0 else 5.0 * _LN2 * 2.0 ** (10.0 * x - 9.0)

#-------------------------------------------------------------------------------

const _LN2 := log(2.0)

func _to_string() -> String:
	return &"<EasingFunction#Tween-Exponential-In>"
