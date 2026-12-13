extends Control
const SAVE_DIR := "user://saves"
const SLOTS := 3
var escenas: Dictionary = {}
var estado: Dictionary = {}
var escena_actual: String = ""
var linea_idx: int = 0
var slot_actual: int = -1
var pantalla: Control
var img: TextureRect
var img_char: TextureRect
var lbl_hablante: Label
var lbl_texto: Label
var lbl_hud: Label
var caja_opciones: VBoxContainer
var en_juego := false

func _ready() -> void:
    cargar_historia()
    var fondo := ColorRect.new()
    fondo.color = Color(0.09, 0.10, 0.14)
    fondo.set_anchors_preset(Control.PRESET_FULL_RECT)
    add_child(fondo)
    mostrar_menu()

func cargar_historia() -> void:
    var f := FileAccess.open("res://historia.json", FileAccess.READ)
    if f:
        var data = JSON.parse_string(f.get_as_text())
        if data and data.has("escenas"):
            escenas = data["escenas"]

func style_btn(b: Button) -> void:
    var sb := StyleBoxFlat.new()
    sb.bg_color = Color(0.10, 0.12, 0.20, 0.95)
    sb.border_color = Color(0.86, 0.70, 0.34)
    sb.set_border_width_all(2)
    sb.set_corner_radius_all(12)
    sb.set_content_margin_all(12)
    b.add_theme_stylebox_override("normal", sb)
    var sh := sb.duplicate(); sh.bg_color = Color(0.19, 0.23, 0.35, 1.0); b.add_theme_stylebox_override("hover", sh)
    var sp := sb.duplicate(); sp.bg_color = Color(0.13, 0.16, 0.26, 1.0); b.add_theme_stylebox_override("pressed", sp)
    var sd := sb.duplicate(); sd.bg_color = Color(0.07, 0.08, 0.12, 0.9); b.add_theme_stylebox_override("disabled", sd)
    b.add_theme_font_size_override("font_size", 20)
    b.add_theme_color_override("font_color", Color(0.96, 0.93, 0.85))
    b.add_theme_color_override("font_hover_color", Color(1.0, 0.97, 0.88))
    b.add_theme_color_override("font_disabled_color", Color(0.5, 0.5, 0.55))

func nueva_pantalla() -> Control:
    en_juego = false
    if pantalla and is_instance_valid(pantalla):
        pantalla.queue_free()
    pantalla = Control.new()
    pantalla.set_anchors_preset(Control.PRESET_FULL_RECT)
    add_child(pantalla)
    return pantalla

func boton(padre: Node, texto: String, cb: Callable) -> Button:
    var b := Button.new()
    b.text = texto
    b.custom_minimum_size = Vector2(380, 50)
    style_btn(b)
    b.pressed.connect(cb)
    padre.add_child(b)
    return b

func titulo(p: Control, texto: String, y := 90.0, tam := 40) -> void:
    var l := Label.new()
    l.text = texto
    l.add_theme_font_size_override("font_size", tam)
    l.add_theme_color_override("font_color", Color(0.96, 0.86, 0.5))
    l.position = Vector2(120, y)
    p.add_child(l)

func mostrar_menu() -> void:
    var p := nueva_pantalla()
    var cover := "res://assets/ui/portada.jpg"
    if ResourceLoader.exists(cover):
        var tr := TextureRect.new()
        tr.texture = load(cover)
        tr.set_anchors_preset(Control.PRESET_FULL_RECT)
        tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
        tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
        p.add_child(tr)
    # Degradado oscuro solo a la izquierda (título y botones); los personajes quedan visibles a la derecha.
    var grad := Gradient.new()
    grad.set_color(0, Color(0.02, 0.02, 0.05, 0.85))
    grad.set_color(1, Color(0.02, 0.02, 0.05, 0.0))
    grad.add_point(0.35, Color(0.02, 0.02, 0.05, 0.6))
    var gtex := GradientTexture2D.new()
    gtex.gradient = grad
    gtex.fill_from = Vector2(0, 0)
    gtex.fill_to = Vector2(0.62, 0)
    var shade := TextureRect.new()
    shade.texture = gtex
    shade.set_anchors_preset(Control.PRESET_FULL_RECT)
    shade.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    shade.stretch_mode = TextureRect.STRETCH_SCALE
    p.add_child(shade)
    titulo(p, "EL DANDY", 70, 78)
    var sub := Label.new()
    sub.text = "Una comedia trágica en la CDMX"
    sub.add_theme_font_size_override("font_size", 22)
    sub.add_theme_color_override("font_color", Color(0.9,0.9,0.85))
    sub.position = Vector2(126, 172)
    p.add_child(sub)
    var vb := VBoxContainer.new()
    vb.position = Vector2(130, 270)
    vb.add_theme_constant_override("separation", 14)
    p.add_child(vb)
    boton(vb, "Jugar (nueva partida)", func(): elegir_ranura(false))
    boton(vb, "Cargar partida", mostrar_cargar)
    boton(vb, "Cómo jugar", mostrar_como_jugar)
    boton(vb, "Créditos", mostrar_creditos)
    boton(vb, "Salir", func(): get_tree().quit())

