class_name MMMenuManager
extends RefCounted

class MenuGodot:
	var popup_menu : PopupMenu

	func _init(pm : PopupMenu) -> void:
		popup_menu = pm

	func connect_id_pressed(callable : Callable) ->  void:
		if not popup_menu.id_pressed.is_connected(callable):
			popup_menu.id_pressed.connect(callable)

	func clear() -> void:
		popup_menu.clear(true)

	func add_item(label : String, id : int = -1, accel : Key = 0 as Key) -> void:
		accel = MMMenuManager.set_macos_accelerator(accel)
		popup_menu.add_item(label, id, accel)

	func add_icon_item(icon : Texture2D, label : String, id : int = -1, accel : Key = 0 as Key) -> void:
		accel = MMMenuManager.set_macos_accelerator(accel)
		popup_menu.add_icon_item(icon, label, id, accel)

	func add_check_item(label : String, id : int = -1, accel : Key = 0 as Key) -> void:
		accel = MMMenuManager.set_macos_accelerator(accel)
		popup_menu.add_check_item(label, id, accel)

	func add_radio_check_item(label : String, id : int = -1, accel : Key = 0 as Key) -> void:
		accel = MMMenuManager.set_macos_accelerator(accel)
		popup_menu.add_radio_check_item(label, id, accel)

	func add_separator() -> void:
		popup_menu.add_separator()
	
	func set_item_disabled(i : int, disabled : bool) -> void:
		popup_menu.set_item_disabled(popup_menu.get_item_index(i), disabled)
	
	func set_item_checked(i : int, checked : bool) -> void:
		popup_menu.set_item_checked(popup_menu.get_item_index(i), checked)
	
	func add_submenu(submenu_name : String) -> MenuGodot:
		var submenu : PopupMenu
		if popup_menu.has_node(submenu_name):
			submenu = popup_menu.get_node(submenu_name)
		else:
			submenu = PopupMenu.new()
			submenu.name = submenu_name
			popup_menu.add_child(submenu)
		popup_menu.add_submenu_node_item(submenu_name, submenu)
		return new(submenu)

class MenuBarGodot:
	var menu_bar : MenuBar

	func _init(mb : MenuBar, prefer_global_menu : bool) -> void:
		menu_bar = mb
		menu_bar.prefer_global_menu = prefer_global_menu

	func create_menus(menu_def : Array[Dictionary], object : Object) -> void:
		for md : Dictionary in menu_def:
			var menu_name : String = md.menu.split("/")[0]
			if not menu_bar.has_node(menu_name):
				var menu_button : PopupMenu = PopupMenu.new()
				menu_button.prefer_native_menu = false
				menu_button.title = menu_name
				menu_button.name = menu_name

				# macOS system menus
				if OS.get_name() == "macOS" and menu_bar.prefer_global_menu:
					match menu_name:
						"Windows":
							menu_button.system_menu_id = NativeMenu.WINDOW_MENU_ID
						"Help":
							menu_button.system_menu_id = NativeMenu.HELP_MENU_ID

				menu_bar.add_child(menu_button)
		for m : Node in menu_bar.get_children():
			if m is not PopupMenu:
				continue
			MMMenuManager.create_menu(
					menu_def, object, m.name+"/", MenuGodot.new(m))

static func create_menus(menu_def : Array[Dictionary], object : Object, menu_bar : MenuBarGodot) -> void:
	menu_bar.create_menus(menu_def, object)

