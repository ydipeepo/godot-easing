extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	if x == 0.0 or x == 1.0:
		return x
	const C4 := TAU / 3.0
	return 2.0 ** (-10.0 * x) * sin((10.0 * x - 0.75) * C4) + 1.0

func get_slope(x: float) -> float:
	if x == 0.0:
		return 10.0 * _LN2
	if x == 1.0:
		return 0.0
	const C4 := TAU / 3.0
	var u := (10.0 * x - 0.75) * C4
	return pow(2.0, -10.0 * x) * (-10.0 * _LN2 * sin(u) + 10.0 * C4 * cos(u))

#-------------------------------------------------------------------------------

const _LN2 := log(2.0)

func _to_string() -> String:
	return &"<EasingFunction#Tween-Elastic-Out>"
