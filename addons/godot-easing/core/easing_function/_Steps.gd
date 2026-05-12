#
# Based on Anime.js (@juliangarnier) implementation:
# //github.com/juliangarnier/anime/blob/master/src/easings/steps/index.js
#

extends EasingFunction

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

@warning_ignore("shadowed_global_identifier")
static func create(
	segments: int,
	round: int) -> EasingFunction:

	if segments < STEPS_MIN_SEGMENTS:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_SEGMENTS",
			segments,
			STEPS_MIN_SEGMENTS)
		segments = STEPS_MIN_SEGMENTS
	if round not in STEPS_VALID_ROUND:
		_AUTOLOAD_CLASS.print_error(
			&"BAD_ROUND",
			round)
		return null

	var round_function: Callable
	match round:
		STEPS_ROUND_CEIL:
			round_function = ceilf
		STEPS_ROUND_ROUND:
			round_function = roundf
		STEPS_ROUND_FLOOR:
			round_function = floorf

	return new(segments, round_function)

func get_value(x: float) -> float:
	return _round_function.call(x * _segments) * _inv_segments

@warning_ignore("unused_parameter")
func get_slope(x: float) -> float:
	return 0.0

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _segments: float
var _inv_segments: float
var _round_function: Callable

func _init(
	segments: int,
	round_function: Callable) -> void:

	_segments = segments
	_inv_segments = 1.0 / segments
	_round_function = round_function

func _to_string() -> String:
	return &"<EasingFunction#Steps>"
