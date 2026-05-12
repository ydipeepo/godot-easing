extends EasingFunction

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

static func create(
	easing1: EasingFunction,
	easing2: EasingFunction,
	weight: float) -> EasingFunction:

	if not is_instance_valid(easing1):
		_AUTOLOAD_CLASS.print_error(
			&"BAD_EASING_FUNCTION",
			easing1)
		return null
	if not is_instance_valid(easing2):
		_AUTOLOAD_CLASS.print_error(
			&"BAD_EASING_FUNCTION",
			easing2)
		return null
	if weight < BLEND_MIN_WEIGHT or BLEND_MAX_WEIGHT < weight:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_WEIGHT",
			weight,
			BLEND_MIN_WEIGHT,
			BLEND_MAX_WEIGHT)
		weight = clampf(weight, BLEND_MIN_WEIGHT, BLEND_MAX_WEIGHT)

	return new(easing1, easing2, weight)

func get_value(x: float) -> float:
	return lerpf(
		_easing1.get_value(x),
		_easing2.get_value(x),
		_weight)

func get_slope(x: float) -> float:
	return lerpf(
		_easing1.get_slope(x),
		_easing2.get_slope(x),
		_weight)

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing1: EasingFunction
var _easing2: EasingFunction
var _weight: float

func _init(
	easing1: EasingFunction,
	easing2: EasingFunction,
	weight: float) -> void:

	_easing1 = easing1
	_easing2 = easing2
	_weight = weight

func _to_string() -> String:
	return &"<EasingFunction#Blend>"
