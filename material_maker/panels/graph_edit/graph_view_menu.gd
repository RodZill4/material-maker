extends PanelContainer

const SETTING_GRAPH_MINIMAP : String = "graph_minimap"
const SETTING_GRAPH_GRID_VISIBILITY : String = "graph_grid_visibility"
const SETTING_GRAPH_GRID_SIZE : String = "graph_grid_size"
const SETTING_GRAPH_GRID_SNAPPING : String = "graph_grid_snapping"
const SETTING_GRAPH_LINE_OFFSET : String = "graph_line_offset"
const SETTING_GRAPH_LINE_CURVATURE : String = "graph_line_curvature"
const SETTING_GRAPH_LINE_THICKNESS : String = "graph_line_thickness"
const SETTING_GRAPH_LINE_STYLE : String = "graph_line_style"

enum ConnectionStyle {
	DIRECT,
	BEZIER,
	ROUNDED,
	MANHATTAN,
	DIAGONAL,
}

func _ready() -> void:
	if mm_globals.has_config(SETTING_GRAPH_MINIMAP):
		%Minimap.button_pressed = mm_globals.get_config(SETTING_GRAPH_MINIMAP)

	if mm_globals.has_config(SETTING_GRAPH_GRID_VISIBILITY):
		%GridVisibility.button_pressed = mm_globals.get_config(SETTING_GRAPH_GRID_VISIBILITY)

	if mm_globals.has_config(SETTING_GRAPH_GRID_SIZE):
		%GridSize.set_value(mm_globals.get_config(SETTING_GRAPH_GRID_SIZE))

	if mm_globals.has_config(SETTING_GRAPH_GRID_SNAPPING):
		%GridSnapping.button_pressed = mm_globals.get_config(SETTING_GRAPH_GRID_SNAPPING)
	
	if mm_globals.has_config(SETTING_GRAPH_LINE_CURVATURE):
		%LineCurvature.value = mm_globals.get_config(SETTING_GRAPH_LINE_CURVATURE)
	
	if mm_globals.has_config(SETTING_GRAPH_LINE_THICKNESS):
		%LineThickness.value = mm_globals.get_config(SETTING_GRAPH_LINE_THICKNESS)

	var line_style_buttons : Array[Button] = [
		%DirectConnection,
		%BezierConnection,
		%RoundedConnection,
		%ManhattanConnection,
		%DiagonalConnection,
	]

	if mm_globals.has_config(SETTING_GRAPH_LINE_STYLE):
		line_style_buttons[mm_globals.get_config(
				SETTING_GRAPH_LINE_STYLE)].button_pressed = true

	%Projects.tab_changed.connect(update_view_settings)

	await get_tree().process_frame
	update_view_settings()

func _on_v_box_container_minimum_size_changed() -> void:
	size = Vector2.ZERO

func set_curvature_slot_enabled(enabled : bool = true,
		label : String = "Curvature", tooltip : String = "curvature") -> void:
	%Curvature.visible = enabled
	%CurvatureLabel.text = label
	%LineCurvature.tooltip_text = "Connection lines %s" % tooltip

func _on_grid_visibility_toggled(toggled_on : bool) -> void:
	mm_globals.set_config(SETTING_GRAPH_GRID_VISIBILITY, toggled_on)
	update_view_settings()

func _on_grid_snapping_toggled(toggled_on : bool) -> void:
	mm_globals.set_config(SETTING_GRAPH_GRID_SNAPPING, toggled_on)
	update_view_settings()

func _on_minimap_toggled(toggled_on : bool) -> void:
	mm_globals.set_config(SETTING_GRAPH_MINIMAP, toggled_on)
	update_view_settings()

func _on_grid_size_value_changed(value : Variant) -> void:
	mm_globals.set_config(SETTING_GRAPH_GRID_SIZE, value)
	update_view_settings()

func _on_line_curvature_value_changed(value : Variant) -> void:
	mm_globals.set_config(SETTING_GRAPH_LINE_CURVATURE, value)
	update_view_settings()

func _on_line_offset_value_changed(value : Variant) -> void:
	mm_globals.set_config(SETTING_GRAPH_LINE_OFFSET, value)
	update_view_settings()

func _on_line_thickness_value_changed(value : Variant) -> void:
	mm_globals.set_config(SETTING_GRAPH_LINE_THICKNESS, value)
	update_view_settings()

func _on_bezier_connection_toggled(_toggled_on : bool) -> void:
	set_curvature_slot_enabled(true)
	mm_globals.set_config(SETTING_GRAPH_LINE_STYLE,ConnectionStyle.BEZIER)
	update_view_settings()

func _on_rounded_connection_toggled(toggled_on : bool) -> void:
	var tooltip : String = "corner radius" if toggled_on else "curvature"
	set_curvature_slot_enabled(true, "Corner", tooltip)
	mm_globals.set_config(SETTING_GRAPH_LINE_STYLE, ConnectionStyle.ROUNDED)
	update_view_settings()

func _on_manhattan_connection_toggled(_toggled_on : bool) -> void:
	set_curvature_slot_enabled(false)
	mm_globals.set_config(SETTING_GRAPH_LINE_STYLE, ConnectionStyle.MANHATTAN)
	update_view_settings()

func _on_diagonal_connection_toggled(_toggled_on : bool) -> void:
	set_curvature_slot_enabled(false)
	mm_globals.set_config(SETTING_GRAPH_LINE_STYLE, ConnectionStyle.DIAGONAL)
	update_view_settings()

func _on_direct_connection_toggled(_toggled_on : bool) -> void:
	set_curvature_slot_enabled(false)
	mm_globals.set_config(SETTING_GRAPH_LINE_STYLE, ConnectionStyle.DIRECT)
	update_view_settings()

func update_view_settings(_arg_ignore : Variant = null) -> void:
	
	for n in %Projects.get_children():
		var graph : MMGraphEdit = null
		if n is MMGraphEdit:
			graph = n
		elif n.has_method("get_graph_edit"):
			graph = n.get_graph_edit()
		else:
			continue
		graph.minimap_enabled = %Minimap.button_pressed
		graph.show_grid = %GridVisibility.button_pressed
		graph.snapping_distance = %GridSize.get_value()
		graph.snapping_enabled = %GridSnapping.button_pressed
		graph.connection_lines_curvature = %LineCurvature.value
		graph.connection_lines_thickness = %LineThickness.value
		graph.connection_lines_offset = maxf(0.0, %LineOffset.value)

		if %DirectConnection.button_pressed:
			graph.connection_line_style = ConnectionStyle.DIRECT
		elif %BezierConnection.button_pressed:
			graph.connection_line_style = ConnectionStyle.BEZIER
		elif %RoundedConnection.button_pressed:
			graph.connection_line_style = ConnectionStyle.ROUNDED
		elif %ManhattanConnection.button_pressed:
			graph.connection_line_style = ConnectionStyle.MANHATTAN
		elif %DiagonalConnection.button_pressed:
			graph.connection_line_style = ConnectionStyle.DIAGONAL

		# force minimap to redraw immediately after style change
		if %Minimap.button_pressed:
			graph.minimap_enabled = !graph.minimap_enabled
			graph.minimap_enabled = !graph.minimap_enabled
