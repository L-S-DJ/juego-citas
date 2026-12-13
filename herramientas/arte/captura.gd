extends SceneTree
# Abre Main.tscn, espera unos cuadros y guarda una captura. Uso: godot --path game -s <este archivo> -- <salida.png>
func _initialize() -> void:
	var main = load("res://scenes/Main.tscn").instantiate()
	root.add_child(main)
	for i in 30: await process_frame
	var out: String = OS.get_cmdline_user_args()[0] if OS.get_cmdline_user_args().size() > 0 else "user://captura.png"
	root.get_viewport().get_texture().get_image().save_png(out)
	quit()
