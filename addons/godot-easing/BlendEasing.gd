@tool
class_name BlendEasing extends Easing

#-------------------------------------------------------------------------------
#	CONSTANTS
#-------------------------------------------------------------------------------

const MIN_WEIGHT := EasingFunction.BLEND_MIN_WEIGHT
const MAX_WEIGHT := EasingFunction.BLEND_MAX_WEIGHT
const WEIGHT_STEP := 1e-2
const DEFAULT_WEIGHT := 0.5

#-------------------------------------------------------------------------------
#	PROPERTIES
#-------------------------------------------------------------------------------

@export
var easing1: Easing:
	set = set_easing1,
	get = get_easing1

@export
var easing2: Easing:
	set = set_easing2,
	get = get_easing2

@export_range(
	MIN_WEIGHT,
	MAX_WEIGHT,
	WEIGHT_STEP)
var weight := DEFAULT_WEIGHT:
	set = set_weight,
	get = get_weight

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func set_easing1(value: Easing) -> void:
	if _easing1 != value:
		if is_instance_valid(_easing1):
			_easing1.changed.disconnect(_on_easing_changed)
		_easing1 = value
		if is_instance_valid(_easing1):
			_easing1.changed.connect(_on_easing_changed)
		_easing_dirty = true
		emit_changed()

func get_easing1() -> Easing:
	return _easing1

func set_easing2(value: Easing) -> void:
	if _easing2 != value:
		if is_instance_valid(_easing2):
			_easing2.changed.disconnect(_on_easing_changed)
		_easing2 = value
		if is_instance_valid(_easing2):
			_easing2.changed.connect(_on_easing_changed)
		_easing_dirty = true
		emit_changed()

func get_easing2() -> Easing:
	return _easing2

func set_weight(value: float) -> void:
	if value < MIN_WEIGHT or MAX_WEIGHT < value:
		_AUTOLOAD_CLASS.print_warning(
			&"BAD_WEIGHT",
			value,
			MIN_WEIGHT,
			MAX_WEIGHT)
		value = clampf(value, MIN_WEIGHT, MAX_WEIGHT)

	if _weight != value:
		_weight = value
		_easing_dirty = true
		emit_changed()

func get_weight() -> float:
	return _weight

func create() -> EasingFunction:
	if _easing_dirty:
		if not is_instance_valid(_easing1):
			_AUTOLOAD_CLASS.print_error(&"BAD_EASING1")
			return
		if not is_instance_valid(_easing2):
			_AUTOLOAD_CLASS.print_error(&"BAD_EASING2")
			return
		_easing_dirty = false
		_easing = EasingFunction.create_blend(
			_easing1.create(),
			_easing2.create(),
			_weight)
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _easing1: Easing
var _easing2: Easing
var _weight := DEFAULT_WEIGHT

func _on_easing_changed() -> void:
	_easing_dirty = true
	emit_changed()
