@tool
class_name StepsEasing extends Easing

#-------------------------------------------------------------------------------
#	CONSTANTS
#-------------------------------------------------------------------------------

const MIN_SEGMENTS := EasingFunction.STEPS_MIN_SEGMENTS
const MAX_SEGMENTS := 11
const SEGMENTS_STEP := 1
const DEFAULT_SEGMENTS := 5

const ROUND_CEIL := 0
const ROUND_ROUND := 1
const ROUND_FLOOR := 2
const DEFAULT_ROUND := ROUND_CEIL
const VALID_ROUND: Array[int] = [
	ROUND_CEIL,
	ROUND_ROUND,
	ROUND_FLOOR,
]

#-------------------------------------------------------------------------------
#	PROPERTIES
#-------------------------------------------------------------------------------

@export_range(
	MIN_SEGMENTS,
	MAX_SEGMENTS,
	SEGMENTS_STEP)
var segments := DEFAULT_SEGMENTS:
	set = set_segments,
	get = get_segments

@export_enum(
	"Ceil",
	"Round",
	"Floor")
var round := DEFAULT_ROUND:
	set = set_round,
	get = get_round

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func set_segments(value: int) -> void:
	if value < MIN_SEGMENTS:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_SEGMENTS",
			value,
			MIN_SEGMENTS)
		value = MIN_SEGMENTS

	if _segments != value:
		_segments = value
		_easing_dirty = true
		emit_changed()

func get_segments() -> int:
	return _segments

func set_round(value: int) -> void:
	if value not in VALID_ROUND:
		_AUTOLOAD_CLASS.print_error(
			&"BAD_ROUND",
			value)
		return

	if _round != value:
		_round = value
		_easing_dirty = true
		emit_changed()

func get_round() -> int:
	return _round

func create() -> EasingFunction:
	if _easing_dirty:
		_easing_dirty = false
		_easing = EasingFunction.create_steps(
			_segments,
			_round)
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _segments := DEFAULT_SEGMENTS
var _round := DEFAULT_ROUND
