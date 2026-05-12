extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return x

@warning_ignore("unused_parameter")
func get_slope(x: float) -> float:
	return 1.0

func _to_string() -> String:
	return &"<EasingFunction#Tween-Linear>"
