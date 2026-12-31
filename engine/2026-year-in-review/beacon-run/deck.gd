extends CanvasLayer

const REG=preload("res://art/Inter.ttf")
const BOLD=preload("res://art/Inter-SemiBold.ttf")
const PAPER=Color("f7f7ee")
const MINT=Color("8effd2")
const SUN=Color("ffdc75")
const DARK=Color("0b2137")
var stage:Control
var title:Label
var date:Label
var feature:Label
var copy:Label
var result:Label
var count:Label
var action:Button
var play:Button
var bars=[]
var progress:ColorRect
var spark=[]
var burst=10.
var full=false
var active=0
var panel:Panel
var more:Button
var heading:Label
var history:Label
var activity:Label

func rect(node,x,y,w,h):
	stage.add_child(node)
	node.position=Vector2(x,y)
	node.size=Vector2(w,h)
	if not node is BaseButton: node.mouse_filter=Control.MOUSE_FILTER_IGNORE
	return node

func label(value,x,y,w,h,px,ink=PAPER,strong=false):
	var el=Label.new()
	el.text=value
	el.add_theme_font_override("font",BOLD if strong else REG)
	el.add_theme_font_size_override("font_size",px)
	el.add_theme_color_override("font_color",ink)
	el.vertical_alignment=VERTICAL_ALIGNMENT_CENTER
	return rect(el,x,y,w,h)

func style(color,radius):
	var panel=StyleBoxFlat.new()
	panel.bg_color=color
	panel.set_corner_radius_all(radius)
	return panel

func button(value,x,y,w,h,bg,ink,fn):
	var b=Button.new()
	b.text=value
	b.focus_mode=Control.FOCUS_NONE
	b.mouse_default_cursor_shape=Control.CURSOR_POINTING_HAND
	for k in ["normal","hover","pressed"]:
		var c=bg
		if k=="hover": c=c.lightened(.14)
		if k=="pressed": c=c.darkened(.12)
		b.add_theme_stylebox_override(k,style(c,12))
	for k in ["font_color","font_hover_color","font_pressed_color","font_focus_color"]:
		b.add_theme_color_override(k,ink)
	b.add_theme_font_override("font",BOLD)
	b.add_theme_font_size_override("font_size",20)
	b.pressed.connect(fn)
	return rect(b,x,y,w,h)

