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
const ProgressStore = preload("res://progress_store.gd")
var feet: Array[Node3D] = []
var arms: Array[Node3D] = []
var ears: Array[Node3D] = []
var speed_blend := 0.0
var tail: Node3D
var joystick: Control
var knob: Panel
var clock := 0.0
var poofi: Node3D
var quest_label: Label
var interact_button: Button
var greeted := false
var garden_stage := 0
var garden_flower: Node3D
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
	var saved := ProgressStore.load_progress()
	collected = saved["collected"]
	won = saved["won"]
	greeted = saved["greeted"]
	garden_stage = saved["garden_stage"]
	stars = collected.size()
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_COLOR
	env.environment.background_color = Color("#b7e5f6")
	env.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.environment.ambient_light_color = Color.WHITE
	env.environment.ambient_light_energy = 0.32
	var sky := Sky.new()
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color("#589fd5")
	sky_mat.sky_horizon_color = Color("#c0e0ec")
	sky_mat.ground_horizon_color = Color("#c0e0ec")
	sky_mat.ground_bottom_color = Color("#76b8ce")
	sky.sky_material = sky_mat
	env.environment.sky = sky
	env.environment.background_mode = Environment.BG_SKY
	add_child(env)
	var sun := DirectionalLight3D.new()
	add_child(sun)
	sun.rotation_degrees = Vector3(-55, -30, 0)
	sun.light_energy = 0.72
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 35.0
	var ocean_mesh := PlaneMesh.new()
	ocean_mesh.size = Vector2(400,400)
	var ocean := shape(self,ocean_mesh,Vector3(0,-0.83,0),Color("#358eb6"))
	var ocean_mat := ShaderMaterial.new()
	ocean_mat.shader = preload("res://ocean.gdshader")
	ocean.material_override = ocean_mat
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
	decorate_world()
	build_landmarks()
	for i in range(16):
		var angle := i * TAU / 16
		var radius := 11.0+sin(i*2.7)*1.8
		var p := Vector3(cos(angle)*radius,0,sin(angle)*radius)
		build_tree(p,i)
	box(self,Vector3(0,1.3,-9),Vector3(4,2.6,3),Color("#ffe3af"),true)
	var roof := box_roof()
	roof.rotation.z = 0
	build_cottage_details()
	box(self,Vector3(0,0.9,-7.46),Vector3(0.85,1.8,0.12),Color("#87513c"))
	for side in [-1,1]:
		box(self,Vector3(side*1.3,1.5,-7.45),Vector3(0.75,0.8,0.12),Color("#67b9d1"))
		box(self,Vector3(side*1.3,1.5,-7.36),Vector3(0.08,0.8,0.08),Color("#fff0cf"))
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
	tail = Node3D.new()
	avatar.add_child(tail)
	tail.position = Vector3(0,-0.2,0.35)
	for j in range(5):
		ball(tail,Vector3(0,j*0.19,0.22+sin(j*0.55)*0.4),Vector3(0.55+j*0.07,0.65,0.6),brown.lightened(j*0.045))
	ball(avatar,Vector3(0,-0.05,-0.29),Vector3(0.55,0.7,0.25),Color("#ffe2b7"))
	ball(avatar,Vector3(0,0.52,-0.53),Vector3(0.15,0.12,0.13),Color("#49302a"))
	for side in [-1,1]:
		var ear := Node3D.new()
		avatar.add_child(ear)
		ear.position = Vector3(side*0.32,1.05,0)
		ball(ear,Vector3.ZERO,Vector3(0.25,0.48,0.25),brown)
		ears.append(ear)
		ball(avatar,Vector3(side*0.22,0.76,-0.36),Vector3(0.22,0.28,0.16),Color("#29202a"))
		ball(avatar,Vector3(side*0.22-0.035,0.82,-0.43),Vector3(0.065,0.065,0.045),Color.WHITE)
		ball(ear,Vector3(0,0,-0.12),Vector3(0.13,0.3,0.08),Color("#e9a29a"))
		var arm := Node3D.new()
		avatar.add_child(arm)
		arm.position = Vector3(side*0.38,0.12,0)
		ball(arm,Vector3(side*0.07,-0.18,-0.03),Vector3(0.25,0.55,0.28),brown)
		arms.append(arm)
		var foot := Node3D.new()
		avatar.add_child(foot)
		foot.position = Vector3(side*0.23,-0.55,0)
		ball(foot,Vector3(0,-0.1,-0.08),Vector3(0.32,0.3,0.48),brown)
		feet.append(foot)
	for i in range(10):
		if collected.has(i):
			continue
		var a := i*TAU/10
		var token := SphereMesh.new()
		token.radius = 0.28
		token.height = 0.56
		items[i] = shape(self,token,Vector3(cos(a)*8,0.8,sin(a)*8),Color("#ffd34d"))
	build_companion()
	build_garden()
	camera = Camera3D.new()
	add_child(camera)
	camera.position = player.position+Vector3(0,3.8,6.8)
	camera.look_at(player.position+Vector3.UP*0.65)
	var ui := CanvasLayer.new()
	add_child(ui)
	status = Label.new()
	status.position = Vector2(22,16)
	status.add_theme_font_size_override("font_size",26)
	ui.add_child(status)
	status.add_theme_color_override("font_shadow_color",Color("#243a35"))
	status.add_theme_constant_override("shadow_offset_x",2)
	status.add_theme_constant_override("shadow_offset_y",2)
	var hint := Label.new()
	hint.text = "جزیره را بگرد و ستاره‌ها را پیدا کن"
	hint.position = Vector2(22,55)
	ui.add_child(hint)
	hint.add_theme_color_override("font_shadow_color",Color("#243a35"))
	hint.add_theme_constant_override("shadow_offset_y",2)
	var btn := Button.new()
	btn.text = "پرش"
	btn.add_theme_font_size_override("font_size",25)
	btn.position = Vector2(790,420)
	btn.size = Vector2(145,90)
	btn.button_down.connect(func(): jump = true)
	ui.add_child(btn)
	quest_label = Label.new()
	quest_label.position = Vector2(22,88)
	quest_label.add_theme_font_size_override("font_size",20)
	ui.add_child(quest_label)
	quest_label.add_theme_color_override("font_shadow_color",Color("#243a35"))
	quest_label.add_theme_constant_override("shadow_offset_y",2)
	interact_button = Button.new()
	interact_button.position = Vector2(770,340)
	interact_button.size = Vector2(165,65)
	interact_button.add_theme_font_size_override("font_size",22)
	interact_button.pressed.connect(interact)
	ui.add_child(interact_button)
	joystick = Control.new()
	joystick.position = Vector2(100,420)
	joystick.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui.add_child(joystick)
	var base := Panel.new()
	base.position = Vector2(-60,-60)
	base.size = Vector2(120,120)
	base.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.12,0.23,0.25,0.48)
	style.set_corner_radius_all(60)
	base.add_theme_stylebox_override("panel",style)
	joystick.add_child(base)
	knob = Panel.new()
	knob.size = Vector2(48,48)
	knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var ks := StyleBoxFlat.new()
	ks.bg_color = Color("#fff1c8")
	ks.set_corner_radius_all(24)
	knob.add_theme_stylebox_override("panel",ks)
	joystick.add_child(knob)
	refresh()
