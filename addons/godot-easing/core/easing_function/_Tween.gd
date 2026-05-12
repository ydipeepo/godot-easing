@abstract
extends EasingFunction

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

@warning_ignore("shadowed_global_identifier")
static func create(
	trans: int,
	ease: int) -> EasingFunction:

	if trans not in TWEEN_VALID_TRANS:
		_AUTOLOAD_CLASS.print_error(
			&"BAD_TRANS",
			trans)
		return null
	if ease not in TWEEN_VALID_EASE:
		_AUTOLOAD_CLASS.print_error(
			&"BAD_EASE",
			ease)
		return null

	return _NEW_MAP[trans][ease].call()

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")
const _LINEAR_CLASS := preload("uid://dituld1sw1h0r")
const _SINUSOIDAL_IN_CLASS := preload("uid://c7bltllw4pjyj")
const _SINUSOIDAL_OUT_CLASS := preload("uid://gid8jb6y2g5l")
const _SINUSOIDAL_IN_OUT_CLASS := preload("uid://bfejvlarb1ans")
const _SINUSOIDAL_OUT_IN_CLASS := preload("uid://bf1atmcfskuy6")
const _QUINTIC_IN_CLASS := preload("uid://bx1x41wbk81s5")
const _QUINTIC_OUT_CLASS := preload("uid://dilixc4caukks")
const _QUINTIC_IN_OUT_CLASS := preload("uid://dvqhv0dsi6id4")
const _QUINTIC_OUT_IN_CLASS := preload("uid://cf1y100atit6o")
const _QUARTIC_IN_CLASS := preload("uid://djecuibblvrhi")
const _QUARTIC_OUT_CLASS := preload("uid://duchd8ko73pfs")
const _QUARTIC_IN_OUT_CLASS := preload("uid://brri43ln3er1c")
const _QUARTIC_OUT_IN_CLASS := preload("uid://s4g3pv5pda8k")
const _QUADRATIC_IN_CLASS := preload("uid://bwcs17xnamavv")
const _QUADRATIC_OUT_CLASS := preload("uid://cvqk3omggdnb1")
const _QUADRATIC_IN_OUT_CLASS := preload("uid://b4hdrkwsqad4v")
const _QUADRATIC_OUT_IN_CLASS := preload("uid://b5ru3qf76h6so")
const _EXPONENTIAL_IN_CLASS := preload("uid://ckodmxkn6d6ef")
const _EXPONENTIAL_OUT_CLASS := preload("uid://2jf8nxanisg3")
const _EXPONENTIAL_IN_OUT_CLASS := preload("uid://cec3bn3hr3066")
const _EXPONENTIAL_OUT_IN_CLASS := preload("uid://csrngyswst6jv")
const _ELASTIC_IN_CLASS := preload("uid://ci8ul7vgj0fig")
const _ELASTIC_OUT_CLASS := preload("uid://b1cgqqumyatx4")
const _ELASTIC_IN_OUT_CLASS := preload("uid://dh5v47d3ous81")
const _ELASTIC_OUT_IN_CLASS := preload("uid://dsj771xxlhcbf")
const _CUBIC_IN_CLASS := preload("uid://ckv6kauu2u4ba")
const _CUBIC_OUT_CLASS := preload("uid://dnnxg5lxvkjv7")
const _CUBIC_IN_OUT_CLASS := preload("uid://blt3imswyvjcq")
const _CUBIC_OUT_IN_CLASS := preload("uid://3qcdwy5sgyu0")
const _CIRCULAR_IN_CLASS := preload("uid://dfbx0gajgdt41")
const _CIRCULAR_OUT_CLASS := preload("uid://bu1ddrfvodelk")
const _CIRCULAR_IN_OUT_CLASS := preload("uid://cisd7ukt33f0i")
const _CIRCULAR_OUT_IN_CLASS := preload("uid://dmnoi6j6pnlpp")
const _BOUNCE_IN_CLASS := preload("uid://c1a1kubo0tup6")
const _BOUNCE_OUT_CLASS := preload("uid://cvj1lhqrcsefh")
const _BOUNCE_IN_OUT_CLASS := preload("uid://c610mrdxbdyr2")
const _BOUNCE_OUT_IN_CLASS := preload("uid://cdjtxgdfruh0q")
const _BACK_IN_CLASS := preload("uid://bncnkv1hpnaa1")
const _BACK_OUT_CLASS := preload("uid://byrj2rrv43pxi")
const _BACK_IN_OUT_CLASS := preload("uid://dhptla84q5d1x")
const _BACK_OUT_IN_CLASS := preload("uid://m6j2b81jis6d")
const _SPRING_IN_CLASS := preload("uid://b6u4ro06cygyv")
const _SPRING_OUT_CLASS := preload("uid://bgrkg74emt728")
const _SPRING_IN_OUT_CLASS := preload("uid://begwbsvrdo832")
const _SPRING_OUT_IN_CLASS := preload("uid://tn1cp0w653ap")

const _NEW_MAP: Array[Array] = [
	[_LINEAR_CLASS.new, _LINEAR_CLASS.new, _LINEAR_CLASS.new, _LINEAR_CLASS.new],
	[_SINUSOIDAL_IN_CLASS.new, _SINUSOIDAL_OUT_CLASS.new, _SINUSOIDAL_IN_OUT_CLASS.new, _SINUSOIDAL_OUT_IN_CLASS.new],
	[_QUINTIC_IN_CLASS.new, _QUINTIC_OUT_CLASS.new, _QUINTIC_IN_OUT_CLASS.new, _QUINTIC_OUT_IN_CLASS.new],
	[_QUARTIC_IN_CLASS.new, _QUARTIC_OUT_CLASS.new, _QUARTIC_IN_OUT_CLASS.new, _QUARTIC_OUT_IN_CLASS.new],
	[_QUADRATIC_IN_CLASS.new, _QUADRATIC_OUT_CLASS.new, _QUADRATIC_IN_OUT_CLASS.new, _QUADRATIC_OUT_IN_CLASS.new],
	[_EXPONENTIAL_IN_CLASS.new, _EXPONENTIAL_OUT_CLASS.new, _EXPONENTIAL_IN_OUT_CLASS.new, _EXPONENTIAL_OUT_IN_CLASS.new],
	[_ELASTIC_IN_CLASS.new, _ELASTIC_OUT_CLASS.new, _ELASTIC_IN_OUT_CLASS.new, _ELASTIC_OUT_IN_CLASS.new],
	[_CUBIC_IN_CLASS.new, _CUBIC_OUT_CLASS.new, _CUBIC_IN_OUT_CLASS.new, _CUBIC_OUT_IN_CLASS.new],
	[_CIRCULAR_IN_CLASS.new, _CIRCULAR_OUT_CLASS.new, _CIRCULAR_IN_OUT_CLASS.new, _CIRCULAR_OUT_IN_CLASS.new],
	[_BOUNCE_IN_CLASS.new, _BOUNCE_OUT_CLASS.new, _BOUNCE_IN_OUT_CLASS.new, _BOUNCE_OUT_IN_CLASS.new],
	[_BACK_IN_CLASS.new, _BACK_OUT_CLASS.new, _BACK_IN_OUT_CLASS.new, _BACK_OUT_IN_CLASS.new],
	[_SPRING_IN_CLASS.new, _SPRING_OUT_CLASS.new, _SPRING_IN_OUT_CLASS.new, _SPRING_OUT_IN_CLASS.new],
]
