@tool
class_name ElasticEasing extends Easing

#-------------------------------------------------------------------------------
#	CONSTANTS
#-------------------------------------------------------------------------------

const MIN_AMPLITUDE := EasingFunction.ELASTIC_MIN_AMPLITUDE
const MAX_AMPLITUDE := EasingFunction.ELASTIC_MAX_AMPLITUDE
const AMPLITUDE_STEP := 1e-2
const DEFAULT_AMPLITUDE := 1.0

const MIN_PERIOD := EasingFunction.ELASTIC_MIN_PERIOD
const MAX_PERIOD := EasingFunction.ELASTIC_MAX_PERIOD
const PERIOD_STEP := 1e-2
const DEFAULT_PERIOD := 0.3

const EASE_IN := EasingFunction.ELASTIC_EASE_IN
const EASE_OUT := EasingFunction.ELASTIC_EASE_OUT
const EASE_IN_OUT := EasingFunction.ELASTIC_EASE_IN_OUT
const EASE_OUT_IN := EasingFunction.ELASTIC_EASE_OUT_IN
const DEFAULT_EASE := EASE_IN_OUT
const VALID_EASE: Array[int] = [
	EASE_IN,
	EASE_OUT,
	EASE_IN_OUT,
	EASE_OUT_IN,
]

#-------------------------------------------------------------------------------
#	PROPERTIES
#-------------------------------------------------------------------------------

@export_range(
	MIN_AMPLITUDE,
	MAX_AMPLITUDE,
	AMPLITUDE_STEP)
var amplitude := DEFAULT_AMPLITUDE:
	set = set_amplitude,
	get = get_amplitude

@export_range(
	MIN_PERIOD,
	MAX_PERIOD,
	PERIOD_STEP,
	"suffix:cycles/domain")
var period := DEFAULT_PERIOD:
	set = set_period,
	get = get_period

@export_enum(
	"In",
	"Out",
	"In & Out",
	"Out & In")
var ease := DEFAULT_EASE:
	set = set_ease,
	get = get_ease

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func set_amplitude(value: float) -> void:
	if value < MIN_AMPLITUDE or MAX_AMPLITUDE < value:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_AMPLITUDE",
			value,
			MIN_AMPLITUDE,
			MAX_AMPLITUDE)
		value = clampf(value, MIN_AMPLITUDE, MAX_AMPLITUDE)

	if _amplitude != value:
		_amplitude = value
		_easing_dirty = true
		emit_changed()

func get_amplitude() -> float:
	return _amplitude

func set_period(value: float) -> void:
	if value < MIN_PERIOD or MAX_PERIOD < value:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_PERIOD",
			value,
			MIN_PERIOD,
			MAX_PERIOD)
		value = clampf(value, MIN_PERIOD, MAX_PERIOD)

	if _period != value:
		_period = value
		_easing_dirty = true
		emit_changed()

func get_period() -> float:
	return _period

func set_ease(value: int) -> void:
	if value not in VALID_EASE:
		_AUTOLOAD_CLASS.print_error(
			&"BAD_EASE",
			value)
		return

	if _ease != value:
		_ease = value
		_easing_dirty = true
		emit_changed()

func get_ease() -> int:
	return _ease

func create() -> EasingFunction:
	if _easing_dirty:
		_easing_dirty = false
		_easing = EasingFunction.create_elastic(
			_amplitude,
			_period,
			_ease)
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _amplitude := DEFAULT_AMPLITUDE
var _period := DEFAULT_PERIOD
var _ease := DEFAULT_EASE
