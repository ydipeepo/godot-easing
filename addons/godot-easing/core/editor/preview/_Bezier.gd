extends "../_EasingPreview.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func reset() -> void:
	var easing := get_resource() as BezierEasing
	_easing_function = easing.create()
	_cp1 = Vector2(easing.get_x1(), easing.get_y1())
	_cp2 = Vector2(easing.get_x2(), easing.get_y2())

func get_value(x: float) -> float:
	return _easing_function.get_value(x)

func get_slope(x: float) -> float:
	return _easing_function.get_slope(x)

func draw(transform: Transform2D) -> void:
	super(transform)

	if not is_playing():
		var cp_color1 := get_theme_mono_color()
		var cp_color2 := get_theme_mono_color().inverted()
		var a1 := transform * Vector2.ZERO
		var a2 := transform * _cp1
		var b1 := transform * Vector2.ONE
		var b2 := transform * _cp2
		draw_dashed_polyline([a1, a2], cp_color1, 0.5, 4.0, 4.0)
		draw_dashed_polyline([b1, b2], cp_color1, 0.5, 4.0, 4.0)
		draw_circle(a2, 3.0, cp_color2, true, -1.0, false)
		draw_circle(a2, 3.0, cp_color1, false, 0.5, true)
		draw_circle(b2, 3.0, cp_color2, true, -1.0, false)
		draw_circle(b2, 3.0, cp_color1, false, 0.5, true)

#-------------------------------------------------------------------------------

var _easing_function: EasingFunction
var _cp1: Vector2
var _cp2: Vector2
