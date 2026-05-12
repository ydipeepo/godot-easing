extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	return sin(_HALF_PI * x)

func get_slope(x: float) -> float:
	return _HALF_PI * cos(_HALF_PI * x)

#-------------------------------------------------------------------------------

const _HALF_PI := 0.5 * PI

func _to_string() -> String:
	return &"<EasingFunction#Tween-Sinusoidal-Out>"
