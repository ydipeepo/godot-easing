#
# Based on Anime.js (@juliangarnier) implementation:
# //github.com/juliangarnier/anime/blob/master/src/easings/eases/parser.js
#

@abstract
extends EasingFunction

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

@warning_ignore("shadowed_global_identifier")
static func create(
	overshoot: float,
	ease: int) -> EasingFunction:

	if overshoot < BACK_MIN_OVERSHOOT or BACK_MAX_OVERSHOOT < overshoot:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_OVERSHOOT",
			overshoot,
			BACK_MIN_OVERSHOOT,
			BACK_MAX_OVERSHOOT)
		overshoot = clampf(overshoot, BACK_MIN_OVERSHOOT, BACK_MAX_OVERSHOOT)
	if ease not in BACK_VALID_EASE:
		_AUTOLOAD_CLASS.print_error(
			&"BAD_EASE",
			ease)
		return null

	return _NEW_MAP[ease].call(overshoot)

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")
const _IN_CLASS := preload("uid://dper6qe812cwn")
const _OUT_CLASS := preload("uid://dtixwgiml864k")
const _IN_OUT_CLASS := preload("uid://n7jdm8ulnitr")
const _OUT_IN_CLASS := preload("uid://drid3w4a6areq")

const _NEW_MAP: Array[Callable] = [
	_IN_CLASS.new,
	_OUT_CLASS.new,
	_IN_OUT_CLASS.new,
	_OUT_IN_CLASS.new,
]
