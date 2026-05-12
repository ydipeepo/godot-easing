extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return (2.0 - x) * x

func get_slope(x: float) -> float:
	return 2.0 - 2.0 * x

func _to_string() -> String:
	return &"<EasingFunction#Tween-Quadratic-Out>"
