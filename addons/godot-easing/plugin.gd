@tool
extends EditorPlugin

#-------------------------------------------------------------------------------

const _EASING_INSPECTOR_PLUGIN_CLASS := preload("uid://bd3yl37s81w3r")

var _easing_inspector_plugin: _EASING_INSPECTOR_PLUGIN_CLASS

static func _add_setting(
	key: String,
	default_value: Variant,
	property_hint := PROPERTY_HINT_NONE,
	property_hint_string := "") -> void:

	if not ProjectSettings.has_setting(key):
		var property_info := {
			&"name": key,
			&"type": typeof(default_value),
			&"hint": property_hint,
			&"hint_string": property_hint_string,
		}

		ProjectSettings.set_setting(key, default_value)
		ProjectSettings.add_property_info(property_info)
		ProjectSettings.set_initial_value(key, default_value)
		ProjectSettings.set_as_basic(key, true)

func _get_plugin_name() -> String:
	return "Godot Ease"

func _enable_plugin() -> void:
	var autoload_path := ResourceUID.ensure_path("uid://cne0jqtfukl76")
	add_autoload_singleton("_EaseAutoload", autoload_path)

func _disable_plugin() -> void:
	remove_autoload_singleton("_EaseAutoload")

func _enter_tree() -> void:
	_easing_inspector_plugin = _EASING_INSPECTOR_PLUGIN_CLASS.new()

	_add_setting("godot_easing/debug/suppress_warning_message", false)
	_add_setting("godot_easing/debug/suppress_error_message", false)

	add_inspector_plugin(_easing_inspector_plugin)

func _exit_tree() -> void:
	remove_inspector_plugin(_easing_inspector_plugin)

	ProjectSettings.clear("godot_easing/debug/suppress_warning_message")
	ProjectSettings.clear("godot_easing/debug/suppress_error_message")

	_easing_inspector_plugin = null
