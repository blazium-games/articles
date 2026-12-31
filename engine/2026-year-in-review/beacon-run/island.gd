@tool
extends Node3D

const Model = preload("res://geometry.gd")
const WHITE = Color("fff6da")
const INK = Color("233556")
const RED = Color("ed4a36")
const GOLD = Color("ffb332")
const WOOD = Color("975541")
const PINE = Color("087364")
const BLUE = Color("2673d1")
const SEA = ["167a9c","117493","216d9c","215983","115c86","386e9f","494480","49367d"]
@export_range(0,7) var port := 0:
	set(value):
		port=value
		if is_node_ready(): rebuild()
@export var water: ShaderMaterial
var camera: Camera3D
var scenery: Node3D
var blades: Node3D
var boat: Node3D
var signal_lamp: Node3D
var glints: Node3D
var birds := []
var height := 0.0
var time := 0.0
var yaw := 0.46
var zoom := 1.0
var illuminated := false
var storm := false
var weather:CPUParticles3D
var rng := RandomNumberGenerator.new()
var g = Model.new()
var island_color: Color

func _ready():
	camera=$Camera
	var ocean := MeshInstance3D.new()
	ocean.name="Tide"
	var plane := PlaneMesh.new()
	plane.size=Vector2(200,200)
	ocean.mesh=plane
	ocean.material_override=water
	add_child(ocean)
	rebuild()

func rebuild():
	if scenery:
		remove_child(scenery)
		scenery.queue_free()
	scenery=Node3D.new()
	scenery.name="Archipelago"
	add_child(scenery)
	birds.clear()
	blades=null
	rng.seed=20261224+port*417
	g=Model.new()
	island_color=Color(["92c455","edb746","8fcf84","8cbd53","7dc69b","dda55b","ad93dc","82c6b1"][port])
	water.set_shader_parameter("sea_tint",Color(SEA[port]))
	$Sun.light_color=Color("9cbdff") if storm else Color(1,.938,.824)
	$Sun.light_energy=.28 if storm else .65
	if storm:
		water.set_shader_parameter("sea_tint",Color("273c65"))
		make_rain()
	terrain()
	match port:
		0,7: lighthouse()
		1: mill()
		2: village()
		3: radio()
		4: bridge()
		5: shipyard()
		6: observatory()
	g.piece("Landmark",scenery)
	var m=Model.new()
	m.ring(Vector3(0,-0.6,0),0.0,0.6,0.34,GOLD,6)
	m.ring(Vector3.ZERO,0.34,0.6,0.0,Color("fff4a4"),6)
	signal_lamp=m.piece("Beacon",scenery)
	signal_lamp.material_override=signal_lamp.mesh.surface_get_material(0).duplicate()
	signal_lamp.material_override.shading_mode=BaseMaterial3D.SHADING_MODE_UNSHADED
	m=Model.new()
	for i in 12:
		var a=TAU*i/12
		m.box(Vector3(cos(a),0,sin(a)),Vector3(.09,.24,.09),Color("ffdf64"))
	glints=m.piece("Sparks",scenery)
	make_boat()
	for i in 5:
		m=Model.new()
		for side in [-1,1]:
			m.bar(Vector3.ZERO,Vector3(side*.19,.09,0),.045,WHITE)
			m.bar(Vector3(side*.19,.09,0),Vector3(side*.38,.045,.05),.035,WHITE)
		birds.append(m.piece("Gull"+str(i),scenery))
	animate()

func make_rain():
	weather=CPUParticles3D.new()
	weather.name="Rain"
	weather.position=Vector3(0,9,0)
	weather.emission_shape=CPUParticles3D.EMISSION_SHAPE_BOX
	weather.emission_box_extents=Vector3(8,.1,7)
	weather.lifetime=.98
	weather.amount=440
	weather.preprocess=1.
	weather.direction=Vector3(-.23,-1,0)
	weather.spread=3.
	weather.gravity=Vector3(-.35,-4,0)
	weather.initial_velocity_min=9.
	weather.initial_velocity_max=11.
	weather.particle_flag_align_y=true
	var drop=BoxMesh.new()
	drop.size=Vector3(.019,.31,.019)
	var mist=StandardMaterial3D.new()
	mist.shading_mode=BaseMaterial3D.SHADING_MODE_UNSHADED
	mist.albedo_color=Color("9ecdf5a0")
	mist.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA
	drop.material=mist
	weather.mesh=drop
	weather.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	scenery.add_child(weather)

