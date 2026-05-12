extends "../_EasingPreview.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func is_playable() -> bool:
	return _easing_function != null

func reset() -> void:
	var easing := get_resource() as LinearEasing
	_easing_function = easing.create()
	_y_array = easing.get_y_array()

func get_value(x: float) -> float:
	return _easing_function.get_value(x)

func get_slope(x: float) -> float:
	return _easing_function.get_slope(x)

func draw(transform: Transform2D) -> void:
	super(transform)

	if not is_playing():
		var p_color1 := get_theme_mono_color()
		var p_color2 := get_theme_mono_color().inverted()
		for i: int in _y_array.size():
			var x := (i + 1) / float(_y_array.size() + 1)
			var y := _y_array[i]
			var p := transform * Vector2(x, y)
			draw_circle(p, 3.0, p_color2, true, -1.0, false)
			draw_circle(p, 3.0, p_color1, false, 0.5, true)

#-------------------------------------------------------------------------------

var _easing_function: EasingFunction
var _y_array: Array[float]
