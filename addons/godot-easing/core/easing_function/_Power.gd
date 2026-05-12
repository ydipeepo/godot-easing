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
	exponent: float,
	ease: int) -> EasingFunction:

	if exponent < POWER_MIN_EXPONENT or POWER_MAX_EXPONENT < exponent:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_EXPONENT",
			exponent,
			POWER_MIN_EXPONENT,
			POWER_MAX_EXPONENT)
		exponent = clampf(exponent, POWER_MIN_EXPONENT, POWER_MAX_EXPONENT)
	if ease not in POWER_VALID_EASE:
		_AUTOLOAD_CLASS.print_error(
			&"BAD_EASE",
			ease)
		return null

	return _NEW_MAP[ease].call(exponent)

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")
const _IN_CLASS := preload("uid://bqj3ida21aonl")
const _OUT_CLASS := preload("uid://8rw0ekhb1315")
const _IN_OUT_CLASS := preload("uid://5b8aup0etur1")
const _OUT_IN_CLASS := preload("uid://jgid0jumvep1")

const _NEW_MAP: Array[Callable] = [
	_IN_CLASS.new,
	_OUT_CLASS.new,
	_IN_OUT_CLASS.new,
	_OUT_IN_CLASS.new,
]
