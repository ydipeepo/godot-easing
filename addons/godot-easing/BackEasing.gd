@tool
class_name BackEasing extends Easing

#-------------------------------------------------------------------------------
#	CONSTANTS
#-------------------------------------------------------------------------------

const MIN_OVERSHOOT := EasingFunction.BACK_MIN_OVERSHOOT
const MAX_OVERSHOOT := EasingFunction.BACK_MAX_OVERSHOOT
const OVERSHOOT_STEP := 1e-2
const DEFAULT_OVERSHOOT := 1.7

const EASE_IN := EasingFunction.BACK_EASE_IN
const EASE_OUT := EasingFunction.BACK_EASE_OUT
const EASE_IN_OUT := EasingFunction.BACK_EASE_IN_OUT
const EASE_OUT_IN := EasingFunction.BACK_EASE_OUT_IN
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
	MIN_OVERSHOOT,
	MAX_OVERSHOOT,
	OVERSHOOT_STEP)
var overshoot := DEFAULT_OVERSHOOT:
	set = set_overshoot,
	get = get_overshoot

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

func set_overshoot(value: float) -> void:
	if value < MIN_OVERSHOOT or MAX_OVERSHOOT < value:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_OVERSHOOT",
			value,
			MIN_OVERSHOOT,
			MAX_OVERSHOOT)
		value = clampf(value, MIN_OVERSHOOT, MAX_OVERSHOOT)

	if _overshoot != value:
		_overshoot = value
		_easing_dirty = true
		emit_changed()

func get_overshoot() -> float:
	return _overshoot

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
		_easing = EasingFunction.create_back(
			_overshoot,
			_ease)
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _overshoot := DEFAULT_OVERSHOOT
var _ease := DEFAULT_EASE