func box_roof() -> MeshInstance3D:
	var m := PrismMesh.new()
	m.size = Vector3(4.5,1.65,3.6)
	return shape(self,m,Vector3(0,3.35,-9),Color("#ad5141"))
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
	clock += delta
	update_interactions(delta)
	knob.position = move*38-Vector2(24,24)
	var axis := move
	axis.x += float(Input.is_physical_key_pressed(KEY_D))-float(Input.is_physical_key_pressed(KEY_A))
	axis.y += float(Input.is_physical_key_pressed(KEY_S))-float(Input.is_physical_key_pressed(KEY_W))
	axis = axis.limit_length()
	player.velocity.x = move_toward(player.velocity.x,axis.x*4.5,delta*18)
	player.velocity.z = move_toward(player.velocity.z,axis.y*4.5,delta*18)
	speed_blend = move_toward(speed_blend,axis.length(),delta*5)
	if not player.is_on_floor():
		player.velocity.y -= 20*delta
	elif jump or Input.is_physical_key_pressed(KEY_SPACE):
		player.velocity.y = 5
	jump = false
	player.move_and_slide()
	if axis.length() > 0.05:
		avatar.rotation.y = lerp_angle(avatar.rotation.y,atan2(-axis.x,-axis.y),minf(delta*10,1))
	avatar.position.y = absf(sin(clock*10))*0.09*speed_blend
	avatar.rotation.z = lerpf(avatar.rotation.z,-axis.x*0.09,delta*6)
	for i in range(feet.size()):
		feet[i].rotation.x = sin(clock*12+i*PI)*0.65*speed_blend
		arms[i].rotation.x = -feet[i].rotation.x*0.75
		ears[i].rotation.x = sin(clock*12+i*PI)*0.1*speed_blend
		if not player.is_on_floor():
			feet[i].rotation.x = -0.35
			arms[i].rotation.x = -0.5
	tail.rotation.z = sin(clock*4)*0.13
	tail.rotation.x = lerpf(tail.rotation.x,-speed_blend*0.25,delta*5)
	for id in items.keys():
		var token: MeshInstance3D = items[id]
		token.position.y = 0.85+sin(clock*2+float(id))*0.12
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
	if not won and greeted and garden_stage == 3 and stars >= 10 and player.position.distance_to(Vector3(0,1,-6.8)) < 2:
		won = true
		save_game()
		refresh()
	camera.position = camera.position.lerp(player.position+Vector3(0,3.8,6.8),minf(delta*6,1))
	camera.look_at(player.position+Vector3.UP*0.65)
