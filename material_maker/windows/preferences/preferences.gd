extends Window

var config : ConfigFile

signal config_changed()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		queue_free()

func edit_preferences(c : ConfigFile) -> void:
	config = c
	var main_window = mm_globals.main_window
	main_window.add_dialog(self)
	config_changed.connect(main_window.on_config_changed)
	content_scale_factor = mm_globals.ui_scale_factor()
	update_controls(self)
	size *= content_scale_factor
	hide()
	popup_centered(size)

func update_controls(p : Node) -> void:
	for c in p.get_children():
		if c.has_method("init_from_config"):
			c.init_from_config(config)
		update_controls(c)

func update_config(p : Node) -> void:
	for c in p.get_children():
		if c.has_method("update_config"):
			c.update_config(config)
		update_config(c)

func _on_Apply_pressed() -> void:
	update_config(self)
	emit_signal("config_changed")

func _on_OK_pressed() -> void:
	update_config(self)
	emit_signal("config_changed")
	queue_free()

func _on_Cancel_pressed() -> void:
	queue_free()

func _on_InstallLanguage_pressed() -> void:
	var dialog : FileDialog = load("res://material_maker/windows/file_dialog/file_dialog.tscn").instantiate()
	dialog.min_size = Vector2(500, 500)
	dialog.access = FileDialog.ACCESS_FILESYSTEM
	dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	dialog.add_filter("*.po,*.position,*.csv;Translation file")
	var files : Array = await dialog.select_files()
	if files.size() > 0:
		var locale : Locale = Locale.new()
		locale.install_translation(files[0])
		update_language_list()

func update_language_list() -> void:
	%Language.init_from_locales()
	%Language.init_from_config(config)

func _on_DownloadLanguage_pressed() -> void:
	%DownloadLanguage.disabled = true
	var download_popup : Popup = load("res://material_maker/windows/preferences/language_download.tscn").instantiate()
	mm_globals.main_window.add_child(download_popup)
	download_popup.tree_exited.connect(_load_language_items)
	download_popup.tree_exited.connect(func() -> void: %DownloadLanguage.disabled = false)

func _load_language_items() -> void:
	var locale = Locale.new()
	locale.read_translations()
	update_language_list()

func _on_ready() -> void:
	_load_language_items()
	%WinTabletDriver.visible = OS.get_name() == "Windows"
	%WinTabletDriverSpacer.visible = OS.get_name() == "Windows"
	%GuiPreferGloablMenu.visible = OS.get_name() == "macOS"
