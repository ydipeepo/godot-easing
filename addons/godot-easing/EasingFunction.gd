@abstract
class_name EasingFunction

#-------------------------------------------------------------------------------
#	CONSTANTS
#-------------------------------------------------------------------------------

#region Back Constants

const BACK_MIN_OVERSHOOT := 0.0
const BACK_MAX_OVERSHOOT := 5.0

const BACK_EASE_IN: int = Tween.EASE_IN
const BACK_EASE_OUT: int = Tween.EASE_OUT
const BACK_EASE_IN_OUT: int = Tween.EASE_IN_OUT
const BACK_EASE_OUT_IN: int = Tween.EASE_OUT_IN
const BACK_VALID_EASE: Array[int] = [
	BACK_EASE_IN,
	BACK_EASE_OUT,
	BACK_EASE_IN_OUT,
	BACK_EASE_OUT_IN,
]

#endregion

#region Bezier Constants

const BEZIER_MIN_X1 := 0.0
const BEZIER_MAX_X1 := 1.0

const BEZIER_MIN_Y1 := -1.0
const BEZIER_MAX_Y1 := 2.0

const BEZIER_MIN_X2 := 0.0
const BEZIER_MAX_X2 := 1.0

const BEZIER_MIN_Y2 := -1.0
const BEZIER_MAX_Y2 := 2.0

#endregion

#region Blend Constants

const BLEND_MIN_WEIGHT := 0.0
const BLEND_MAX_WEIGHT := 1.0

#endregion

#region Elastic Constants

const ELASTIC_MIN_AMPLITUDE := 1.0
const ELASTIC_MAX_AMPLITUDE := 2.0

const ELASTIC_MIN_PERIOD := 0.15
const ELASTIC_MAX_PERIOD := 2.0

const ELASTIC_EASE_IN: int = Tween.EASE_IN
const ELASTIC_EASE_OUT: int = Tween.EASE_OUT
const ELASTIC_EASE_IN_OUT: int = Tween.EASE_IN_OUT
const ELASTIC_EASE_OUT_IN: int = Tween.EASE_OUT_IN
const ELASTIC_VALID_EASE: Array[int] = [
	ELASTIC_EASE_IN,
	ELASTIC_EASE_OUT,
	ELASTIC_EASE_IN_OUT,
	ELASTIC_EASE_OUT_IN,
]

#endregion

#region Linear Constants

const LINEAR_DEFAULT_FILL_START := true

const LINEAR_DEFAULT_FILL_END := true

#endregion

#region Power Constants

const POWER_MIN_EXPONENT := 1.0
const POWER_MAX_EXPONENT := 10.0

const POWER_EASE_IN: int = Tween.EASE_IN
const POWER_EASE_OUT: int = Tween.EASE_OUT
const POWER_EASE_IN_OUT: int = Tween.EASE_IN_OUT
const POWER_EASE_OUT_IN: int = Tween.EASE_OUT_IN
const POWER_VALID_EASE: Array[int] = [
	POWER_EASE_IN,
	POWER_EASE_OUT,
	POWER_EASE_IN_OUT,
	POWER_EASE_OUT_IN,
]

#endregion

#region Random Constants

const RANDOM_MIN_SEGMENTS := 1

const RANDOM_MIN_INTENSITY := 0.0
const RANDOM_MAX_INTENSITY := 4.0

#endregion

#region Steps Constants

const STEPS_MIN_SEGMENTS := 1

const STEPS_ROUND_CEIL := 0
const STEPS_ROUND_ROUND := 1
const STEPS_ROUND_FLOOR := 2
const STEPS_VALID_ROUND: Array[int] = [
	STEPS_ROUND_CEIL,
	STEPS_ROUND_ROUND,
	STEPS_ROUND_FLOOR,
]

#endregion

#region Tween Constants

