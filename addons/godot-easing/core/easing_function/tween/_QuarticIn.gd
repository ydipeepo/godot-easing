extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return x * x * x * x

func get_slope(x: float) -> float:
	return 4.0 * x * x * x

#-------------------------------------------------------------------------------

func _to_string() -> String:
	return &"<EasingFunction#Tween-Quartic-In>"
