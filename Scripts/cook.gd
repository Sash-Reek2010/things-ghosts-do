extends Area2D

var player_nearby = false
var is_requesting = false

func _ready():
	$Label.visible = false

func _on_body_entered(body):
	player_nearby = true
	$Label.visible = true

func _on_body_exited(body):
	player_nearby = false
	$Label.visible = false

func _process(delta):
	if player_nearby and Input.is_action_just_pressed("ui_accept"):
		talk()

func talk():
	if is_requesting:
		return
	is_requesting = true
	var terms = ["ghost", "witch", "dark", "mystery", "cursed", "shadow", "bones", "spook", "scary", "haunted", "spider"]
	var random_term = terms[randi() % terms.size()]
	$HTTPRequest.request("https://world.openfoodfacts.org/cgi/search.pl?search_terms=" + random_term + "&json=1&page_size=10")

func _on_http_request_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray):
	var json = JSON.parse_string(body.get_string_from_utf8())
	if json == null or json["products"].size() == 0:
		show_dialogue("Skelly The Cook is cooking")
		return
	var random_index = randi() % json["products"].size()
	var recipe = json["products"][random_index]["product_name"]
	show_dialogue("Today's recipe: " + recipe)

func show_dialogue(text: String):
	$Label.visible = true
	$Label.text = text
	$DialogueTimer.start(4.0)

func _on_dialogue_timer_timeout():
	$Label.text = "Press E to talk to Skelly The Cook"
	is_requesting = false