const TWEEN_TRANS_LINEAR: int = Tween.TRANS_LINEAR
const TWEEN_TRANS_SINE: int = Tween.TRANS_SINE
const TWEEN_TRANS_QUINT: int = Tween.TRANS_QUINT
const TWEEN_TRANS_QUART: int = Tween.TRANS_QUART
const TWEEN_TRANS_QUAD: int = Tween.TRANS_QUAD
const TWEEN_TRANS_EXPO: int = Tween.TRANS_EXPO
const TWEEN_TRANS_ELASTIC: int = Tween.TRANS_ELASTIC
const TWEEN_TRANS_CUBIC: int = Tween.TRANS_CUBIC
const TWEEN_TRANS_CIRC: int = Tween.TRANS_CIRC
const TWEEN_TRANS_BOUNCE: int = Tween.TRANS_BOUNCE
const TWEEN_TRANS_BACK: int = Tween.TRANS_BACK
const TWEEN_TRANS_SPRING: int = Tween.TRANS_SPRING
const TWEEN_VALID_TRANS: Array[int] = [
	TWEEN_TRANS_LINEAR,
	TWEEN_TRANS_SINE,
	TWEEN_TRANS_QUINT,
	TWEEN_TRANS_QUART,
	TWEEN_TRANS_QUAD,
	TWEEN_TRANS_EXPO,
	TWEEN_TRANS_ELASTIC,
	TWEEN_TRANS_CUBIC,
	TWEEN_TRANS_CIRC,
	TWEEN_TRANS_BOUNCE,
	TWEEN_TRANS_BACK,
	TWEEN_TRANS_SPRING,
]

const TWEEN_EASE_IN: int = Tween.EASE_IN
const TWEEN_EASE_OUT: int = Tween.EASE_OUT
const TWEEN_EASE_IN_OUT: int = Tween.EASE_IN_OUT
const TWEEN_EASE_OUT_IN: int = Tween.EASE_OUT_IN
const TWEEN_VALID_EASE: Array[int] = [
	TWEEN_EASE_IN,
	TWEEN_EASE_OUT,
	TWEEN_EASE_IN_OUT,
	TWEEN_EASE_OUT_IN,
]

#endregion

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

@warning_ignore("shadowed_global_identifier")
static func create_back(
	overshoot: float,
	ease: int) -> EasingFunction:

	return preload("uid://o7d1esg038ev").create(
		overshoot,
		ease)

static func create_bezier(
	x1: float,
	y1: float,
	x2: float,
	y2: float) -> EasingFunction:

	return preload("uid://c8wv65atno0qs").create(
		x1,
		y1,
		x2,
		y2)

static func create_blend(
	easing1: EasingFunction,
	easing2: EasingFunction,
	weight: float) -> EasingFunction:

	return preload("uid://blk7xmmu7m40c").create(
		easing1,
		easing2,
		weight)

static func create_crossfade(
	easing1: EasingFunction,
	easing2: EasingFunction,
	weight_easing: EasingFunction) -> EasingFunction:

	return preload("uid://cobtn3stokvtv").create(
		easing1,
		easing2,
		weight_easing)

@warning_ignore("shadowed_global_identifier")
static func create_elastic(
	amplitude: float,
	period: float,
	ease: int) -> EasingFunction:

	return preload("uid://c1ae373tmsc3w").create(
		amplitude,
		period,
		ease)

static func create_linear(
	y_array: Array[float],
	fill_start := LINEAR_DEFAULT_FILL_START,
	fill_end := LINEAR_DEFAULT_FILL_END) -> EasingFunction:

	return preload("uid://bx8rfm8wow6ed").create(
		y_array,
		fill_start,
		fill_end)

@warning_ignore("shadowed_global_identifier")
static func create_power(
	exponent: float,
	ease: int) -> EasingFunction:

	return preload("uid://gqojl26qtp8w").create(
		exponent,
		ease)

static func create_random(
	segments: int,
	intensity: float,
	seed := 0) -> EasingFunction:

	return preload("uid://dhir3ahgo7h4l").create(
		segments,
		intensity,
		seed)

@warning_ignore("shadowed_global_identifier")
static func create_steps(
	segments: int,
	round: int) -> EasingFunction:

	return preload("uid://xtwrodyikev4").create(
		segments,
		round)

@warning_ignore("shadowed_global_identifier")
static func create_tween(
	trans: int,
	ease: int) -> EasingFunction:

	return preload("uid://dqeuaqv0c5c8g").create(
		trans,
		ease)

@abstract
func get_value(x: float) -> float

@abstract
func get_slope(x: float) -> float
