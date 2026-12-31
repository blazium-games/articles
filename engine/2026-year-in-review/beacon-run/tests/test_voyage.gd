extends AutoworkTest

const Book = preload("res://logbook.gd")

func test_courier_changes_route_with_the_weather():
	var book=Book.new()
	assert_eq(book.plan_route(false), "GOAP  /  Calm  ·  Sail then Dock")
	assert_eq(book.plan_route(true), "GOAP  /  Storm  ·  Walk")
	book.close()

func test_repeat_visits_do_not_duplicate_beacons():
	var book=Book.new()
	assert_string_contains(book.run(0), "16")
	assert_string_contains(book.run(0), "17")
	assert_string_contains(book.run(3), "17")
	assert_string_contains(book.run(5), "2 other signals")
	assert_eq(book.records.size(),3)
	book.close()

func test_all_eight_ports():
	var book=Book.new()
	for i in 8:
		var output=book.run(i)
		assert_true(output.length()>0 and output!="Logbook write failed")
	assert_string_contains(book.records[1], "330")
	assert_string_contains(book.records[4], "4.8")
	assert_string_contains(book.records[6], "96 tokens")
	assert_string_contains(book.records[7], "8 of 8")
	assert_eq(book.records.size(),8)
	book.close()
