#
# Based on Anime.js (@juliangarnier) implementation:
# //github.com/juliangarnier/anime/blob/master/src/easings/irregular/index.js
#

extends EasingFunction

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

static func create(
	segments: int,
	intensity: float,
	seed: int) -> EasingFunction:

	if segments < RANDOM_MIN_SEGMENTS:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_SEGMENTS",
			segments,
			RANDOM_MIN_SEGMENTS)
		segments = RANDOM_MIN_SEGMENTS
	if intensity < RANDOM_MIN_INTENSITY:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_INTENSITY",
			intensity,
			RANDOM_MIN_INTENSITY,
			RANDOM_MAX_INTENSITY)
		intensity = clampf(intensity, RANDOM_MIN_INTENSITY, RANDOM_MAX_INTENSITY)

	var rng := RandomNumberGenerator.new()
	rng.seed = seed
	var y_array_to_set: Array[float]
	var count := segments + 1
	var i2 := 1
	var y1: float
	var y2 := 0.0
	y_array_to_set.append(y2)
	while i2 < count:
		var spacing := i2 / float(count)
		var segment_end := (i2 + 1) / float(count)
		var random_variation := spacing + (segment_end - spacing) * rng.randf()
		var random := spacing * (1.0 - intensity) + random_variation * intensity
		y1 = y2
		y2 = clampf(random, y1, 1.0)
		i2 += 1
		y_array_to_set.append(y2)
	y_array_to_set.append(1.0)

	return new(y_array_to_set)

func get_value(x: float) -> float:
	if 1.0 <= x:
		return 1.0
	var count := _y_array.size() - 1
	var i1 := floori(x * count)
	var i2 := i1 + 1
	return lerpf(_y_array[i1], _y_array[i2], fmod(x * count, 1.0))

func get_slope(x: float) -> float:
	var count := _y_array.size() - 1
	var i1 := \
		count - 1 \
		if 1.0 <= x else \
		floori(x * count)
	var i2 := i1 + 1
	return (_y_array[i2] - _y_array[i1]) * count

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _y_array: Array[float]

func _init(y_array: Array[float]) -> void:
	_y_array = y_array

func _to_string() -> String:
	return &"<EasingFunction#Random>"
