extends "../_EasingPreview.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func reset() -> void:
	var easing := get_resource() as RandomEasing
	_easing_function = easing.create()
	_segments = easing.get_segments()

func get_value(x: float) -> float:
	return _easing_function.get_value(x)

func get_slope(x: float) -> float:
	return _easing_function.get_slope(x)

func draw(transform: Transform2D) -> void:
	super(transform)

	if not is_playing():
		var p_color1 := get_theme_mono_color()
		var p_color2 := get_theme_mono_color().inverted()
		for i: int in _segments:
			var x := (i + 1) / float(_segments + 1)
			var y := _easing_function.get_value(x)
			var p := transform * Vector2(x, y)
			draw_circle(p, 3.0, p_color2, true, -1.0, false)
			draw_circle(p, 3.0, p_color1, false, 0.5, true)

#-------------------------------------------------------------------------------

var _easing_function: EasingFunction
var _segments: int
