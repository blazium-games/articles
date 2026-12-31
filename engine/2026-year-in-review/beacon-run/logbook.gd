extends RefCounted
# Each port runs local engine code. No accounts, model downloads or network traffic.
var db := SQLiteDatabase.new()
var settings := DotIniFile.new()
var records := {}
var calls := {}

func _init():
	var port = SQLiteColumnSchema.create("port", TYPE_INT, null, true, true, true, true)
	var entry = SQLiteColumnSchema.create("entry", TYPE_STRING)
	db.create_table("signals", [port, entry]).execute([])

func close():
	if db:
		db.get_sqlite().close()
		db=null

func run(i:int) -> String:
	var n: int = calls.get(i, 0) + 1
	calls[i] = n
	var message := ""
	match i:
		0:
			settings.set_value("harbor", "channel", str(16 + n - 1))
			message = "DotINI  /  Channel %s is open." % settings.get_value("harbor","channel","?")
		1:
			var power = BlaziumBigNum.from_string("2.5e150").mul(BlaziumBigNum.from_string("%de180" % n))
			message = "BigNum  /  %.2f × 10^%d units of power" % [power.get_mantissa(),power.get_exponent()]
		2:
			message = plan_route(n % 2 == 0)
		3:
			var packet = JSONFile.minify_text(JSON.stringify({"channel":int(settings.get_value("harbor","channel","16")), "signal":n},"  "))
			message = "JSONFile  /  %s" % packet
		4:
			var spec = YAML.parse("line: '4.8'\nproduct: '0.9.x'\nspan: %d" % n)
			message = "YAML  /  %s base  ·  %s release  ·  span %d" % [spec.line,spec.product,spec.span]
		5:
			var result = db.create_query("SELECT COUNT(*) AS total FROM signals").execute([])
			message = "SQLite  /  %d other signals in the log" % (int(result.get_result()[0]["total"]) - int(records.has(5)))
		6:
			var ctx := AIContext.new()
			ctx.set_token_budget(96)
			ctx.set_system_prompt("You guide the island courier.")
			var messages = ctx.build_chat_messages("Which beacon is next?", {"lit":records.keys(),"port":"Starwatch"})
			message = "AI Context  /  %d messages  ·  %d of 96 tokens" % [messages.size(),ctx.get_last_token_count()]
		7:
			message = "SQLite  /  %d of 8 beacons glowing" % (records.size()+int(not records.has(i)))
	if not records.has(i):
		var saved=db.insert_row("signals",{"port":i+1,"entry":message}).execute([])
		if saved.get_error_code()!=0: return "Logbook write failed"
	records[i]=message
	return message

func plan_route(storm: bool) -> String:
	var goal := BlaziumGoapGoal.new()
	goal.desired_state={"delivered":true}
	var launch := BlaziumGoapAction.new()
	launch.name="Sail"
	launch.effects={"afloat":true}
	var dock := BlaziumGoapAction.new()
	dock.name="Dock"
	dock.preconditions={"afloat":true}
	dock.effects={"delivered":true}
	var road := BlaziumGoapAction.new()
	road.name="Walk"
	road.cost=1 if storm else 5
	road.effects={"delivered":true}
	var planner := BlaziumGoapActionPlanner.new()
	var actions:Array[BlaziumGoapAction]=[launch,dock,road]
	planner.set_actions(actions)
	var plan = planner.get_plan(goal,{})
	var steps := PackedStringArray()
	for action in plan:
		if action is BlaziumGoapAction: steps.append(action.name)
	for action in actions: action.free()
	goal.free()
	return "GOAP  /  " + ("Storm" if storm else "Calm") + "  ·  " + " then ".join(steps)
