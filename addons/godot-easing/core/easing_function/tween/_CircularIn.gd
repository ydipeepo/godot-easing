extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return 1.0 - sqrt(1.0 - x * x)

func get_slope(x: float) -> float:
	return x / sqrt(1.0 - x * x)

#-------------------------------------------------------------------------------

func _to_string() -> String:
	return &"<EasingFunction#Tween-Circular-In>"
