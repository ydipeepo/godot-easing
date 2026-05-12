extends "../_Elastic.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	x *= 2.0
	return \
		0.5 * _get_value_in(x) \
		if x < 1.0 else \
		0.5 * _get_value_out(x - 1) + 0.5

func get_slope(x: float) -> float:
	x *= 2.0
	return \
		_get_slope_in(x) \
		if x < 1.0 else \
		_get_slope_out(x - 1)

#-------------------------------------------------------------------------------

const _LN2 := log(2.0)

var _amplitude: float
var _period: float

func _get_value_in(x: float) -> float:
	if x == 0.0:
		return 0.0
	if x == 1.0:
		return 1.0
	var e := TAU / _period
	var s := (_period / TAU) * asin(1.0 / _amplitude)
	return -_amplitude * pow(2.0, -10.0 * (1.0 - x)) * sin(((1.0 - x) - s) * e)

func _get_slope_in(x: float) -> float:
	if x == 0.0:
		return 0.0
	var e := TAU / _period
	if x == 1.0:
		return 10.0 * _LN2 + _amplitude * e * sqrt(1.0 - 1.0 / (_amplitude * _amplitude))
	var s := (_period / TAU) * asin(1.0 / _amplitude)
	var u := ((1.0 - x) - s) * e
	return -_amplitude * pow(2.0, -10.0 * (1.0 - x)) * (10.0 * _LN2 * sin(u) - e * cos(u))

func _get_value_out(x: float) -> float:
	return 1.0 - _get_value_in(1.0 - x)

func _get_slope_out(x: float) -> float:
	return _get_slope_in(1.0 - x)

func _init(amplitude: float, period: float) -> void:
	_amplitude = amplitude
	_period = period

func _to_string() -> String:
	return &"<EasingFunction#Elastic-InOut>"
