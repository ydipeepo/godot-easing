extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	x = 1.0 - x
	return 1.0 - x * x * x

func get_slope(x: float) -> float:
	x -= 1.0
	return 3.0 * x * x

#-------------------------------------------------------------------------------

func _to_string() -> String:
	return &"<EasingFunction#Tween-Cubic-Out>"
