extends EasingFunction

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

static func create(
	easing1: EasingFunction,
	easing2: EasingFunction,
	weight_easing: EasingFunction) -> EasingFunction:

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

	if not is_instance_valid(weight_easing):
		weight_easing = create_tween(
			TWEEN_TRANS_LINEAR,
			TWEEN_EASE_IN_OUT)

	return new(easing1, easing2, weight_easing)

func get_value(x: float) -> float:
	return lerpf(
		_easing1.get_value(x),
		_easing2.get_value(x),
		_weight_easing.get_value(x))

func get_slope(x: float) -> float:
	var w := _weight_easing.get_value(x)
	var dw := _weight_easing.get_slope(x)
	var y1 := _easing1.get_value(x)
	var y2 := _easing2.get_value(x)
	var s1 := _easing1.get_slope(x)
	var s2 := _easing2.get_slope(x)
	return lerpf(s1, s2, w) + (y2 - y1) * dw

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing1: EasingFunction
var _easing2: EasingFunction
var _weight_easing: EasingFunction

func _init(
	easing1: EasingFunction,
	easing2: EasingFunction,
	weight_easing: EasingFunction) -> void:

	_easing1 = easing1
	_easing2 = easing2
	_weight_easing = weight_easing

func _to_string() -> String:
	return &"<EasingFunction#Crossfade>"
