extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	if x == 0.0:
		return 0.0
	const C4 := TAU / 3.0
	return 2.0 ** (10.0 * x - 10.0) * sin((10.75 - 10.0 * x) * C4)

func get_slope(x: float) -> float:
	if x == 0.0:
		return 0.0
	const C4 := TAU / 3.0
	var u := (10.75 - 10.0 * x) * C4
	return pow(2.0, 10.0 * x - 10.0) * (10.0 * _LN2 * sin(u) - 10.0 * C4 * cos(u))

#-------------------------------------------------------------------------------

const _LN2 := log(2.0)

func _to_string() -> String:
	return &"<EasingFunction#Tween-Elastic-In>"