func refresh() -> void:
	status.text = "ستاره‌ها: %d / 10" % stars
	if won:
		status.text += " | گنج پیدا شد!"
	elif stars >= 10:
		status.text += " | به خانه برگرد!"
func save_game() -> void:
	if ProgressStore.save_progress(collected, won, greeted, garden_stage) != OK:
		push_warning("Could not save adventure progress")

func decorate_world() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 4721
	var sand := CylinderMesh.new()
	sand.top_radius = 15.8
	sand.bottom_radius = 15.3
	sand.height = 0.45
	shape(self,sand,Vector3(0,-0.55,0),Color("#e6c58e"))
	for i in range(24):
		var z := -7.0+i*0.58
		ball(self,Vector3(sin(z*0.35)*0.7,0.025,z),Vector3(2.0,0.07,0.95),Color("#d6bd8b"))
	for i in range(80):
		var a := rng.randf_range(0,TAU)
		var rad := rng.randf_range(3,13.8)
		var p := Vector3(cos(a)*rad,0,sin(a)*rad)
		if absf(p.x)<2.5:
			continue
		if i%4 == 0:
			ball(self,p+Vector3.UP*0.25,Vector3(0.8,0.55,0.7),Color("#80a66a"))
		else:
			var hue: Color = [Color("#f5b5c6"),Color("#ffe19b"),Color("#b9a2e8")][i%3]
			for j in range(4):
				var t := j*TAU/4
				ball(self,p+Vector3(cos(t)*0.13,0.22,sin(t)*0.13),Vector3(0.22,0.12,0.22),hue)
			ball(self,p+Vector3.UP*0.25,Vector3(0.14,0.12,0.14),Color("#ffcc55"))

func build_companion() -> void:
	poofi = Node3D.new()
	add_child(poofi)
	poofi.position = Vector3(3,0.55,2)
	var orange := Color("#eaa36b")
	ball(poofi,Vector3.ZERO,Vector3(0.85,0.9,0.75),orange)
	ball(poofi,Vector3(0,0.62,0),Vector3(0.9,0.8,0.8),orange)
	ball(poofi,Vector3(0,0.48,-0.36),Vector3(0.5,0.35,0.22),Color("#fff0d6"))
	for side in [-1,1]:
		ball(poofi,Vector3(side*0.24,1.22,0),Vector3(0.25,0.85,0.22),orange)
		ball(poofi,Vector3(side*0.24,1.22,-0.09),Vector3(0.13,0.62,0.08),Color("#e79a9b"))
		ball(poofi,Vector3(side*0.2,0.72,-0.35),Vector3(0.16,0.22,0.12),Color("#30262b"))
		ball(poofi,Vector3(side*0.25,-0.38,-0.12),Vector3(0.35,0.25,0.48),orange)
func build_garden() -> void:
	box(self,Vector3(-4,0.08,-4),Vector3(2.4,0.16,2.4),Color("#8c5c3c"))
	garden_flower = Node3D.new()
	add_child(garden_flower)
	garden_flower.position = Vector3(-4,0.16,-4)
	box(garden_flower,Vector3(0,0.55,0),Vector3(0.12,1.1,0.12),Color("#4c9d58"))
	for i in range(6):
		var a := i*TAU/6
		ball(garden_flower,Vector3(cos(a)*0.3,1.12,sin(a)*0.3),Vector3(0.42,0.24,0.42),Color("#f4a8c4"))
	ball(garden_flower,Vector3(0,1.18,0),Vector3(0.4,0.3,0.4),Color("#ffd35b"))
	garden_flower.scale = Vector3.ONE*(0.2+garden_stage*0.27)
func update_interactions(delta: float) -> void:
	if not is_instance_valid(interact_button):
		return
	var near_friend := player.position.distance_to(poofi.position)<2.5
	var near_garden := player.position.distance_to(Vector3(-4,0.8,-4))<2.6
	interact_button.visible = near_friend or near_garden
	interact_button.text = "سلام پوفی" if near_friend else "آبیاری"
	poofi.position.y = 0.55+sin(clock*3)*0.06
	var target := Vector3(player.position.x,poofi.position.y,player.position.z)
	if near_friend and poofi.position.distance_to(target)>0.1:
		poofi.rotation.y = lerp_angle(poofi.rotation.y,atan2(poofi.position.x-target.x,poofi.position.z-target.z),minf(delta*5,1))
	if won:
		quest_label.text = "آفرین! ماجراجویی جزیره کامل شد"
	elif not greeted:
		quest_label.text = "ماموریت: پوفی را پیدا کن"
	elif garden_stage<3:
		quest_label.text = "ماموریت: گل باغچه را آبیاری کن (%d/3)" % garden_stage
	else:
		quest_label.text = "ماموریت: ستاره‌ها را جمع کن و به خانه برگرد"
