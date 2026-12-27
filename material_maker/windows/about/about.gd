extends Window

@onready var application_name_label = $HBoxContainer/VBoxContainer/HBoxContainer3/VBoxContainer/ApplicationName
@onready var authors_grid = $HBoxContainer/VBoxContainer/VBoxContainer/Authors/List
@onready var patrons_list = $HBoxContainer/VBoxContainer/VBoxContainer/Donors/VBoxContainer/Patrons

const CONTRIBUTORS = [
	{ icon="res://material_maker/icons/godot_logo.svg", contribution="99% of Material Maker's code is the awesome Godot Engine GODOT_VERSION", url="https://godotengine.org/" },
	{ name="Rodolphe Suescun", contribution="Lead developer", url="https://github.com/RodZill4/material-maker/commits/master/?author=RodZill4" },
	{ name="williamchange", contribution="General UI improvements and additions(layout presets, custom theme, connection styles etc.), graph performance optimizations, shader/utility nodes(including aperture, segment displays, japanese glyphs etc.) and various bug fixes", url="https://github.com/RodZill4/material-maker/commits/master/?author=williamchange" },
	{ name="Jowan-Spooner", contribution="UI redesign", url="https://github.com/RodZill4/material-maker/commits/master/?author=Jowan-Spooner" },
	{ name="NotArme", contribution="Many improvements and bug fixes", url="https://github.com/RodZill4/material-maker/commits/master/?author=NotArme" },
	{ name="Thibaud Goiffon", contribution="Website design", url="https://github.com/gtibo" },
	{ name="Kasper Arnklit Frandsen", contribution="Several nodes (including Auto Tones, Mask to SDF, Normal Blend and many Bricks nodes) and node updates, and very nice video tutorials", url="https://github.com/RodZill4/material-maker/commits/master/?author=Arnklit" },
	{ name="Hugo Locurcio", contribution="Lots of contributions, mostly related to rendering and user interface", url="https://github.com/RodZill4/material-maker/commits/master/?author=Calinou" },
	{ name="Theaninova", contribution="Spiral Gradient node, many SDF nodes", url="https://github.com/RodZill4/material-maker/commits/master/?author=Theaninova" },
	{ name="Roujel Williams", contribution="Curvature, Ambient Occlusion and Thickness maps generation", url="https://github.com/RodZill4/material-maker/commits/master/?author=SIsilicon" },
	{ name="wojtekpil", contribution="Multiwarp, HBAO and Denoiser nodes as well as fixes in baker tools", url="https://github.com/RodZill4/material-maker/commits/master/?author=wojtekpil" },
	{ name="GoldenThumbs", contribution="Wavefront (OBJ) model loader", url="https://github.com/RodZill4/material-maker/commits/master/?author=GoldenThumbs" },
	{ name="Bonbonmiel", contribution="Many user interface improvements (in Nodes popup, 3D preview...)", url="https://github.com/mieldepoche" },
	{ name="myaaaaaaaaa", contribution="Many improvements and bug fixes including better and faster connection loop detection, nicer file format for shader nodes, as well as colorspace nodes", url="https://github.com/RodZill4/material-maker/commits/master/?author=myaaaaaaaaa" },
	{ name="Donald Mull Jr.", contribution="Export for Unity HDRP", url="https://github.com/RodZill4/material-maker/commits/master/?author=luggage66" },
	{ name="Metin ÇETİN", contribution="Add node popup menu", url="https://github.com/RodZill4/material-maker/commits/master/?author=metincetin" },
	{ name="Jack Perkins", contribution="User interface improvements", url="https://github.com/RodZill4/material-maker/commits/master/?author=jackaperkins" },
	{ name="Paulo Falcao", contribution="Preview for v4v4 input/outputs, Temporal Anti Aliasing and lots of ideas/feedback for SDF nodes", url="https://github.com/RodZill4/material-maker/commits/master/?author=paulofalcao" },
	{ name="Jesse Dubay", contribution="3D preview and user interface improvements, Colormap node", url="https://github.com/RodZill4/material-maker/commits/master/?author=vreon" },
	{ name="escargot-sans-gluten", contribution="3D preview and user interface improvements", url="https://github.com/RodZill4/material-maker/commits/master/?author=escargot-sans-gluten" },
	{ name="Tarox", contribution="Material Maker icon and lots of very useful feedback", url="https://x.com/pavel_oliva" },
	{ name="Easynam", contribution="Propagate Changes function in subgraph nodes", url="https://github.com/RodZill4/material-maker/commits/master/?author=easynam" },
	{ name="Zhibade", contribution="Auto size new comment nodes to current selection", url="https://github.com/RodZill4/material-maker/commits/master/?author=Zhibade" },
	{ name="paddy-exe", contribution="New modes in the Blend node", url="https://github.com/RodZill4/material-maker/commits/master/?author=paddy-exe" },
	{ name="Variable", contribution="UI fixes", url="https://github.com/RodZill4/material-maker/commits/master/?author=Variable-ind" },
	{ name="jeremybeier", contribution="Unity export fixes", url="https://github.com/RodZill4/material-maker/commits/master/?author=jeremybeier" },
	{ name="Caroline Tilly", contribution="Steam trailer production and music for all showreels", url="https://tilcamusic.com/" },
	{ name="Margot Rindone", contribution="Steam achievements icons", url="https://www.artstation.com/margot_rindone" },
	{ name="Maybe you?", contribution="If I forgot anyone here, or if you wish to contribute to this project, please don't hesitate to join our Discord channel and/or contact me directly", url="https://discord.gg/PF5V3mFwFM" },
]