func build(game):
	stage=Control.new()
	add_child(stage)
	stage.size=Vector2(1440,810)
	stage.mouse_filter=Control.MOUSE_FILTER_IGNORE
	var shade=TextureRect.new()
	var fade=GradientTexture2D.new()
	fade.gradient=Gradient.new()
	fade.gradient.offsets=PackedFloat32Array([0,.25,.44,.56,1])
	fade.gradient.colors=PackedColorArray([Color("051629fe"),Color("051a30f6"),Color("0621398e"),Color("07243900"),Color("07243900")])
	shade.texture=fade
	shade.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	rect(shade,0,0,1440,810)
	var logo=TextureRect.new()
	logo.texture=preload("res://art/blazium.svg")
	logo.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	rect(logo,57,46,46,46)
	label("Blazium Engine",117,45,250,45,24,PAPER,true)
	label("2026",324,45,100,45,23,MINT)
	date=label("",61,164,490,34,22,MINT,true)
	title=label("",57,207,660,88,72,PAPER,true)
	feature=label("",61,313,490,39,26,SUN,true)
	copy=label("",61,367,456,148,22,PAPER)
	copy.vertical_alignment=VERTICAL_ALIGNMENT_TOP
	copy.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
	copy.add_theme_constant_override("line_spacing",5)
	action=button("",61,532,250,60,MINT,DARK,game.signal_here)
	more=button("Field notes",326,532,174,60,Color("234963"),PAPER,game.toggle_notes)
	result=label("",61,608,595,44,20,MINT,true)
	count=label("",61,678,310,38,20,PAPER,true)
	var footer=TextureRect.new()
	var floor_fade=GradientTexture2D.new()
	floor_fade.fill_to=Vector2(0,1)
	floor_fade.gradient=Gradient.new()
	floor_fade.gradient.colors=PackedColorArray([Color("06193200"),Color("041c36ed")])
	footer.texture=floor_fade
	footer.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	rect(footer,0,630,1440,180)
	stage.move_child(footer,1)
	var hint=label("Drag to orbit   /   Tap the island to interact",878,674,493,42,18,PAPER,true)
	hint.horizontal_alignment=HORIZONTAL_ALIGNMENT_RIGHT
	hint.add_theme_color_override("font_shadow_color",DARK)
	hint.add_theme_constant_override("shadow_offset_x",1)
	hint.add_theme_constant_override("shadow_offset_y",2)
	for i in 8:
		var b=button(str(i+1),61+i*72,724,62,50,DARK,PAPER,game.jump.bind(i))
		b.tooltip_text=game.CHART[i][1]
		bars.append(b)
	button("Previous",865,724,148,50,DARK,PAPER,game.skip_port.bind(-1))
	play=button("Autoplay",1025,724,186,50,SUN,DARK,game.toggle_auto)
	button("Next",1223,724,148,50,DARK,PAPER,game.skip_port.bind(1))
	progress=rect(ColorRect.new(),0,803,0,7)
	progress.color=SUN
	for i in 64:
		var bit=rect(ColorRect.new(),0,0,7,12)
		bit.color=[MINT,SUN,PAPER,Color("fe7462")][i%4]
		bit.visible=false
		spark.append(bit)

	panel=rect(Panel.new(),695,119,675,542)
	panel.add_theme_stylebox_override("panel",style(Color("061c31f8"),20))
	panel.mouse_filter=Control.MOUSE_FILTER_STOP
	var marker=label("BLAZIUM ENGINE     /     2026",731,145,560,35,18,MINT,true)
	heading=label("",730,194,615,52,34,PAPER,true)
	history=label("",732,267,598,189,23,PAPER)
	var sub=label("PROJECT NOTES",732,461,560,30,18,SUN,true)
	activity=label("",732,502,598,146,22,PAPER)
	for block in [history,activity]:
		block.vertical_alignment=VERTICAL_ALIGNMENT_TOP
		block.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
		block.add_theme_constant_override("line_spacing",4)
	for el in [marker,heading,history,sub,activity]:
		el.reparent(panel,true)
	notes(false)

func notes(open:bool):
	panel.visible=open
	more.text="Close notes" if open else "Field notes"

func sync(item,id,logs,auto,finished):
	active=id
	var entry=owner.NOTES[id]
	heading.text=entry[0]
	history.text=entry[1]
	activity.text=entry[2]
	date.text="%02d / 08     %s" % [id+1,item[0]]
	title.text=item[1]
	title.add_theme_font_size_override("font_size",62 if item[1].length()>11 else 72)
	feature.text=item[2]
	copy.text=item[3]
	action.text=item[4] if not logs.has(id) else ("Change weather" if id==2 else "Run again")
	play.text="Replay tour" if finished else ("Pause" if auto else ("Resume" if owner and owner.clock>0 else "Autoplay"))
	count.text="Beacon Run    ·    %d / 8 lit" % logs.size()
	result.text=logs.get(id,"")
	if id==7 and logs.size()==8: result.text="All eight beacons lit. Welcome home!"
	if finished and logs.size()<8: result.text="Tour finished. Visit the unlit islands to complete the log."
	for j in 8:
		var bg=MINT if j==id else (Color("215f63") if logs.has(j) else DARK)
		bars[j].add_theme_stylebox_override("normal",style(bg,12))
		bars[j].add_theme_color_override("font_color",DARK if j==id else PAPER)
		bars[j].text=str(j+1)+(" ·" if logs.has(j) else "")

func celebrate(final):
	burst=0.
	full=final

func advance(delta,ratio,at):
	progress.size.x=1440.*clamp(ratio,0.,1.)
	if burst>2.0:return
	burst+=delta
	for i in spark.size():
		var bit=spark[i]
		var duration=1.8 if full else 1.1
		var f=burst/duration
		bit.visible=f<1.0 and (full or i<26)
		if not bit.visible:continue
		var r=85+i*37%125
		var dir=Vector2.from_angle(i*2.399)
		bit.position=at+dir*r*f*(2.7 if full else 1.0)+Vector2.DOWN*f*f*(580 if full else 145)
		bit.rotation=f*11+i
		bit.modulate.a=min(1.,3.*(1.-f))
