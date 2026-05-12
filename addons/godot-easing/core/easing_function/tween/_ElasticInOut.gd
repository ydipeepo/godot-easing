extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	if x == 0.0 or x == 1.0:
		return x
	const C5 = TAU / 4.5
	x *= 2.0
	return \
		-0.5 * (2.0 ** (10.0 * x - 10.0) * sin((10.0 * x - 11.125) * C5)) \
		if x < 1.0 else \
		0.5 * (2.0 ** (-10.0 * x + 10.0) * sin((10.0 * x - 11.125) * C5)) + 1.0

func get_slope(x: float) -> float:
	if x == 0.0 or x == 1.0:
		return 10.0 * _LN2
	x *= 2.0
	var t := TAU * (80.0 * x - 89.0) / 36.0
	var s := 45.0 * _LN2 * sin(t)
	var c := 10.0 * TAU * cos(t)
	return \
		(2.0 ** (10.0 * x - 9.0) * (s + c)) / -9.0 \
		if x < 1.0 else \
		2048.0 * (s - c) / -(9.0 * 2.0 ** (10.0 * x))

#-------------------------------------------------------------------------------

const _LN2 := log(2.0)

func _to_string() -> String:
	return &"<EasingFunction#Tween-Elastic-InOut>"
