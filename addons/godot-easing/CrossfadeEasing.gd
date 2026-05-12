@tool
class_name CrossfadeEasing extends Easing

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

@export
var weight_easing: Easing:
	set = set_weight_easing,
	get = get_weight_easing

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

func set_weight_easing(value: Easing) -> void:
	if _weight_easing != value:
		if is_instance_valid(_weight_easing):
			_weight_easing.changed.disconnect(_on_easing_changed)
		_weight_easing = value
		if is_instance_valid(_weight_easing):
			_weight_easing.changed.connect(_on_easing_changed)
		_easing_dirty = true
		emit_changed()

func get_weight_easing() -> Easing:
	return _weight_easing

func create() -> EasingFunction:
	if _easing_dirty:
		if not is_instance_valid(_easing1):
			_AUTOLOAD_CLASS.print_error(&"BAD_EASING1")
			return
		if not is_instance_valid(_easing2):
			_AUTOLOAD_CLASS.print_error(&"BAD_EASING2")
			return
		if not is_instance_valid(_weight_easing):
			_AUTOLOAD_CLASS.print_error(&"BAD_WEIGHT_EASING")
			return
		_easing_dirty = false
		_easing = EasingFunction.create_crossfade(
			_easing1.create(),
			_easing2.create(),
			_weight_easing.create())
	return _easing

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS := preload("uid://cne0jqtfukl76")

var _easing: EasingFunction
var _easing_dirty := true
var _easing1: Easing
var _easing2: Easing
var _weight_easing: Easing

func _on_easing_changed() -> void:
	_easing_dirty = true
	emit_changed()
