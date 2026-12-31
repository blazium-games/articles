extends Node3D

# Month, island, feature, field note, action. Keep the notes short enough for the overlay.
const CHART = [
	["January – March","First Light","Streams and servers","We repaired the streaming integrations and added ENet and remote console modules. Tune the harbor radio with DotINI.","Tune the radio"],
	["April","Copper Mill","Data and tools","Smaller modules replaced the old SDK. Spin the mill to multiply two numbers far beyond an ordinary float with BlaziumBigNum.","Power the mill"],
	["May – June","Pilot Village","Planning a route","A courier can walk or sail. The GOAP planner weighs the costs. Run it again to change the weather and see a different route.","Plan a delivery"],
	["July – August","Signal Peak","Editor automation","Remote Control let the CLI drive the editor. Here JSONFile compacts a radio message locally. No network is needed.","Pack a signal"],
	["September","The Crossing","A second engine line","We carried our modules to 4.8 on September 12. Read the new branch and release pair from a YAML manifest.","Read the manifest"],
	["October – November","Port Relay","Shipping games","Steam Workshop and web portals gave games more ways to reach players. Count the other beacons in this run’s SQLite database.","Check the cargo"],
	["December 13 – 14","Starwatch","Local AI","AI Context can fit game state into a limited prompt. Build one from your route and see its token estimate. No model is running.","Build a prompt"],
	["December 24","Free Harbor","An independent repo","Blazium left Godot’s GitHub fork network with its history intact. Light the last beacon to see how much of the route you covered.","Light the beacon"]
]
# Optional longer notes for people exploring the project without the article.
const NOTES = [
	["Streams, servers and a radio", "In March we repaired Twitch, Kick, OBS, IRC and Crowd Control. We also added ENet server and remote console modules. These tools let a game respond to chat or an operator reach a live server.", "The radio stays offline. Tune it twice to pick channel 17, then visit Signal Peak on island 4 to send that value to the JSON formatter."],
	["Smaller native modules", "In April we split the Blazium SDK into smaller modules. We added helpers for ENV, INI and CSV data, rebuilt SQLite support and introduced large-number arithmetic for incremental games.", "The first spin multiplies 2.5 × 10¹⁵⁰ by 10¹⁸⁰. BigNum stores the result as a mantissa and an exponent. Run it again to double the first result."],
	["A choice the game can test", "On the 4.3 line we built a goal-oriented planner, Multiuser editing and Autowork. We also integrated Steam for sign-in, stats, inventory and achievements. Version 0.6.x began in May.", "Sailing and docking cost one point each. Walking costs five on a calm day and one in a storm. Try both. Autowork checks both routes in test_voyage.gd."],
	["Working inside the editor", "Asset Tags and Semantic Search help find art. ColdStorage brought version control to the editor. JustAMCP gave coding agents access to projects, and Remote Control let command-line tools start a game and read its logs.", "Pack the channel and signal number with JSONFile. In the editor, open the Blazium menu to find module tools such as Autowork and Multiuser."],
	["From 4.3 to 4.8", "We brought our modules to blazium_4.8 on September 12 and 13. By September 24, ColdStorage, TownSDK and Warcry were specific to 4.8. In October we chose 4.8 for Hub and agent tooling.", "Read the year-end branch pairing using YAML. In Studio Split, open Harbor and Starwatch side by side. Each scene keeps its own undo history."],
	["Different ways to publish", "Steam Workshop came to both lines. We added Steam networking on 4.8 and a PlayStation 2 exporter on 4.3. We also built web portal exports, interactive DVD tools, wallpapers and screensavers.", "Port Relay queries SQLite for the other islands you’ve lit. Repeat an action elsewhere, then check again. Each island only gets one row."],
	["Game state and local AI", "On 4.8 we integrated llama.cpp for local language models and sherpa-onnx for speech. AI Controller lets a developer set the moves available to an AI player. AI Context assembles the information it can use.", "Build a prompt from the current port and lit beacons. Starwatch shows the estimated token cost. The game runs without a model or a microphone."],
	["An independent repository", "On December 24, 2026, we deforked Blazium. The repository left Godot’s GitHub fork network and kept its commit history. The project describes the Engine as built on Godot.", "Start new projects on 4.8 with 0.9.198. For existing 4.3 projects, 0.6.1001 is the year-end release. Use matching export templates and test upgrades on a copy."]
]
const Logbook=preload("res://logbook.gd")
const INTERVAL=9.0
@onready var harbor=$Harbor
@onready var deck=$Deck
var book = Logbook.new()
var index=0
var automatic=false
var clock=0.0
var acted=false
var done=false
var dragging=false
var movement=0.0
var entry_time=0.0
# Keep a strong reference to the optional web player's command callback.
var browser
var web_hook