func listar_slots() -> Array:
    var res := []
    for i in range(1, SLOTS + 1):
        var ruta := "%s/slot_%d.json" % [SAVE_DIR, i]
        if FileAccess.file_exists(ruta):
            var f := FileAccess.open(ruta, FileAccess.READ)
            res.append(JSON.parse_string(f.get_as_text()))
        else:
            res.append(null)
    return res

func elegir_ranura(cargando: bool) -> void:
    var p := nueva_pantalla()
    titulo(p, "Elige una ranura", 90, 36)
    var slots := listar_slots()
    var vb := VBoxContainer.new(); vb.position = Vector2(130, 200); vb.add_theme_constant_override("separation", 12); p.add_child(vb)
    for i in range(SLOTS):
        var info := "Ranura %d — vacía" % (i + 1)
        if slots[i] != null:
            info = "Ranura %d — Día %s · %s" % [i + 1, str(slots[i].get("dia", "?")), str(slots[i].get("fecha", ""))]
        var idx := i + 1; var ocup := slots[i] != null
        boton(vb, info, func(): _slot_elegido(idx, cargando, ocup))
    boton(vb, "Volver", mostrar_menu)

func _slot_elegido(idx: int, cargando: bool, ocup: bool) -> void:
    slot_actual = idx
    if cargando:
        cargar_partida(idx)
    elif ocup:
        var p := nueva_pantalla(); titulo(p, "La ranura %d ya tiene partida." % idx, 150, 30)
        var vb := VBoxContainer.new(); vb.position = Vector2(130, 260); p.add_child(vb)
        boton(vb, "Sobrescribir", func(): nueva_partida(idx)); boton(vb, "Volver", mostrar_menu)
    else:
        nueva_partida(idx)

func nueva_partida(idx: int) -> void:
    slot_actual = idx
    estado = {"dia": 1, "dinero": 500, "energia": 100, "afinidad": {}, "flags": {}}
    ir_escena("d1_prologo")

func guardar_partida() -> void:
    if slot_actual < 0: return
    DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(SAVE_DIR))
    var d := {"dia": estado.get("dia", 1), "escena": escena_actual, "linea": linea_idx, "fecha": Time.get_datetime_string_from_system(), "estado": estado}
    var f := FileAccess.open("%s/slot_%d.json" % [SAVE_DIR, slot_actual], FileAccess.WRITE)
    if f: f.store_string(JSON.stringify(d))

func cargar_partida(idx: int) -> void:
    var ruta := "%s/slot_%d.json" % [SAVE_DIR, idx]
    if not FileAccess.file_exists(ruta): return
    var f := FileAccess.open(ruta, FileAccess.READ)
    var d = JSON.parse_string(f.get_as_text())
    slot_actual = idx
    estado = d.get("estado", {"dia":1,"dinero":500,"energia":100,"afinidad":{},"flags":{}})
    var esc: String = d.get("escena", "")
    if esc == "": mostrar_menu()
    else: ir_escena(esc)

func borrar_slot(idx: int) -> void:
    var ruta := "%s/slot_%d.json" % [SAVE_DIR, idx]
    if FileAccess.file_exists(ruta): DirAccess.remove_absolute(ProjectSettings.globalize_path(ruta))
    mostrar_cargar()