const PATRONS = [
	"Ian Genskowsky Chang",
	"Calinou",
	"Jose Ivan Lopez Romo",
	"rustweaver",
	"Thomas Schmall",
	"ww123td",
	"Twerknificent",
	"Florian Bruehl",
	"fisj",
	"3ookeeper",
	"Botan dragneel",
	"Gerard Laan",
	"FKM",
	"doomy",
	"ArthurTheEagle"
]

const PATRONS2 = [
	"Andres Hernandez",
	"Valerian Bedin",
	"AdamRatai",
	"Robert Dodd",
	"Edward Herbert",
	"Ryan Roden-Corrent",
	"LitmusZest",
	"Interstice ",
	"Harken",
	"Valerio Marty",
	"Mad Processor",
	"Cam Kilgore",
	"MrDG",
	"Ap",
	"Trevor",
	"Mikael Nordenberg",
	"Montey",
	"Miouyouyou ",
	"Preclude Interactive",
	"思羽陳",
	"Schrottkatze",
	"nargacu83",
	"Nick",
	"Andreas Ratchev",
	"Micha Grandel",
	"realkotob",
	"Mischa",
	"Deniz Ãndan",
	"Yumemocchi",
	"Shikher Pandey",
	"Mark",
	"The5",
	"Zee Gomez",
	"Richard Nespithal",
	"Giuseppe Modarelli",
	"Microplastics Farmer",
	"A critter in flux",
	"Green Bean",
	"Shanxxx Official",
	"Leon Krykhtin",
	"Lusia Shinra",
	"Tom Wor",
	"TATboy"
]

func _ready() -> void:
	content_scale_factor = mm_globals.ui_scale_factor()
	min_size = size * content_scale_factor
	if Engine.is_editor_hint():
		application_name_label.text = "Material Maker"
	else:
		application_name_label.text = ProjectSettings.get_setting("application/config/name")+" v"+ProjectSettings.get_setting("application/config/actual_release")

	if mm_steam.steam_api == null:
		$HBoxContainer/MarginContainer/SocialNetworks/ItchIo.visible = true
		$HBoxContainer/MarginContainer/SocialNetworks/Patreon.visible = true

	# Contributors list
	var label : Label
	for c in CONTRIBUTORS:
		var name_control : Control
		if c.has("name"):
			label = Label.new()
			label.add_theme_font_override("font",
					preload("res://material_maker/theme/font_rubik/Rubik-416.ttf"))
			label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
			label.text = c.name
			label.size_flags_horizontal = Control.SIZE_SHRINK_END
			name_control = label
		elif c.has("icon"):
			var icon : TextureRect = TextureRect.new()
			icon.expand_mode = TextureRect.EXPAND_FIT_HEIGHT_PROPORTIONAL
			icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
			icon.texture = load(c.icon)
			name_control = icon
		if c.has("url"):
			name_control.mouse_filter = Control.MOUSE_FILTER_STOP
			name_control.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			name_control.gui_input.connect(_name_control_gui_input.bind(c.url))
		name_control.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		authors_grid.add_child(name_control)

		label = Label.new()
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		var contribution : String = c.contribution
		var godot_version : Dictionary = Engine.get_version_info()
		var godot_version_str : String = "v%d.%d" % [ godot_version.major, godot_version.minor ]
		if godot_version.has("patch") and godot_version.patch > 0:
			godot_version_str += ".%d" % godot_version.patch
		if godot_version.has("status"):
			godot_version_str += godot_version.status
		contribution = contribution.replace("GODOT_VERSION", godot_version_str)
		label.text = contribution
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		authors_grid.add_child(label)
	for p in PATRONS:
		patrons_list.add_item(p)
	for p in PATRONS2:
		if p in PATRONS:
			print(p, " already in patrons list")
			continue
		patrons_list.add_item(p)

func _name_control_gui_input(event : InputEvent, url : String) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		open_url(url)

func open_url(url : String) -> void:
	OS.shell_open(url)

func _notification(what : int) -> void:
	match what:
		NOTIFICATION_THEME_CHANGED:
			var is_light_theme : bool = ThemeUtils.is_light_theme()
			%EpicLogo.material.set_shader_parameter("invert", is_light_theme)
			$BG.color.a = float(is_light_theme)
			for logo in $HBoxContainer/MarginContainer/SocialNetworks.get_children():
				if logo.material:
					logo.material.set_shader_parameter("invert", is_light_theme)
