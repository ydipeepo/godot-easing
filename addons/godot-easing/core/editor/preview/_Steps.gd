extends "../_EasingPreview.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func is_playable() -> bool:
	return _easing_function != null

func reset() -> void:
	var easing := get_resource() as StepsEasing
	_easing_function = easing.create()
	_segments = easing.get_segments()
	_round = easing.get_round()

func get_value(x: float) -> float:
	return _easing_function.get_value(x)

func get_slope(x: float) -> float:
	return _easing_function.get_slope(x)

func draw(transform: Transform2D) -> void:
	draw_set_transform_matrix(Transform2D.IDENTITY)
	var p_color1 := get_theme_mono_color()
	var p_color2 := get_theme_mono_color().inverted()
	var inv_segments := 1.0 / float(_segments)
	match _round:
		StepsEasing.ROUND_CEIL:
			for i: int in _segments:
				var j := i + 1
				var x1 := i * inv_segments
				var x2 := j * inv_segments
				var y := j * inv_segments
				_draw_trajectory(transform, x1, x2, y)
			if not is_playing():
				for i: int in _segments:
					var j := i + 1
					var x := i * inv_segments
					var y1 := i * inv_segments
					var y2 := j * inv_segments
					var p1 := transform * Vector2(x, y1)
					var p2 := transform * Vector2(x, y2)
					draw_dashed_line(p1, p2, get_theme_font_color(), 0.5, 4.0, true, true)
					draw_circle(p1, 3.0, p_color2, true, -1.0, false)
					draw_circle(p1, 3.0, p_color1, false, 0.5, true)
					draw_circle(p2, 3.0, p_color2, true, -1.0, false)
					draw_circle(p2, 3.0, p_color1, false, 0.5, true)
		StepsEasing.ROUND_ROUND:
			for i: int in range(-1, _segments):
				var j := i + 1
				var x1 := clampf((i + 0.5) * inv_segments, 0.0, 1.0)
				var x2 := clampf((j + 0.5) * inv_segments, 0.0, 1.0)
				var y := j * inv_segments
				_draw_trajectory(transform, x1, x2, y)
			if not is_playing():
				for i: int in _segments:
					var j := i + 1
					var x := clampf((i + 0.5) * inv_segments, 0.0, 1.0)
					var y1 := i * inv_segments
					var y2 := j * inv_segments
					var p1 := transform * Vector2(x, y1)
					var p2 := transform * Vector2(x, y2)
					draw_dashed_line(p1, p2, get_theme_font_color(), 0.5, 4.0, true, true)
					draw_circle(p1, 3.0, p_color2, true, -1.0, false)
					draw_circle(p1, 3.0, p_color1, false, 0.5, true)
					draw_circle(p2, 3.0, p_color2, true, -1.0, false)
					draw_circle(p2, 3.0, p_color1, false, 0.5, true)
		StepsEasing.ROUND_FLOOR:
			for i: int in _segments:
				var j := i + 1
				var x1 := i * inv_segments
				var x2 := j * inv_segments
				var y := i * inv_segments
				_draw_trajectory(transform, x1, x2, y)
			if not is_playing():
				for i: int in _segments:
					var j := i + 1
					var x := j * inv_segments
					var y1 := i * inv_segments
					var y2 := j * inv_segments
					var p1 := transform * Vector2(x, y1)
					var p2 := transform * Vector2(x, y2)
					draw_dashed_line(p1, p2, get_theme_font_color(), 0.5, 4.0, true, true)
					draw_circle(p1, 3.0, p_color2, true, -1.0, false)
					draw_circle(p1, 3.0, p_color1, false, 0.5, true)
					draw_circle(p2, 3.0, p_color2, true, -1.0, false)
					draw_circle(p2, 3.0, p_color1, false, 0.5, true)

#-------------------------------------------------------------------------------

var _easing_function: EasingFunction
var _segments: int
var _round: int

func _draw_trajectory(transform: Transform2D, x1: float, x2: float, y: float) -> void:
	var x := get_playback_time()
	var p1 := transform * Vector2(x1, y)
	var p2 := transform * Vector2(x2, y)
	if not is_zero_approx(p1.distance_squared_to(p2)):
		if x < x1:
			draw_dashed_polyline([p2, p1], get_theme_font_color(), 0.5, 4.0, 4.0)
		elif x2 < x:
			draw_line(p1, p2, get_theme_font_color(), 0.5, true)
		else:
			var pm := transform * Vector2(x, y)
			draw_line(p1, pm, get_theme_font_color(), 0.5, true)
			draw_dashed_polyline([p2, pm], get_theme_font_color(), 0.5, 4.0, 4.0)
