extends Node3D
var player: CharacterBody3D
var avatar: Node3D
var camera: Camera3D
var status: Label
var move := Vector2.ZERO
var stars := 0
var collected := {}
var won := false
var jump := false
var items := {}
var touch_id := -1
var touch_origin := Vector2.ZERO
var save_path := "user://progress.cfg"
func shape(parent: Node3D, mesh: Mesh, pos: Vector3, color: Color) -> MeshInstance3D:
	var m := MeshInstance3D.new()
	m.mesh = mesh
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	m.material_override = mat
	parent.add_child(m)
	m.position = pos
	return m
func box(parent: Node3D, pos: Vector3, size: Vector3, color: Color, solid := false) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	shape(parent, mesh, pos, color)
	if solid:
		var b := StaticBody3D.new()
		parent.add_child(b)
		b.position = pos
		var c := CollisionShape3D.new()
		var s := BoxShape3D.new()
		s.size = size
		c.shape = s
		b.add_child(c)
func ball(parent: Node3D, pos: Vector3, size: Vector3, color: Color) -> void:
	var m := shape(parent, SphereMesh.new(), pos, color)
	m.scale = size
func _ready() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(save_path) == OK:
		collected = cfg.get_value("game", "collected", {})
		won = cfg.get_value("game", "won", false)
	stars = collected.size()
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_COLOR
	env.environment.background_color = Color("#b7e5f6")
	env.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.environment.ambient_light_color = Color.WHITE
	env.environment.ambient_light_energy = 0.65
	add_child(env)
	var sun := DirectionalLight3D.new()
	add_child(sun)
	sun.rotation_degrees = Vector3(-55, -30, 0)
	sun.light_energy = 1.1
	box(self, Vector3(0,-1.3,0), Vector3(100,0.2,100), Color("#4aaad7"))
	var land := CylinderMesh.new()
	land.top_radius = 15
	land.bottom_radius = 15
	land.height = 0.6
	shape(self,land,Vector3(0,-0.3,0),Color("#8bc978"))
	var floor_body := StaticBody3D.new()
	add_child(floor_body)
	floor_body.position.y = -0.3
	var floor_collision := CollisionShape3D.new()
	var cylinder := CylinderShape3D.new()
	cylinder.radius = 15
	cylinder.height = 0.6
	floor_collision.shape = cylinder
	floor_body.add_child(floor_collision)
	for i in range(12):
		var angle := i * TAU / 12
		var p := Vector3(cos(angle)*12,0,sin(angle)*12)
		box(self,p+Vector3.UP,Vector3(0.5,2,0.5),Color("#98613d"),true)
		ball(self,p+Vector3.UP*2.7,Vector3(2.4,2.4,2.4),Color("#4da967"))
	box(self,Vector3(0,1.3,-9),Vector3(4,2.6,3),Color("#ffe3af"),true)
	var roof := box_roof()
	roof.rotation.z = PI/4
	player = CharacterBody3D.new()
	add_child(player)
	player.position = Vector3(0,1,0)
	var col := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.4
	cap.height = 1.6
	col.shape = cap
	player.add_child(col)
	avatar = Node3D.new()
	player.add_child(avatar)
	var brown := Color("#af713b")
	ball(avatar,Vector3(0,-0.1,0),Vector3(0.8,1,0.65),brown)
	ball(avatar,Vector3(0,0.65,0),Vector3(1,0.85,0.8),brown)
	ball(avatar,Vector3(0,0.49,-0.35),Vector3(0.55,0.4,0.3),Color("#ffe2b7"))
	ball(avatar,Vector3(0,0.1,0.55),Vector3(0.65,1.35,0.65),brown)
	for side in [-1,1]:
		ball(avatar,Vector3(side*0.32,1.05,0),Vector3(0.25,0.48,0.25),brown)
		ball(avatar,Vector3(side*0.22,0.76,-0.36),Vector3(0.16,0.21,0.12),Color("#29202a"))
	for i in range(10):
		if collected.has(i):
			continue
		var a := i*TAU/10
		var token := SphereMesh.new()
		token.radius = 0.28
		token.height = 0.56
		items[i] = shape(self,token,Vector3(cos(a)*8,0.8,sin(a)*8),Color("#ffd34d"))
	camera = Camera3D.new()
	add_child(camera)
	camera.position = player.position+Vector3(0,8,11)
	camera.look_at(player.position)
	var ui := CanvasLayer.new()
	add_child(ui)
	status = Label.new()
	status.position = Vector2(22,16)
	status.add_theme_font_size_override("font_size",26)
	ui.add_child(status)
	var hint := Label.new()
	hint.text = "Drag left side to move | WASD | Space"
	hint.position = Vector2(22,55)
	ui.add_child(hint)
	var btn := Button.new()
	btn.text = "Jump"
	btn.position = Vector2(790,420)
	btn.size = Vector2(145,90)
	btn.button_down.connect(func(): jump = true)
	ui.add_child(btn)
	refresh()
func box_roof() -> MeshInstance3D:
	var m := BoxMesh.new()
	m.size = Vector3(3.2,3.2,3.5)
	return shape(self,m,Vector3(0,2.8,-9),Color("#d56d52"))
func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and touch_id == -1 and event.position.x < get_viewport().get_visible_rect().size.x*0.5:
			touch_id = event.index
			touch_origin = event.position
		elif not event.pressed and event.index == touch_id:
			touch_id = -1
			move = Vector2.ZERO
	elif event is InputEventScreenDrag and event.index == touch_id:
		move = ((event.position-touch_origin)/70.0).limit_length()
func _physics_process(delta: float) -> void:
	var axis := move
	axis.x += float(Input.is_physical_key_pressed(KEY_D))-float(Input.is_physical_key_pressed(KEY_A))
	axis.y += float(Input.is_physical_key_pressed(KEY_S))-float(Input.is_physical_key_pressed(KEY_W))
	axis = axis.limit_length()
	player.velocity.x = axis.x*4
	player.velocity.z = axis.y*4
	if not player.is_on_floor():
		player.velocity.y -= 20*delta
	elif jump or Input.is_physical_key_pressed(KEY_SPACE):
		player.velocity.y = 5
	jump = false
	player.move_and_slide()
	if axis.length() > 0.05:
		avatar.rotation.y = lerp_angle(avatar.rotation.y,atan2(-axis.x,-axis.y),minf(delta*10,1))
	avatar.position.y = sin(Time.get_ticks_msec()*0.008)*0.035*axis.length()
	if player.position.y < -4 or Vector2(player.position.x,player.position.z).length() > 16:
		player.position = Vector3(0,1,0)
		player.velocity = Vector3.ZERO
	for id in items.keys():
		var item: MeshInstance3D = items[id]
		if player.position.distance_to(item.position) < 1:
			collected[id] = true
			items.erase(id)
			item.queue_free()
			stars = collected.size()
			save_game()
			refresh()
	if not won and stars >= 10 and player.position.distance_to(Vector3(0,1,-6.8)) < 2:
		won = true
		save_game()
		refresh()
	camera.position = camera.position.lerp(player.position+Vector3(0,8,11),minf(delta*6,1))
	camera.look_at(player.position)
func refresh() -> void:
	status.text = "Stars: %d / 10" % stars
	if won:
		status.text += " | Treasure found!"
	elif stars >= 10:
		status.text += " | Return home!"
func save_game() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("game","collected",collected)
	cfg.set_value("game","won",won)
	cfg.save(save_path)
