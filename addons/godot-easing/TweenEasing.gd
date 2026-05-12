@tool
class_name TweenEasing extends Easing

#-------------------------------------------------------------------------------
#	CONSTANTS
#-------------------------------------------------------------------------------

const TRANS_LINEAR := EasingFunction.TWEEN_TRANS_LINEAR
const TRANS_SINE := EasingFunction.TWEEN_TRANS_SINE
const TRANS_QUINT := EasingFunction.TWEEN_TRANS_QUINT
const TRANS_QUART := EasingFunction.TWEEN_TRANS_QUART
const TRANS_QUAD := EasingFunction.TWEEN_TRANS_QUAD
const TRANS_EXPO := EasingFunction.TWEEN_TRANS_EXPO
const TRANS_ELASTIC := EasingFunction.TWEEN_TRANS_ELASTIC
const TRANS_CUBIC := EasingFunction.TWEEN_TRANS_CUBIC
const TRANS_CIRC := EasingFunction.TWEEN_TRANS_CIRC
const TRANS_BOUNCE := EasingFunction.TWEEN_TRANS_BOUNCE
const TRANS_BACK := EasingFunction.TWEEN_TRANS_BACK
const TRANS_SPRING := EasingFunction.TWEEN_TRANS_SPRING
const DEFAULT_TRANS := TRANS_LINEAR
const VALID_TRANS: Array[int] = [
	TRANS_LINEAR,
	TRANS_SINE,
	TRANS_QUINT,
	TRANS_QUART,
	TRANS_QUAD,
	TRANS_EXPO,
	TRANS_ELASTIC,
	TRANS_CUBIC,
	TRANS_CIRC,
	TRANS_BOUNCE,
	TRANS_BACK,
	TRANS_SPRING,
]

const EASE_IN := EasingFunction.TWEEN_EASE_IN
const EASE_OUT := EasingFunction.TWEEN_EASE_OUT
const EASE_IN_OUT := EasingFunction.TWEEN_EASE_IN_OUT
const EASE_OUT_IN := EasingFunction.TWEEN_EASE_OUT_IN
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

@export_enum(
	"Linear",
	"Sinusoidal",
	"Quintic",
	"Quartic",
	"Quadratic",
	"Exponential",
	"Elastic",
	"Cubic",
	"Circular",
	"Bounce",
	"Back",
	"Spring")
var trans := DEFAULT_TRANS:
	set = set_trans,
	get = get_trans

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

func set_trans(value: int) -> void:
	if value not in VALID_TRANS:
		_AUTOLOAD_CLASS.print_error(
			&"BAD_TRANS",
			value)
		return

	if _trans != value:
		_trans = value
		_easing_dirty = true
		emit_changed()

func get_trans() -> int:
	return _trans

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
		_easing = EasingFunction.create_tween(
			_trans,
			_ease)
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _trans := DEFAULT_TRANS
var _ease := DEFAULT_EASE