func _ready():
	deck.build(self)
	if OS.has_feature("web"):
		var window=JavaScriptBridge.get_interface("window")
		if window.beaconArticle:
			browser=window
			web_hook=JavaScriptBridge.create_callback(web_command)
			browser.beaconCommand=web_hook
	show_port(0)
	if "--autoplay" in OS.get_cmdline_user_args():
		toggle_auto()

func web_command(args):
	match args[0]:
		"toggle": toggle_auto()
		"restart":
			done=true
			automatic=false
			toggle_auto()
		"suspend":
			get_tree().paused=true
			RenderingServer.render_loop_enabled=false
		"resume":
			get_tree().paused=false
			RenderingServer.render_loop_enabled=true

func _exit_tree():
	book.close()

func show_port(id:int):
	index=posmod(id,CHART.size())
	clock=0.
	entry_time=0.
	acted=false
	done=false
	harbor.illuminated=book.records.has(index)
	harbor.yaw=.46
	harbor.storm=index==2 and book.calls.get(2,0)>0 and book.calls[2]%2==0
	harbor.port=index
	refresh()

func refresh():
	deck.sync(CHART[index],index,book.records,automatic,done)
	if browser:
		browser.reportBeaconState(index,automatic,done)

func signal_here():
	deck.notes(false)
	var result=book.run(index)
	if index==2: harbor.storm=book.calls[2]%2==0
	acted=true
	harbor.illuminated=true
	if index in [0,2,7]: harbor.rebuild()
	refresh()
	deck.celebrate(index==7 and book.records.size()==8)
	print("Beacon ", index+1, "  ",result)

func toggle_notes():
	automatic=false
	deck.notes(not deck.panel.visible)
	refresh()

func toggle_auto():
	deck.notes(false)
	if done:
		book.close()
		book=Logbook.new()
		show_port(0)
	automatic=not automatic
	refresh()

func skip_port(step):
	automatic=false
	show_port(index+step)

func jump(id):
	automatic=false
	show_port(id)

func _process(delta):
	entry_time+=delta
	harbor.zoom=1.+.17*pow(1.-min(1.,entry_time/.85),3.)
	if automatic:
		clock+=delta
		if clock>3.4 and not acted: signal_here()
		if clock>=INTERVAL:
			if index==CHART.size()-1:
				automatic=false
				done=true
				refresh()
			else: show_port(index+1)
	deck.advance(delta,clock/INTERVAL,harbor.camera.unproject_position(harbor.signal_lamp.global_position))

func _input(event):
	if dragging and event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT and not event.pressed:
		dragging=false
		if movement<10 and event.position.x>525 and get_viewport().gui_get_hovered_control()==null:
			signal_here()

func _unhandled_input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_RIGHT, KEY_D: skip_port(1)
			KEY_LEFT, KEY_A: skip_port(-1)
			KEY_SPACE: toggle_auto()
			KEY_N: toggle_notes()
			KEY_ENTER, KEY_E: signal_here()
			KEY_R: jump(0)
			KEY_1, KEY_2, KEY_3, KEY_4, KEY_5, KEY_6, KEY_7, KEY_8: jump(event.keycode-KEY_1)
	if event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging=true
			movement=0.
	if dragging and event is InputEventMouseMotion:
		harbor.yaw-=event.relative.x*.006
		movement+=abs(event.relative.x)