func interact() -> void:
	if player.position.distance_to(poofi.position)<2.5:
		greeted = true
		save_game()
	elif player.position.distance_to(Vector3(-4,0.8,-4))<2.6:
		garden_stage = mini(garden_stage+1,3)
		garden_flower.scale = Vector3.ONE*(0.2+garden_stage*0.27)
		save_game()

func build_landmarks() -> void:
	var water := CylinderMesh.new()
	water.top_radius = 2.3
	water.bottom_radius = 2.3
	water.height = 0.06
	var pond := shape(self,water,Vector3(6,0.045,-4),Color("#62c6cb"))
	var mat := pond.material_override as StandardMaterial3D
	mat.roughness = 0.22
	mat.metallic = 0.12
	for i in range(14):
		var a := i*TAU/14
		ball(self,Vector3(6+cos(a)*2.35,0.14,-4+sin(a)*2.35),Vector3(0.85,0.42,0.7),Color("#a6aaa0"))
	for i in range(5):
		var a := i*TAU/5
		var lily := CylinderMesh.new()
		lily.top_radius = 0.32
		lily.bottom_radius = 0.32
		lily.height = 0.035
		shape(self,lily,Vector3(6+cos(a)*1.3,0.1,-4+sin(a)*1.3),Color("#488f62"))
	for i in range(9):
		var x := -7.0+i*0.48
		box(self,Vector3(x,0.12,5),Vector3(0.44,0.24,1.65),Color("#ba8554").lightened(float(i%3)*0.06))
	for side in [-1,1]:
		for i in range(3):
			box(self,Vector3(-7+i*1.9,0.52,5+side*0.85),Vector3(0.13,0.95,0.13),Color("#80543b"))
		box(self,Vector3(-5.1,0.93,5+side*0.85),Vector3(4.0,0.12,0.12),Color("#9c6845"))
	for i in range(5):
		var p := Vector3(-8+i*0.85,0, -7)
		box(self,p+Vector3.UP*0.45,Vector3(0.15,0.9,0.15),Color("#a9764b"))
	box(self,Vector3(-6.3,0.65,-7),Vector3(3.6,0.15,0.12),Color("#d6aa73"))

func build_tree(p: Vector3, index: int) -> void:
	var h := 2.0+sin(index*1.7)*0.45
	var trunk := CylinderMesh.new()
	trunk.top_radius = 0.15
	trunk.bottom_radius = 0.35
	trunk.height = h
	shape(self,trunk,p+Vector3.UP*h*0.5,Color("#80533b"))
	var collider := StaticBody3D.new()
	add_child(collider)
	collider.position = p+Vector3.UP*h*0.5
	var cs := CollisionShape3D.new()
	var cylinder := CylinderShape3D.new()
	cylinder.radius = 0.3
	cylinder.height = h
	cs.shape = cylinder
	collider.add_child(cs)
	var palette: Array[Color] = [Color("#387c50"),Color("#649747"),Color("#3b9478")]
	var tint := palette[index%3]
	for j in range(5):
		var a := j*TAU/5+index
		var offset := Vector3(cos(a)*0.72,h+0.35+sin(j*2.1)*0.28,sin(a)*0.72)
		ball(self,p+offset,Vector3(1.75,1.6,1.75),tint.lightened(j*0.035))
	ball(self,p+Vector3.UP*(h+1.05),Vector3(2.1,1.65,2.0),tint.lightened(0.14))
func build_cottage_details() -> void:
	box(self,Vector3(1.25,4.0,-9.6),Vector3(0.52,1.35,0.55),Color("#995d4c"))
	box(self,Vector3(1.25,4.7,-9.6),Vector3(0.68,0.18,0.7),Color("#70483e"))
	for side in [-1,1]:
		var x := side*1.3
		box(self,Vector3(x,1.5,-7.34),Vector3(0.84,0.1,0.13),Color("#fff0cf"))
		box(self,Vector3(x,1.02,-7.26),Vector3(0.98,0.24,0.36),Color("#995f3e"))
		for j in range(3):
			ball(self,Vector3(x+(j-1)*0.25,1.22,-7.19),Vector3(0.23,0.25,0.23),Color("#e995ae"))
	box(self,Vector3(0,0.12,-7.05),Vector3(1.4,0.24,0.75),Color("#c4a283"))
	ball(self,Vector3(0.3,0.92,-7.35),Vector3(0.1,0.1,0.1),Color("#e9b957"))
