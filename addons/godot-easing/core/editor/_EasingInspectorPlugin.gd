extends EditorInspectorPlugin

#-------------------------------------------------------------------------------

const _AUTOLOAD_CLASS = preload("uid://cne0jqtfukl76")
const _EASING_PREVIEW_CLASS := preload("uid://du7u1ikjilfpb")
const _SPACING := 4.0

func _create_easing_preview(easing: Easing) -> _EASING_PREVIEW_CLASS:
	var easing_preview: _EASING_PREVIEW_CLASS
	var easing_class: Script = easing.get_script()
	match easing_class:
		BackEasing:
			easing_preview = preload("uid://cyjyvhh5o6exi").new()
			easing_preview.set_resource(easing)
		BezierEasing:
			easing_preview = preload("uid://cbr42xe6gv25a").new()
			easing_preview.set_resource(easing)
		BlendEasing:
			easing_preview = preload("uid://bbtdmfeiace1t").new()
			easing_preview.set_resource(easing)
		CrossfadeEasing:
			easing_preview = preload("uid://bhtipkpdry6d3").new()
			easing_preview.set_resource(easing)
		ElasticEasing:
			easing_preview = preload("uid://b5abrc0c7fmqq").new()
			easing_preview.set_resource(easing)
		LinearEasing:
			easing_preview = preload("uid://dwravkluiqpon").new()
			easing_preview.set_resource(easing)
		PowerEasing:
			easing_preview = preload("uid://d00uupbqcvmdn").new()
			easing_preview.set_resource(easing)
		RandomEasing:
			easing_preview = preload("uid://carw6gc4r5fda").new()
			easing_preview.set_resource(easing)
		StepsEasing:
			easing_preview = preload("uid://22fphvrrkr2n").new()
			easing_preview.set_resource(easing)
		TweenEasing:
			easing_preview = preload("uid://ngiqs32i0rv4").new()
			easing_preview.set_resource(easing)
	return easing_preview

func _can_handle(object: Object) -> bool:
	return object is Easing

func _parse_begin(object: Object) -> void:
	var easing_preview := _create_easing_preview(object)
	if is_instance_valid(easing_preview):
		var base_control := EditorInterface.get_base_control()

		var play_button := Button.new()
		play_button.tooltip_text = _AUTOLOAD_CLASS.get_message(&"EASING_PREVIEW_PLAY_CURVE")
		play_button.icon = base_control.get_theme_icon(&"Play", &"EditorIcons")
		play_button.pressed.connect(easing_preview.play)

		var toolbar := HFlowContainer.new()
		toolbar.add_child(play_button)

		var bottom_space := Control.new()
		bottom_space.custom_minimum_size = Vector2(0, EditorInterface.get_editor_scale() * _SPACING)

		var container := VBoxContainer.new()
		container.mouse_filter = Control.MOUSE_FILTER_STOP
		container.add_child(toolbar)
		container.add_child(easing_preview)
		container.add_child(bottom_space)

		easing_preview.playable_changed.connect(func (playable: bool) -> void:
			play_button.disabled = not playable)

		add_custom_control(container)
