@tool
class_name PowerEasing extends Easing

#-------------------------------------------------------------------------------
#	CONSTANTS
#-------------------------------------------------------------------------------

const MIN_EXPONENT := EasingFunction.POWER_MIN_EXPONENT
const MAX_EXPONENT := EasingFunction.POWER_MAX_EXPONENT
const EXPONENT_STEP := 1e-2
const DEFAULT_EXPONENT := 1.68

const EASE_IN := EasingFunction.POWER_EASE_IN
const EASE_OUT := EasingFunction.POWER_EASE_OUT
const EASE_IN_OUT := EasingFunction.POWER_EASE_IN_OUT
const EASE_OUT_IN := EasingFunction.POWER_EASE_OUT_IN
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
	MIN_EXPONENT,
	MAX_EXPONENT,
	EXPONENT_STEP)
var exponent := DEFAULT_EXPONENT:
	set = set_exponent,
	get = get_exponent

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

func set_exponent(value: float) -> void:
	if value < MIN_EXPONENT or MAX_EXPONENT < value:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_EXPONENT",
			value,
			MIN_EXPONENT,
			MAX_EXPONENT)
		value = clampf(value, MIN_EXPONENT, MAX_EXPONENT)

	if _exponent != value:
		_exponent = value
		_easing_dirty = true
		emit_changed()

func get_exponent() -> float:
	return _exponent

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
		_easing = EasingFunction.create_power(
			_exponent,
			_ease)
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _exponent := DEFAULT_EXPONENT
var _ease := DEFAULT_EASE
