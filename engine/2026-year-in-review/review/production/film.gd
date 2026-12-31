# Run with --script and --fixed-fps 30. Capture the real game in an offscreen
# viewport so both aspect ratios work on a laptop screen.
extends SceneTree

const FPS=30
const CUTS=[
	[0,0,"BEACON RUN","2026\nYear in Review","Eight islands tell the story of Blazium Engine.",""],
	[5,0,"JANUARY – MARCH","First Light","We repaired our streaming tools and added ENet servers and remote console access.","Tune the harbor radio"],
	[14,1,"APRIL","Copper Mill","We split the SDK into smaller modules. BigNum lets the mill produce more power than a 64-bit float can hold.","Turn the sails"],
	[23,2,"MAY – JUNE","Pilot Village","The courier has a parcel. On a clear day our planner picks the boat.","Plan a delivery"],
	[34,-1,"INSIDE THE EDITOR","Autowork","We can test both routes before shipping the game.","3 tests    /    20 assertions passed"],
	[41,3,"JULY – AUGUST","Signal Peak","Remote Control gave us a way to start games and read logs from the command line.","Pack the radio signal as JSON"],
	[50,4,"SEPTEMBER 12–13","The Crossing","We brought our modules from blazium-dev to blazium_4.8. New projects now start on 4.8.","Read the YAML manifest"],
	[60,-2,"INSIDE THE EDITOR","Studio Split","We can edit the lighthouse and observatory side by side. Each scene has its own undo history.","Harbor    /    Starwatch"],
	[68,5,"OCTOBER – NOVEMBER","Port Relay","We added Steam Workshop and web portal exports to both branches. The 4.3 line also got a PlayStation 2 exporter.","Count the other islands in SQLite"],
	[77,6,"DECEMBER","Starwatch","AI Context fits game state into a prompt. Here it reads the beacons we’ve lit. No model is running.","Build a prompt locally"],
	[86,7,"DECEMBER 24, 2026","We deforked.","Blazium left Godot’s GitHub fork network. We kept our history and became an independent repository.","Light the last beacon"],
	[96,7,"DECEMBER 29","Blazium 4.8","We built Beacon Run with 0.9.198. Existing 4.3 projects can stay on 0.6.1001.","Built on Godot"],
	[102,7,"2026 YEAR IN REVIEW","Play Beacon Run","Explore all eight islands and download the project.","blazium.app/news/2026-year-in-review"]
]
const DURATION=108
const MINT=Color("8effd2")
const GOLD=Color("ffdc75")
const WHITE=Color("fbfaf2")
var target:SubViewport
var game
var stage:Control
var output:String
var short=false
var preview=false
var width:int
var height:int
var chapter=-1
var detail:Label
var title:Label
var when:Label
var stamp:Label
var progress:ColorRect
var shots=[]
var dimmer:ColorRect
var words:Control
var curtain:ColorRect
var regular
var bold
var header:Label
var frame_index=0

func _initialize():
	call_deferred("record")

func place(node,parent,x,y,w,h):
	parent.add_child(node)
	node.position=Vector2(x,y)
	node.size=Vector2(w,h)
	return node

func label(parent,x,y,w,h,size,ink,strong=false):
	var item=Label.new()
	item.add_theme_font_override("font",bold if strong else regular)
	item.add_theme_font_size_override("font_size",size)
	item.add_theme_color_override("font_color",ink)
	item.add_theme_constant_override("line_spacing",4)
	item.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
	return place(item,parent,x,y,w,h)

func fill(parent,x,y,w,h,ink):
	var r=ColorRect.new()
	r.color=ink
	return place(r,parent,x,y,w,h)

func overlay():
	var plane=CanvasLayer.new()
	target.add_child(plane)
	stage=place(Control.new(),plane,0,0,width,height)
	var fade=GradientTexture2D.new()
	fade.gradient=Gradient.new()
	fade.fill_to=Vector2.DOWN if short else Vector2.RIGHT
	if short:
		fade.gradient.offsets=PackedFloat32Array([0,.12,.39,.57,.66,1])
		fade.gradient.colors=PackedColorArray([Color("041527ea"),Color("061a3233"),Color("061a3200"),Color("041527b9"),Color("05182cfc"),Color("05182c")])
	else:
		fade.gradient.offsets=PackedFloat32Array([0,.21,.35,.56,1])
		fade.gradient.colors=PackedColorArray([Color("041527"),Color("05182cf9"),Color("061d35c9"),Color("05182c00"),Color("05182c00")])
	var fog=TextureRect.new()
	fog.texture=fade
	fog.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	place(fog,stage,0,0,width,height)
	dimmer=fill(stage,0,0,width,height,Color("051628c7"))
	for source in ["editor-results","editor-split"]:
		var shot=TextureRect.new()
		shot.texture=ImageTexture.create_from_image(Image.load_from_file(output+"/"+source+".png"))
		shot.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
		shot.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		if short:place(shot,stage,40,148,730,589)
		else:place(shot,stage,590,62,800,676)
		shots.append(shot)
	var x=56 if short else 68
	var y=80 if short else 53
	var logo=TextureRect.new()
	logo.texture=load("res://art/blazium.svg")
	logo.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	place(logo,stage,x,y,49,49)
	header=label(stage,x+64,y+8,470,50,27,WHITE,true)
	header.text="Blazium Engine"
	words=place(Control.new(),stage,x,0,width,height)
	var space=641 if short else 507
	when=label(words,1,0,space,45,27 if short else 23,MINT,true)
	title=label(words,-2,0,space+46,205,70,WHITE,true)
	detail=label(words,1,0,space,225,34 if short else 30,WHITE)
	stamp=label(words,1,0,space+44,92,29 if short else 25,GOLD,true)
	progress=fill(stage,0,height-7,1,7,MINT)
	curtain=fill(stage,0,0,width,height,Color("04172a"))

