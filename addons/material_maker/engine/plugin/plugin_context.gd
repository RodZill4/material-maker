class PluginContext:
	
	var plugin_path: String
	func _init(file_path: String) -> void:
		plugin_path = file_path
		
	func load_resource(resource_path: String) -> Variant: 

		if ResourceLoader.exists(resource_path):
			print("Dependency already exists, either its been loaded or there is a dependency collision")
			return ResourceLoader.load(resource_path)
			
		var res_path = resource_path.get_slice("::", 2)

		var p = plugin_path.split("/")
		p.remove_at(len(p) - 1)
		
		var path = "/".join(p)
		var file_path = res_path.replace("res://", path + "/")
		
		var dependencies = ResourceLoader.get_dependencies(file_path)
		for dependency in dependencies:
			load_resource(dependency)

		var resource = ResourceLoader.load(file_path)
		if resource == null:
			return null

		resource.take_over_path(resource_path)
		resource.take_over_path(resource_path.get_slice("::", 0))
		resource.take_over_path(resource_path.get_slice("::", 2))
		return resource