func terrain():
	var rim=[]
	for i in 42: rim.append(rng.randf_range(.94,1.06))
	g.ring(Vector3(0,-.3,0),5.35,.47,4.85,Color("f7d48d"),42,rim,.94)
	g.ring(Vector3.UP*.17,4.84,.12,4.39,Color("ffe4a2"),42,rim,.94)
	g.ring(Vector3.UP*.29,4.25,.43,4.03,Color("91604d"),42,rim,.94)
	g.ring(Vector3.UP*.72,4.15,.18,3.98,island_color,42,rim,.94)
	for i in 47:
		var a=rng.randf_range(0,TAU)
		var d=rng.randf_range(4.1,4.93) if i<32 else rng.randf_range(5.6,8.8)
		var p=Vector3(cos(a)*d,.01,sin(a)*d*.95)
		if abs(p.x-.52)<.98 and p.z>0: continue
		var r=rng.randf_range(.14,.52)
		if i<32: p.y=.16
		rock(p,r)
	for i in 56:
		var a=rng.randf_range(0,TAU)
		var r=rng.randf_range(2.55,3.81)
		var p=Vector3(r*cos(a),.91,r*sin(a)*.94)
		if p.z>-.35 and abs(p.x)<2.5: continue
		if p.z>.8 and p.x>0 and port==5: continue
		if i%2==0:
			tree(p,rng.randf_range(.7,2.05))
		else:
			rock(p,.25)
	for i in 70:
		var p=Vector3(rng.randf_range(-3.3,3.3),.93,rng.randf_range(-3.1,3.1))
		if p.length()>3.8 or abs(p.x-.52)<.5: continue
		g.box(p,Vector3(.09,.1,.09),[GOLD,WHITE,RED][i%3])
	for i in 10:
		g.box(Vector3(.49+sin(.8*i)*.17,.918,1.1+i*.28),Vector3(rng.randf_range(.51,.8),.034,.24),Color("f1d098"),Vector3(0,rng.randf_range(-.19,.19),0))
	for i in 14:
		g.box(Vector3(.5,.81-i*.012,3.53+i*.225),Vector3(1.16,.13,.2),[Color("ba7548"),Color("ca8850")][i%2])
		if i%4==0:
			for x in [-.05,1.05]:
				g.ring(Vector3(x,-.1,3.53+i*.225),.078,1.14,.078,WOOD,7)
				g.ring(Vector3(x,.97,3.53+i*.225),.084,.09,.084,WHITE,7)
	# Offshore stacks, each with its own silhouette.
	for i in 10:
		var a=TAU*i/10+.18
		var p=Vector3(cos(a)*13.4,-.14,sin(a)*13.4)
		var r=rng.randf_range(.6,1.45)
		g.ring(p,r*1.45,.32,r*1.18,Color("fed38e"),9)
		g.ring(p+Vector3.UP*.18,r,.49,r*.87,Color("73586a"),9)
		g.ring(p+Vector3.UP*.67,r*.92,.13,r*.86,island_color,9)
		for k in 3:
			tree(p+Vector3((k-1)*.33,.8,k*.17),rng.randf_range(.6,1.66))

func rock(p,r):
	var c=Color("707383").lightened(rng.randf_range(0,.27))
	g.ring(p,r,r*.85,r*.81,c,6)
	g.ring(p+Vector3.UP*r*.85,r*.81,r*.44,r*.4,c.lightened(.1),6)

