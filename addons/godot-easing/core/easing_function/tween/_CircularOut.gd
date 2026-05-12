extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return sqrt((2.0 - x) * x)

func get_slope(x: float) -> float:
	x -= 1.0
	return -x / sqrt(1.0 - x * x)

#-------------------------------------------------------------------------------

func _to_string() -> String:
	return &"<EasingFunction#Tween-Circular-Out>"