func mostrar_cargar() -> void:
    var p := nueva_pantalla(); titulo(p, "Cargar partida", 90, 36)
    var slots := listar_slots()
    var vb := VBoxContainer.new(); vb.position = Vector2(130, 200); vb.add_theme_constant_override("separation", 10); p.add_child(vb)
    for i in range(SLOTS):
        var hb := HBoxContainer.new(); vb.add_child(hb)
        var info := "Ranura %d — vacía" % (i + 1)
        if slots[i] != null:
            info = "Ranura %d — Día %s · %s" % [i + 1, str(slots[i].get("dia","?")), str(slots[i].get("fecha",""))]
        var idx := i + 1; var ocup := slots[i] != null
        var b := Button.new(); b.text = info; b.custom_minimum_size = Vector2(440,44); b.disabled = not ocup; style_btn(b); b.pressed.connect(func(): cargar_partida(idx)); hb.add_child(b)
        var bd := Button.new(); bd.text = "Borrar"; bd.disabled = not ocup; style_btn(bd); bd.pressed.connect(func(): borrar_slot(idx)); hb.add_child(bd)
    var vb2 := VBoxContainer.new(); vb2.position = Vector2(130, 560); p.add_child(vb2)
    boton(vb2, "Volver", mostrar_menu)

func mostrar_como_jugar() -> void:
    var p := nueva_pantalla(); titulo(p, "Cómo jugar", 90, 36)
    var t := Label.new()
    t.text = "El Dandy es una novela visual por elecciones.\n\n• Haz clic o pulsa ESPACIO para avanzar el diálogo.\n• Cuando aparezcan opciones, elige una: cambia la historia y tus recursos.\n• Administra tu DINERO, ENERGÍA y la AFINIDAD con las chicas.\n• 3 ranuras de guardado.\n• ESC vuelve al menú."
    t.position = Vector2(120, 190); t.size = Vector2(1000, 320); t.add_theme_font_size_override("font_size", 20); t.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    p.add_child(t)
    var vb := VBoxContainer.new(); vb.position = Vector2(120, 540); p.add_child(vb); boton(vb, "Volver", mostrar_menu)

func mostrar_creditos() -> void:
    var p := nueva_pantalla(); titulo(p, "Créditos", 90, 36)
    var t := Label.new()
    t.text = "EL DANDY\n\nIdea: Leonardo Silva\nHistoria: subagentes de Claude Code\nArte: ComfyUI + Ghibli-Diffusion (local)\nProgramación: Gea (OpenClaw)\n\nCiudad de México · 2026"
    t.position = Vector2(120, 190); t.add_theme_font_size_override("font_size", 22); p.add_child(t)
    var vb := VBoxContainer.new(); vb.position = Vector2(120, 470); p.add_child(vb); boton(vb, "Volver", mostrar_menu)

func mostrar_juego() -> void:
    var p := nueva_pantalla(); en_juego = true
    var area := ColorRect.new(); area.color = Color(0.05,0.06,0.09); area.position = Vector2(0,0); area.size = Vector2(1280,400); p.add_child(area)
    img = TextureRect.new(); img.position = Vector2(0,0); img.size = Vector2(1280,400); img.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; img.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED; p.add_child(img)
    img_char = TextureRect.new(); img_char.position = Vector2(760, 20); img_char.size = Vector2(460, 620); img_char.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; img_char.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; p.add_child(img_char)
    var panel := ColorRect.new(); panel.color = Color(0.02,0.02,0.04,0.86); panel.position = Vector2(0,400); panel.size = Vector2(1280,320); p.add_child(panel)
    lbl_hablante = Label.new(); lbl_hablante.position = Vector2(50,414); lbl_hablante.add_theme_font_size_override("font_size", 24); lbl_hablante.add_theme_color_override("font_color", Color(1.0,0.85,0.4)); p.add_child(lbl_hablante)
    lbl_texto = Label.new(); lbl_texto.position = Vector2(50,455); lbl_texto.size = Vector2(1180,180); lbl_texto.add_theme_font_size_override("font_size", 22); lbl_texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; p.add_child(lbl_texto)
    lbl_hud = Label.new(); lbl_hud.position = Vector2(820,12); lbl_hud.add_theme_font_size_override("font_size", 18); p.add_child(lbl_hud)
    var btn_menu := Button.new(); btn_menu.text = "Menú / Guardar"; btn_menu.position = Vector2(36,12); style_btn(btn_menu); btn_menu.pressed.connect(func(): guardar_partida(); mostrar_menu()); p.add_child(btn_menu)
    caja_opciones = VBoxContainer.new(); caja_opciones.position = Vector2(70,410); caja_opciones.size = Vector2(1140,300); caja_opciones.add_theme_constant_override("separation", 8); p.add_child(caja_opciones)

