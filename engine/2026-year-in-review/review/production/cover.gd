# Keep the title within the central strip visible in the Hub's news banner.
extends SceneTree
func _initialize():
	call_deferred("capture")

func capture():
	var game=load("res://BeaconRun.tscn").instantiate()
	root.add_child(game)
	game.entry_time=1.
	game.harbor.time=3.8
	var deck=game.deck
	for item in deck.stage.get_children():
		if not item is TextureRect or item.position!=Vector2.ZERO: item.hide()
	deck.label("2026    /    YEAR IN REVIEW",62,346,570,40,26,deck.MINT,true)
	deck.label("Beacon Run",56,384,652,97,82,deck.PAPER,true)
	for i in 5: await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(OS.get_environment("COVER"))
	quit()
