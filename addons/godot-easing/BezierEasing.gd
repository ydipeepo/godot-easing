@tool
class_name BezierEasing extends Easing

#-------------------------------------------------------------------------------
#	CONSTANTS
#-------------------------------------------------------------------------------

const MIN_X1 := EasingFunction.BEZIER_MIN_X1
const MAX_X1 := EasingFunction.BEZIER_MAX_X1
const X1_STEP := 1e-3
const DEFAULT_X1 := 0.7

const MIN_Y1 := EasingFunction.BEZIER_MIN_Y1
const MAX_Y1 := EasingFunction.BEZIER_MAX_Y1
const Y1_STEP := 1e-3
const DEFAULT_Y1 := 0.1

const MIN_X2 := EasingFunction.BEZIER_MIN_X2
const MAX_X2 := EasingFunction.BEZIER_MAX_X2
const X2_STEP := 1e-3
const DEFAULT_X2 := 0.5

const MIN_Y2 := EasingFunction.BEZIER_MIN_Y2
const MAX_Y2 := EasingFunction.BEZIER_MAX_Y2
const Y2_STEP := 1e-3
const DEFAULT_Y2 := 0.9

#-------------------------------------------------------------------------------
#	PROPERTIES
#-------------------------------------------------------------------------------

@export_range(
	MIN_X1,
	MAX_X1,
	X1_STEP,
	"suffix:units")
var x1 := DEFAULT_X1:
	set = set_x1,
	get = get_x1

@export_range(
	MIN_Y1,
	MAX_Y1,
	Y1_STEP,
	"suffix:units")
var y1 := DEFAULT_Y1:
	set = set_y1,
	get = get_y1

@export_range(
	MIN_X2,
	MAX_X2,
	X2_STEP,
	"suffix:units")
var x2 := DEFAULT_X2:
	set = set_x2,
	get = get_x2

@export_range(
	MIN_Y2,
	MAX_Y2,
	Y2_STEP,
	"suffix:units")
var y2 := DEFAULT_Y2:
	set = set_y2,
	get = get_y2

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func set_x1(value: float) -> void:
	if value < MIN_X1 or MAX_X1 < value:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_X1",
			value,
			MIN_X1,
			MAX_X1)
		value = clampf(value, MIN_X1, MAX_X1)

	if _x1 != value:
		_x1 = value
		_easing_dirty = true
		emit_changed()

func get_x1() -> float:
	return _x1

func set_y1(value: float) -> void:
	if value < MIN_Y1 or MAX_Y1 < value:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_Y1",
			value,
			MIN_Y1,
			MAX_Y1)
		value = clampf(value, MIN_Y1, MAX_Y1)

	if _y1 != value:
		_y1 = value
		_easing_dirty = true
		emit_changed()

func get_y1() -> float:
	return _y1

func set_x2(value: float) -> void:
	if value < MIN_X2 or MAX_X2 < value:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_X2",
			value,
			MIN_X2,
			MAX_X2)
		value = clampf(value, MIN_X2, MAX_X2)

	if _x2 != value:
		_x2 = value
		_easing_dirty = true
		emit_changed()

func get_x2() -> float:
	return _x2

func set_y2(value: float) -> void:
	if value < MIN_Y2 or MAX_Y2 < value:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_Y2",
			value,
			MIN_Y2,
			MAX_Y2)
		value = clampf(value, MIN_Y2, MAX_Y2)

	if _y2 != value:
		_y2 = value
		_easing_dirty = true
		emit_changed()

func get_y2() -> float:
	return _y2

func create() -> EasingFunction:
	if _easing_dirty:
		_easing_dirty = false
		_easing = EasingFunction.create_bezier(
			_x1,
			_y1,
			_x2,
			_y2)
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _x1 := DEFAULT_X1
var _y1 := DEFAULT_Y1
var _x2 := DEFAULT_X2
var _y2 := DEFAULT_Y2