func tree(p,h):
	g.ring(p,.063,h*.5,.055,WOOD,6)
	var c=Color(["0f7261","25945d","086357","39a763"][rng.randi_range(0,3)])
	if port==1: c=Color(["e35428","ff9e19","ab371e"][rng.randi_range(0,2)])
	if port==6: c=Color(["58438f","4d66a0","785596"][rng.randi_range(0,2)])
	for i in 3:
		g.ring(p+Vector3.UP*h*(.17+.225*i),h*(.26-.043*i),h*.47,0,c.lightened(.07*i),7)

func house(p:Vector3,s:float,roof:Color,rot:float):
	g.frame=Transform3D(Basis(Vector3.UP,rot),p)
	g.box(Vector3(0,.55,0)*s,Vector3(1.5,1.1,1.15)*s,WHITE)
	for side in [-1,1]:
		g.box(Vector3(side*.41,1.34,0)*s,Vector3(1.1,.14,1.45)*s,roof,Vector3(0,0,-side*.59))
		g.box(Vector3(side*.755,.66,.1)*s,Vector3(.034,.44,.54)*s,INK)
		g.box(Vector3(side*.77,.66,.1)*s,Vector3(.035,.35,.4)*s,GOLD)
	g.box(Vector3(-.18,.47,.59)*s,Vector3(.46,.94,.05)*s,BLUE)
	g.box(Vector3(.42,.65,.59)*s,Vector3(.34,.38,.04)*s,INK)
	g.box(Vector3(.39,1.64,-.33)*s,Vector3(.3,.95,.3)*s,WOOD)
	g.face(Vector3(-.75,1.09,.57)*s,Vector3(0,1.62,.57)*s,Vector3(.75,1.09,.57)*s,WHITE)
	g.frame=Transform3D.IDENTITY

func railing(h:float,r:float):
	g.ring(Vector3.UP*h,r,.15,r,INK,24)
	for i in 16:
		var a=TAU*i/16
		var next=a+TAU/16
		var p=Vector3(cos(a)*r,h+.1,sin(a)*r)
		g.bar(p,p+Vector3.UP*.48,.047,INK)
		g.bar(p+Vector3.UP*.48,Vector3(cos(next)*r,h+.58,sin(next)*r),.052,INK)

func flag(p:Vector3,c:Color):
	g.bar(p,p+Vector3.UP*1.5,.048,INK)
	g.face(p+Vector3(0,1.5,0),p+Vector3(.99,1.29,0),p+Vector3(0,1.08,0),c)

func lighthouse():
	house(Vector3(-1.96,.91,.64),1.04,RED,-.32)
	house(Vector3(1.6,.91,-.85),.72,BLUE,.48)
	g.ring(Vector3.UP*.9,1.34,.24,1.22,INK,16)
	var stripe=RED if port==0 else Color("7844cb")
	for i in 5:
		var base=1.13+i*.84
		g.ring(Vector3.UP*base,1.1-i*.082,.84,1.1-(i+1)*.082,WHITE if i%2==0 else stripe,20)
		if i>0:
			g.box(Vector3(0,base+.4,1.064-i*.082),Vector3(.21,.39,.053),INK)
	g.box(Vector3(0,1.66,1.06),Vector3(.55,1.04,.15),INK)
	g.ring(Vector3.UP*5.28,.76,.23,1.08,INK,20)
	railing(5.51,1.08)
	g.ring(Vector3.UP*5.65,.674,.85,.674,Color("ffb02f") if illuminated else Color("6dcbe7"),12)
	for i in 8:
		var a=i*TAU/8
		g.box(Vector3(.68*cos(a),6.09,.68*sin(a)),Vector3(.07,.94,.07),INK)
	g.ring(Vector3.UP*6.51,.84,.13,.84,INK,20)
	g.ring(Vector3.UP*6.64,.87,.67,.11,stripe,20)
	g.ring(Vector3.UP*7.28,.065,.39,.06,INK,8)
	height=8.35

