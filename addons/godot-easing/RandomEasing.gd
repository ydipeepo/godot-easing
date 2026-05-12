@tool
class_name RandomEasing extends Easing

#-------------------------------------------------------------------------------
#	CONSTANTS
#-------------------------------------------------------------------------------

const MIN_SEGMENTS := EasingFunction.RANDOM_MIN_SEGMENTS
const MAX_SEGMENTS := 100
const SEGMENTS_STEP := 1
const DEFAULT_SEGMENTS := 10

const MIN_INTENSITY := EasingFunction.RANDOM_MIN_INTENSITY
const MAX_INTENSITY := EasingFunction.RANDOM_MAX_INTENSITY
const INTENSITY_STEP := 1e-3
const DEFAULT_INTENSITY := 0.5

const DEFAULT_SEED := 0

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

@export_range(
	MIN_INTENSITY,
	MAX_INTENSITY,
	INTENSITY_STEP)
var intensity := DEFAULT_INTENSITY:
	set = set_intensity,
	get = get_intensity

@export
var seed := DEFAULT_SEED:
	set = set_seed,
	get = get_seed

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

func set_intensity(value: float) -> void:
	if value < MIN_INTENSITY:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_INTENSITY",
			value,
			MIN_INTENSITY,
			MAX_INTENSITY)
		value = clampf(value, MIN_INTENSITY, MAX_INTENSITY)

	if _intensity != value:
		_intensity = value
		_easing_dirty = true
		emit_changed()

func get_intensity() -> float:
	return _intensity

func set_seed(value: int) -> void:
	if _seed != value:
		_seed = value
		_easing_dirty = true
		emit_changed()

func get_seed() -> int:
	return _seed

func create() -> EasingFunction:
	if _easing_dirty:
		_easing_dirty = false
		_easing = EasingFunction.create_random(
			_segments,
			_intensity,
			_seed)
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _segments := DEFAULT_SEGMENTS
var _intensity := DEFAULT_INTENSITY
var _seed := 0
