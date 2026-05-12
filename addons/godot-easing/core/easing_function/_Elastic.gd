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
	amplitude: float,
	period: float,
	ease: int) -> EasingFunction:

	if amplitude < ELASTIC_MIN_AMPLITUDE or ELASTIC_MAX_AMPLITUDE < amplitude:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_AMPLITUDE",
			amplitude,
			ELASTIC_MIN_AMPLITUDE,
			ELASTIC_MAX_AMPLITUDE)
		amplitude = clampf(amplitude, ELASTIC_MIN_AMPLITUDE, ELASTIC_MAX_AMPLITUDE)
	if period < ELASTIC_MIN_PERIOD or ELASTIC_MAX_PERIOD < period:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_PERIOD",
			period,
			ELASTIC_MIN_PERIOD,
			ELASTIC_MAX_PERIOD)
		period = clampf(period, ELASTIC_MIN_PERIOD, ELASTIC_MAX_PERIOD)
	if ease not in ELASTIC_VALID_EASE:
		_AUTOLOAD_CLASS.print_error(
			&"BAD_EASE",
			ease)
		return null

	return _NEW_MAP[ease].call(amplitude, period)

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")
const _IN_CLASS := preload("uid://dbe413ev1p173")
const _OUT_CLASS := preload("uid://buujiqncdfoe8")
const _IN_OUT_CLASS := preload("uid://c1ab5775dscl4")
const _OUT_IN_CLASS := preload("uid://bihdfgextq17v")

const _NEW_MAP: Array[Callable] = [
	_IN_CLASS.new,
	_OUT_CLASS.new,
	_IN_OUT_CLASS.new,
	_OUT_IN_CLASS.new,
]