func mill():
	house(Vector3(-2,.91,.46),.89,Color("f54c28"),-.46)
	g.ring(Vector3.UP*.91,1.25,3.6,.85,WHITE,12)
	g.ring(Vector3.UP*4.5,1.12,1.38,.12,RED,12)
	g.box(Vector3(0,1.54,1.15),Vector3(.68,1.27,.13),WOOD)
	var m=Model.new()
	for i in 4:
		m.frame=Transform3D(Basis(Vector3.BACK,i*PI/2),Vector3.ZERO)
		m.box(Vector3(.0,1.33,0),Vector3(.1,2.74,.1),WOOD)
		m.box(Vector3(.22,1.74,0),Vector3(.4,1.72,.055),WHITE)
		for j in 6: m.box(Vector3(.22,1+j*.29,.045),Vector3(.44,.038,.025),WOOD)
	m.box(Vector3.ZERO,Vector3(.38,.38,.38),RED)
	blades=m.piece("Rotor",scenery)
	blades.position=Vector3(0,4.21,1.15)
	height=6.77

func village():
	for i in 5:
		var a=i*PI/4
		house(Vector3(-2.26*cos(a),.91,-1.75*sin(a)+.42),.92+float(i%2)*.27,[RED,BLUE,GOLD][i%3],.9-a*.5)
	g.ring(Vector3.UP*.91,.94,.45,.94,Color("73829b"))
	g.ring(Vector3.UP*1.36,.8,.09,.8,Color("4bd9e4"))
	g.ring(Vector3.UP*1.4,.16,2.61,.13,WHITE)
	flag(Vector3.UP*3.89,RED)
	height=6.12

func radio():
	house(Vector3(-1.64,.91,.03),1.06,BLUE,-.31)
	for side in [-1,1]:
		for z in [-1,1]:
			g.bar(Vector3(side*.95,.91,z*.95),Vector3(0,7.4,0),.15,WHITE)
	for i in 6:
		var u=1.0-.15*i
		g.box(Vector3(0,1.1+i*.98,0),Vector3(2*u,.135,2*u),[RED,INK][i%2])
		for k in 4:
			g.frame=Transform3D(Basis(Vector3.UP,PI*.5*k),Vector3.ZERO)
			g.bar(Vector3(-u,1.1+i*.98,u),Vector3(u-.15,2.08+i*.98,u-.15),.09,RED)
	g.frame=Transform3D.IDENTITY
	g.ring(Vector3.UP*6.54,.065,1.06,.065,INK)
	height=8.36

func bridge():
	for s in [-1,1]:
		g.box(Vector3(s*1.76,2.49,0),Vector3(.66,3.18,.81),RED if s<0 else BLUE)
		g.box(Vector3(s*1.76,4.1,0),Vector3(.84,.22,1),WHITE)
		flag(Vector3(s*1.76,4.21,0),GOLD)
		for i in range(-6,7):
			var x=i*.46
			var y=2.73+1.32*pow(min(abs(x/1.76),1.),2.)
			if abs(x)>1.76: y-= (abs(x)-1.76)*1.5
			g.bar(Vector3(x,1.99,s*.39),Vector3(x,y,s*.39),.046,WHITE)
			if i<6:
				var nx=x+.46
				var ny=2.73+1.32*pow(min(abs(nx/1.76),1.),2.)
				if abs(nx)>1.76: ny-=(abs(nx)-1.76)*1.5
				g.bar(Vector3(x,y,s*.39),Vector3(nx,ny,s*.39),.09,GOLD)
	g.box(Vector3(0,1.91,0),Vector3(5.94,.27,1.08),INK)
	house(Vector3(-1.62,.91,1.35),.77,RED,.12)
	height=4.23

