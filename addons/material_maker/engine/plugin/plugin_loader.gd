extends Node

const PluginContext = preload("res://addons/material_maker/engine/plugin/plugin_context.gd")
const instance = preload("res://addons/material_maker/engine/plugin/plugin_instance.tscn")
@onready var mm_plugins = get_node("/root/mm_plugins")

func _ready()-> void:
	load_plugins()

func load_from_directory(plugin_folder: String):
	print("Loading from directory: " + plugin_folder)
	var plugin_content = DirAccess.open(plugin_folder)
	var plugin_directories = plugin_content.get_directories()

	var plugin_id = plugin_folder.split("/")[-1]
	
	var scene_path = plugin_folder + "/plugin.tscn"

	var real_path = plugin_folder
	
	print("Creating new plugin context at: " + real_path)
	var context = PluginContext.PluginContext.new(real_path)
	
	var dependencies = ResourceLoader.get_dependencies(scene_path)
	for dependency in dependencies:
		print("Loading dependency: " + dependency)
		context.load_resource(dependency)
		
	var scene = ResourceLoader.load(scene_path)
	if scene == null:
		return
	
	if not scene is PackedScene:
		return
		
	var plugin_node = scene.instantiate()
	var addon_instance = instance.instantiate()
	
	addon_instance.name = plugin_id
	addon_instance.context = context
	
	mm_plugins.add_child(addon_instance)
	addon_instance.add_child(plugin_node)
	print("Finished loading plugin: " + plugin_id)
	
func load_plugins():
	var plugin_dir = DirAccess.open("user://plugins")
	if not plugin_dir:
		return
		
	var any_plugins_loaded = false
	
	var directories = plugin_dir.get_directories()
	print(directories)
	
	for directory in directories:
		load_from_directory("user://plugins/" + directory)
		
	if OS.has_environment("MATERIAL_MAKER_PLUGINS_PATH"):
		var p = OS.get_environment("MATERIAL_MAKER_PLUGINS_PATH")
		
		print("Loading plugins from: " + p)
		var from_env = DirAccess.open(p)
		for directory in from_env.get_directories():
			load_from_directory(p + "/" + directory)
	else:
		print("Could not find any plugins path in environment variables")