func change(id):
	chapter=id
	var info=CUTS[id]
	var port=info[1]
	if port>=0 and id<=10:
		game.jump(port)
	dimmer.visible=port<0
	for j in shots.size():shots[j].visible=port==-1-j
	when.text=info[2]
	title.text=info[3]
	title.add_theme_font_size_override("font_size", (69 if short else 59) if id==0 or id==12 else (75 if short else 66))
	detail.text=info[4]
	stamp.text=info[5]
	title.position.y=48
	detail.position.y=(224 if short else 207) if id==0 else 160
	stamp.position.y=366 if short else 386
	if id in [4,12]:stamp.position.y=310
	if id==0:stamp.position.y=370

func tick(sec):
	var id=0
	for j in CUTS.size():
		if sec>=CUTS[j][0]: id=j
	if id!=chapter: change(id)
	var elapsed=sec-CUTS[id][0]
	var end=CUTS[id+1][0] if id+1<CUTS.size() else DURATION
	var remain=end-sec
	var port=CUTS[id][1]
	var scene=game.harbor
	var step=elapsed/(end-CUTS[id][0])
	if port>=0 and id>0 and id<=10 and elapsed>=2.6 and not game.acted:
		game.signal_here()
		stamp.text=game.book.records[port]
		if port==3: stamp.text="JSON    /    Radio channel 16"
		if port==4: stamp.text="4.8 base    /    0.9.x releases"
		if port==6: stamp.text="2 messages    /    35 of 96 tokens"
		if port==7: stamp.text="All eight beacons lit"
	if id==3 and elapsed>=5.6 and not scene.storm:
		game.signal_here()
		detail.text="Now the weather turns. Walking costs less than sailing, so the courier takes the road."
		stamp.text=game.book.records[2]
	if port<0:
		var card=shots[-1-port]
		card.position.y=(148 if short else 62)+14*pow(max(0.,1.-elapsed/.45),2.)
	scene.time=sec
	var angle=.46+(.8*step-.4)*(-1 if id%2 else 1)
	if id in [10,11,12]:angle=.16+(sec-86.)*.048
	scene.yaw=angle
	scene.animate()
	var camera=scene.camera
	var center=Vector3(0,.30 if short else 2.16,0)
	if short:center=Vector3(0,-1.65,0)
	else:center+=Vector3(-cos(angle)*3.98,0,sin(angle)*3.98)
	var ratio=(1.-min(elapsed/.85,1.))
	camera.size=(21.35 if short else 13.3)+1.6*ratio*ratio
	camera.position=center+Vector3(sin(angle)*25,14.1+1.3*sin(sec*.54),cos(angle)*25)
	camera.look_at(center,Vector3.UP)
	words.position.y=(762 if short else 187)+23*pow(max(0.,1.-elapsed/.42),2.)
	words.modulate.a=clamp(elapsed/.17,0.,1.)
	progress.size.x=width*sec/DURATION
	curtain.color.a=max(clamp(1.-elapsed/.18,0.,1.),clamp(1.-remain/(.45 if id==12 else .13),0.,1.))

func record():
	output=OS.get_environment("SHOTS")
	short=OS.get_environment("FORMAT")=="portrait"
	preview=OS.get_environment("PROOF")=="1"
	width=810 if short else 1440
	height=1440 if short else 810
	target=SubViewport.new()
	target.size=Vector2i(1080,1920) if short else Vector2i(1920,1080)
	target.size_2d_override=Vector2i(width,height)
	target.size_2d_override_stretch=true
	target.render_target_update_mode=SubViewport.UPDATE_ALWAYS
	target.msaa_3d=Viewport.MSAA_4X
	root.add_child(target)
	game=load("res://BeaconRun.tscn").instantiate()
	target.add_child(game)
	game.set_process(false)
	game.harbor.set_process(false)
	game.deck.visible=false
	regular=game.deck.REG
	bold=game.deck.BOLD
	overlay()
	var file
	var name="portrait" if short else "landscape"
	if not preview:file=FileAccess.open(output+"/"+name+".rgb",FileAccess.WRITE)
	for i in (DURATION if preview else FPS*DURATION):
		var sec=i+.5 if preview else i/float(FPS)
		tick(sec)
		await RenderingServer.frame_post_draw
		if preview:
			if i in [2,10,18,26,31,38,45,55,64,72,82,91,99,105]:
				print("proof ",i," ",title.get_line_count()," ",detail.get_line_count()," ",stamp.get_line_count())
				target.get_texture().get_image().save_png(output+"/"+name+str(i)+".png")
		else:
			var frame=target.get_texture().get_image()
			frame.convert(Image.FORMAT_RGB8)
			file.store_buffer(frame.get_data())
			if i%300==0: print(name," ",sec)
	if file: file.close()
	quit()
