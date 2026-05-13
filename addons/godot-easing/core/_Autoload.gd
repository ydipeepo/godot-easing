extends Node

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

static func has_current() -> bool:
	return _current != null

static func get_current() -> Node:
	assert(_current != null)
	return _current

static func get_message_v(message_name: StringName, message_args: Array) -> String:
	var message: String
	if _translation_domain == null:
		message = message_name
	else:
		message = _translation_domain.translate(message_name)
		if not message_args.is_empty():
			message = message.format(message_args)
	return message

static func get_message(message_name: StringName, ...message_args: Array) -> String:
	return get_message_v(message_name, message_args)

static func print_error(message_name: StringName, ...message_args: Array) -> void:
	if has_current() and not get_current().get_suppress_error_message():
		push_error(get_message_v(message_name, message_args))

static func print_warning(message_name: StringName, ...message_args: Array) -> void:
	if has_current() and not get_current().get_suppress_warning_message():
		push_warning(get_message_v(message_name, message_args))

func get_suppress_error_message() -> bool:
	return _suppress_error_message

func get_suppress_warning_message() -> bool:
	return _suppress_warning_message

#-------------------------------------------------------------------------------

static var _current: Node
static var _translation_domain := _get_translation_domain()
var _suppress_warning_message: bool
var _suppress_error_message: bool

static func _get_translation_domain() -> TranslationDomain:
	const TRANSLATIONS: Array[Translation] = [
		preload("uid://dghoja0015421"),
		preload("uid://bm0xmuvonlhcv"),
	]

	var translation_domain := TranslationDomain.new()
	for translation: Translation in TRANSLATIONS:
		translation_domain.add_translation(translation)
	return translation_domain

func _enter_tree() -> void:
	_current = self

	_suppress_warning_message = ProjectSettings.get_setting("godot_ease/debug/suppress_warning_message", false)
	_suppress_error_message = ProjectSettings.get_setting("godot_ease/debug/suppress_error_message", false)

func _exit_tree() -> void:
	_current = null
