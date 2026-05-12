extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	x *= 2.0
	return \
		0.5 * _get_value_out(x) \
		if x < 1.0 else \
		0.5 * _get_value_in(x - 1.0) + 0.5

func get_slope(x: float) -> float:
	x *= 2.0
	return \
		_get_slope_out(x) \
		if x < 1.0 else \
		_get_slope_in(x - 1.0)

#-------------------------------------------------------------------------------

const _LN2 := log(2.0)

static func _get_value_in(x: float) -> float:
	if x == 0.0:
		return 0.0
	const C4 := TAU / 3.0
	return 2.0 ** (10.0 * x - 10.0) * sin((10.75 - 10.0 * x) * C4)

static func _get_slope_in(x: float) -> float:
	if x == 0.0:
		return 0.0
	if x == 1.0:
		return 10.0 * _LN2
	var t := TAU * (40.0 * x - 43.0) / 12.0
	return (5.0 * 2.0 ** (10.0 * x - 9.0) * (3.0 * _LN2 * sin(t) + TAU * cos(t))) / -3.0

static func _get_value_out(x: float) -> float:
	if x == 0.0 or x == 1.0:
		return x
	const C4 := TAU / 3.0
	return 2.0 ** (-10.0 * x) * sin((10.0 * x - 0.75) * C4) + 1.0

static func _get_slope_out(x: float) -> float:
	if x == 0.0:
		return 10.0 * _LN2
	if x == 1.0:
		return 0.0
	var t := 10.0 * TAU * x / 3.0
	var s := 10.0 * TAU * sin(t)
	var c := 30.0 * _LN2 * cos(t)
	return (s + c) / (3.0 * 2.0 ** (10.0 * x))

func _to_string() -> String:
	return &"<EasingFunction#Tween-Elastic-OutIn>"