static func create_menu(menu_def : Array[Dictionary], object : Object, menu_name : String, menu : MenuGodot) -> MenuGodot:
	var mode : String = ""
	if object.has_method("get_current_mode"):
		mode = object.get_current_mode()
	var submenus : Dictionary = {}
	var menu_name_length : int = menu_name.length()
	menu.clear()
	menu.connect_id_pressed(on_menu_id_pressed.bind(menu_def, object))
	var last_is_separator : bool = false
	for i in menu_def.size():
		if menu_def[i].has("not_in_ports") and menu_def[i].not_in_ports.find(OS.get_name()) != -1:
			continue
		if menu_def[i].has("standalone_only") and menu_def[i].standalone_only and Engine.is_editor_hint():
			continue
		if menu_def[i].has("editor_only") and menu_def[i].editor_only and !Engine.is_editor_hint():
			continue
		if menu_def[i].has("mode") and menu_def[i].mode != mode:
			continue
		if not menu_def[i].menu.begins_with(menu_name):
			continue
		var menu_item_name : String = menu_def[i].menu.right(-menu_name_length)
		var is_separator : bool = false
		if menu_item_name.find("/") != -1:
			var submenu_name : String = menu_item_name.split("/")[0]
			if ! submenus.has(submenu_name):
				var submenu : MenuGodot = menu.add_submenu(submenu_name)
				create_menu(menu_def, object, menu_name+submenu_name+"/", submenu)
				submenus[submenu_name] = submenu
		elif menu_def[i].has("submenu"):
			#var submenu_name = "submenu_"+menu_def[i].submenu
			var submenu_function = "create_menu_"+menu_def[i].submenu
			#TODO: submenu must be created here
			var submenu : MenuGodot = menu.add_submenu(menu_item_name)
			if object.has_method(submenu_function):
				object.call(submenu_function, submenu)
			else:
				create_menu(menu_def, object, menu_def[i].submenu, submenu)
		elif menu_item_name == "" or menu_item_name == "-":
			if !last_is_separator:
				menu.add_separator()
			is_separator = true
		else:
			var shortcut = 0
			if menu_def[i].has("shortcut"):
				for s in menu_def[i].shortcut.split("+"):
					if s == "Alt":
						shortcut |= KEY_MASK_ALT
					elif s == "Control":
						shortcut |= KEY_MASK_META if OS.get_name() == "macOS" else KEY_MASK_CTRL
					elif s == "Shift":
						shortcut |= KEY_MASK_SHIFT
					else:
						shortcut |= OS.find_keycode_from_string(s)
			if menu_def[i].has("toggle") and menu_def[i].toggle:
				menu.add_check_item(menu_item_name, i, shortcut)
			else:
				menu.add_item(menu_item_name, i, shortcut)
		last_is_separator = is_separator
	if last_is_separator:
		menu.remove_item(menu.get_item_count() - 1)
	on_menu_about_to_show(menu_def, object, menu_name, menu)
	return menu

static func on_menu_id_pressed(id : int, menu_def : Array[Dictionary], object : Object) -> void:
	if menu_def[id].has("command"):
		var command : String = menu_def[id].command
		if object.has_method(command):
			var parameters = []
			if menu_def[id].has("command_parameter"):
				parameters.append(menu_def[id].command_parameter)
			if menu_def[id].has("toggle") and menu_def[id].toggle:
				parameters.append(!object.callv(command, parameters))
			object.callv(command, parameters)

static func on_menu_about_to_show(menu_def : Array[Dictionary], object : Object,
		menu_name : String, menu : MenuGodot) -> void:
	var mode : String = ""
	if object.has_method("get_current_mode"):
		mode = object.get_current_mode()
	var name_length : int = menu_name.length()
	for i in menu_def.size():
		if menu_def[i].menu.left(name_length) != menu_name:
			continue
		if menu_def[i].has("submenu"):
			pass
		elif menu_def[i].has("command"):
			var command = menu_def[i].command+"_is_disabled"
			var is_disabled : bool = false
			if menu_def[i].has("mode"):
				is_disabled = menu_def[i].mode != mode
			if object.has_method(command):
				is_disabled = is_disabled or object.call(command)
			menu.set_item_disabled(i, is_disabled)
			if menu_def[i].has("toggle") and menu_def[i].toggle:
				command = menu_def[i].command
				var parameters: Array = []
				if menu_def[i].has("command_parameter"):
					parameters.append(menu_def[i].command_parameter)
				if object.has_method(command):
					menu.set_item_checked(i, object.callv(command, parameters))

static func set_macos_accelerator(accel : Key) -> Key:
	if accel & KEY_MASK_CTRL and OS.get_name() == "macOS":
		accel = ((accel & ~KEY_MASK_CTRL) | KEY_MASK_META) as Key
	return accel