func _bg_tex(loc: String) -> Texture2D:
    for v in ["dia","tarde","atardecer","noche","lluvia","tormenta","amanecer"]:
        var pth := "res://assets/fondos/bg_%s_%s.png" % [loc, v]
        if ResourceLoader.exists(pth): return load(pth)
    for ext in [".png",".jpg"]:
        var p2 := "res://assets/escenas/%s%s" % [loc, ext]
        if ResourceLoader.exists(p2): return load(p2)
    return null

func _char_id(speaker: String) -> String:
    var s := speaker.strip_edges().to_lower()
    var m := {"beto":"beto","carmelo":"carmelo","barrera":"barrera","valeria":"valeria","lila":"lila","dalia":"dalia","rosy":"rosy","cami":"cami","chela":"chela","anselmo":"anselmo","don anselmo":"anselmo","lupe":"lupe","tía lupe":"lupe","tia lupe":"lupe"}
    return m.get(s, "")

func _set_char(speaker: String) -> void:
    var cid := _char_id(speaker)
    var tex: Texture2D = null
    if cid != "":
        for e in ["neutral","feliz"]:
            var pth := "res://assets/personajes/ch_%s_%s.png" % [cid, e]
            if ResourceLoader.exists(pth): tex = load(pth); break
    img_char.texture = tex
    img_char.visible = tex != null

func ir_escena(id: String) -> void:
    if not escenas.has(id): return
    escena_actual = id; linea_idx = 0
    mostrar_juego(); _cargar_escena()

func _cargar_escena() -> void:
    var sc: Dictionary = escenas[escena_actual]
    var loc: String = str(sc.get("ilustracion", escena_actual))
    img.texture = _bg_tex(loc)
    _hud(); _linea()

func _hud() -> void:
    lbl_hud.text = "Día %s   Dinero $%s   Energía %s" % [str(estado.get("dia",1)), str(estado.get("dinero",0)), str(estado.get("energia",100))]

func _linea() -> void:
    var sc: Dictionary = escenas[escena_actual]
    var lineas: Array = sc.get("lineas", [])
    if caja_opciones: caja_opciones.visible = false
    if linea_idx >= lineas.size():
        _opciones(sc); return
    var ln: Dictionary = lineas[linea_idx]
    var spk: String = ln.get("hablante", "")
    lbl_hablante.text = spk
    lbl_texto.text = ln.get("texto", "")
    _set_char(spk)

func avanzar() -> void:
    if not en_juego: return
    if caja_opciones and caja_opciones.visible: return
    var sc: Dictionary = escenas[escena_actual]
    var lineas: Array = sc.get("lineas", [])
    if linea_idx < lineas.size():
        linea_idx += 1; _linea()

func _opciones(sc: Dictionary) -> void:
    var ops: Array = sc.get("opciones", [])
    lbl_hablante.text = ""; lbl_texto.text = ""
    if caja_opciones:
        caja_opciones.visible = true
        for c in caja_opciones.get_children(): c.queue_free()
    if ops.is_empty():
        if sc.has("siguiente") and sc["siguiente"] != "": ir_escena(sc["siguiente"])
        else: final_rama()
        return
    for op in ops:
        var b := Button.new(); b.text = op.get("texto","…"); b.custom_minimum_size = Vector2(1120,44); style_btn(b); b.pressed.connect(func(): _elegir(op)); caja_opciones.add_child(b)

func _elegir(op: Dictionary) -> void:
    var ef: Dictionary = op.get("efectos", {})
    if ef.has("dinero"): estado["dinero"] = int(estado.get("dinero",0)) + int(ef["dinero"])
    if ef.has("energia"): estado["energia"] = int(estado.get("energia",100)) + int(ef["energia"])
    if ef.has("dia"): estado["dia"] = int(estado.get("dia",1)) + int(ef["dia"])
    if ef.has("afinidad"):
        for k in ef["afinidad"].keys(): estado["afinidad"][k] = int(estado["afinidad"].get(k,0)) + int(ef["afinidad"][k])
    guardar_partida()
    var sig: String = op.get("siguiente", "")
    if sig != "": ir_escena(sig)

func final_rama() -> void:
    lbl_hablante.text = ""; lbl_texto.text = "(Fin de esta muestra. v0.2 jugable)"
    if caja_opciones:
        caja_opciones.visible = true
        for c in caja_opciones.get_children(): c.queue_free()
        boton(caja_opciones, "Volver al menú", mostrar_menu)

func _unhandled_input(event: InputEvent) -> void:
    if not en_juego: return
    if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
        guardar_partida(); mostrar_menu(); return
    if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT: avanzar()
    elif event is InputEventKey and event.pressed and event.keycode == KEY_SPACE: avanzar()