func shipyard():
	g.box(Vector3(-.6,3.2,-.5),Vector3(.44,4.6,.44),GOLD)
	g.box(Vector3(0,5.61,-.5),Vector3(5.34,.31,.48),GOLD)
	g.box(Vector3(-.58,5.24,-.43),Vector3(1.32,.83,.79),INK)
	g.box(Vector3(-.58,5.29,0),Vector3(1.07,.48,.05),Color("74dce6"))
	for i in [-1,1]: g.bar(Vector3(2.6*i,5.74,-.5),Vector3(-.6,6.87,-.5),.064,INK)
	g.bar(Vector3(2.1,5.48,-.5),Vector3(2.1,3.96,-.5),.05,INK)
	for i in 6:
		var p=Vector3(-2.03+i%3*1.72,1.34+floor(i/3.)*.84,1.07)
		if i==5: p=Vector3(2.1,3.65,-.5)
		g.box(p,Vector3(1.63,.79,1.03),[RED,BLUE,GOLD,PINE,WHITE,RED][i])
		for j in 7: g.box(p+Vector3(j*.22-.66,0,.52),Vector3(.048,.73,.046),INK)
	height=7.79

func observatory():
	house(Vector3(1.94,.91,.23),.87,BLUE,.53)
	g.ring(Vector3.UP*.91,1.78,2.54,1.78,WHITE,20)
	railing(3.45,2.)
	for i in 7:
		g.ring(Vector3.UP*(3.59+i*.24),1.68*sqrt(1.-pow(i/7.,2.)),.24,1.68*sqrt(1.-pow((i+1)/7.,2.)),Color("4b54be"),20)
	g.bar(Vector3(-.1,4.01,0),Vector3(-1.7,5.9,1.74),.61,INK)
	g.bar(Vector3(-1.7,5.9,1.74),Vector3(-1.87,6.1,1.94),.79,GOLD)
	for i in 12:
		var a=i*TAU/12
		g.box(Vector3(1.74*cos(a),2.46,1.74*sin(a)),Vector3(.43,.75,.16),BLUE,Vector3(0,PI/2-a,0))
	height=6.52

func make_boat():
	var m=Model.new()
	m.ring(Vector3.ZERO,.67,.32,.96,RED,10,[],.43)
	m.ring(Vector3.UP*.32,.96,.085,.95,WHITE,10,[],.43)
	m.ring(Vector3.UP*.405,.78,.035,.78,WOOD,10,[],.4)
	m.bar(Vector3.UP*.37,Vector3.UP*2.38,.049,INK)
	m.face(Vector3(-.06,2.32,0),Vector3(-.88,.63,0),Vector3(-.06,.63,.08),WHITE)
	m.face(Vector3(.05,1.96,0),Vector3(.05,.64,.04),Vector3(.73,.64,0),GOLD)
	m.face(Vector3(0,2.47,0),Vector3(0,2.2,0),Vector3(-.54,2.29,0),RED)
	boat=m.piece("Courier",scenery)

func animate():
	var angle=yaw+sin(time*.24)*.07
	var target=Vector3(-cos(angle)*3.55,2.11,sin(angle)*3.55)
	camera.size=12.7*zoom
	camera.position=target+Vector3(sin(angle)*26,14.45,cos(angle)*26)
	camera.look_at(target,Vector3.UP)
	water.set_shader_parameter("tick",time)
	if blades: blades.rotation.z=time*.62
	signal_lamp.position=Vector3.UP*(height+.12*sin(time*2.6))
	signal_lamp.rotation.y=time*1.5
	signal_lamp.scale=Vector3.ONE*(1.09 if illuminated else .74)
	glints.visible=illuminated
	glints.position=signal_lamp.position
	glints.rotation.y=time
	glints.scale=Vector3.ONE*(.98+sin(time*2.3)*.17)
	var s=1.04+sin(time*.27)*.39
	boat.position=Vector3(6.45*cos(s),.065+.048*sin(time*2.1),6.64*sin(s))
	boat.rotation=Vector3(.08*sin(time*2),PI/2-s,.035*cos(time*2))
	for i in birds.size():
		var a=time*.32+i*.34
		birds[i].position=Vector3(cos(a)*5.11,5.1+sin(i*4.)*.41+cos(a+i)*.32,sin(a)*3.8)
		birds[i].rotation=Vector3(.13*sin(time*5+i),-a,.24*sin(time*3.+i))

func _process(delta):
	if Engine.is_editor_hint(): return
	time+=delta
	animate()
