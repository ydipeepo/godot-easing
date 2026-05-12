#
# Based on 'bezier-easing' (@gre) implementation:
# //github.com/gre/bezier-easing/blob/master/src/index.js
#

extends EasingFunction

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

static func create(
	x1: float,
	y1: float,
	x2: float,
	y2: float) -> EasingFunction:

	if x1 < BEZIER_MIN_X1 or BEZIER_MAX_X1 < x1:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_X1",
			x1,
			BEZIER_MIN_X1,
			BEZIER_MAX_X1)
		x1 = clampf(x1, BEZIER_MIN_X1, BEZIER_MAX_X1)
	if y1 < BEZIER_MIN_Y1 or BEZIER_MAX_Y1 < y1:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_Y1",
			y1,
			BEZIER_MIN_Y1,
			BEZIER_MAX_Y1)
		y1 = clampf(y1, BEZIER_MIN_Y1, BEZIER_MAX_Y1)
	if x2 < BEZIER_MIN_X2 or BEZIER_MAX_X2 < x2:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_X2",
			x2,
			BEZIER_MIN_X2,
			BEZIER_MAX_X2)
		x2 = clampf(x2, BEZIER_MIN_X2, BEZIER_MAX_X2)
	if y2 < BEZIER_MIN_Y2 or BEZIER_MAX_Y2 < y2:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_Y2",
			y2,
			BEZIER_MIN_Y2,
			BEZIER_MAX_Y2)
		y2 = clampf(y2, BEZIER_MIN_Y2, BEZIER_MAX_Y2)

	return new(x1, y1, x2, y2)

func get_value(x: float) -> float:
	var u := _binary_subdivide_x(x)
	return _calc_bezier_y(u)

func get_slope(x: float) -> float:
	var u := _binary_subdivide_x(x)
	var dx := _get_slope_x(u)
	var dy := _get_slope_y(u)
	if is_zero_approx(dx):
		return INF if 0.0 < dy else -INF
	return dy / dx

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _x: Vector3
var _y: Vector3

func _calc_bezier_x(t: float) -> float:
	return ((_x.x * t + _x.y) * t + _x.z) * t

func _calc_bezier_y(t: float) -> float:
	return ((_y.x * t + _y.y) * t + _y.z) * t

func _get_slope_x(t: float) -> float:
	return 3.0 * _x.x * t * t + 2.0 * _x.y * t + _x.z

func _get_slope_y(t: float) -> float:
	return 3.0 * _y.x * t * t + 2.0 * _y.y * t + _y.z

func _binary_subdivide_x(x: float) -> float:
	const SUBDIVISION_MAX_ITERS := 10

	var a := 0.0
	var b := 1.0
	var current_x: float
	var current_t: float
	for i: int in SUBDIVISION_MAX_ITERS:
		current_t = 0.5 * (a + b)
		current_x = _calc_bezier_x(current_t) - x
		if 0.0 < current_x:
			b = current_t
		else:
			a = current_t
		if is_zero_approx(current_x):
			break
	return current_t

func _init(
	x1: float,
	y1: float,
	x2: float,
	y2: float) -> void:

	_x.x = 1.0 - 3.0 * x2 + 3.0 * x1
	_x.y = 3.0 * x2 - 6.0 * x1
	_x.z = 3.0 * x1
	_y.x = 1.0 - 3.0 * y2 + 3.0 * y1
	_y.y = 3.0 * y2 - 6.0 * y1
	_y.z = 3.0 * y1

func _to_string() -> String:
	return &"<EasingFunction#Bezier>"
