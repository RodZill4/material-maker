extends MMGraphNodeBase

func _ready():
	super._ready()
	update_node()

func update_node() -> void:
	close_button.visible = mm_globals.get_config(
			MMGraphNodeGeneric.SETTINGS_NODE_CLOSE_BUTTON)

func set_generator(g : MMGenBase) -> void:
	super.set_generator(g)
	update_node()

func update_node() -> void:
	var slot_color : Color = mm_io_types.types["rgba"].color
	var slot_type : int = mm_io_types.types["rgba"].slot_type
	set_slot(0, true, slot_type, slot_color, false, slot_type, slot_color)

func _draw_port(_slot_index : int, pos : Vector2i, _left : bool, color : Color) -> void:
	draw_texture(MMGraphNodeBase.port_tex, pos - Vector2i(5, 5), color)

func _on_Button_pressed() -> void:
	#print("debug")
	var src : MMGenBase.OutputPort = generator.get_source(0)
	if src != null:
		var context : MMGenContext = MMGenContext.new()
		var source : MMGenBase.ShaderCode = src.generator.get_shader_code("UV", src.output_index, context)
		var popup : Window = preload("res://material_maker/nodes/debug/debug_popup.tscn").instantiate()
		get_parent().add_child(popup)
		popup.show_code(source)
