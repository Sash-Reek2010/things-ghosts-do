extends Area2D

var player_nearby = false
var is_requesting = false

func _ready():
	$Label.visible=false
	
func _on_body_entered(body):
	player_nearby=true
	$Label.visible=true
	
func _on_body_exited(body):
	player_nearby=false
	$Label.visible=false

func _process(delta):
	if player_nearby and Input.is_action_just_pressed("ui_accept"):
		talk()

func talk():
	if is_requesting:
		return
	is_requesting = true
	$HTTPRequest.request("https://uselessfacts.jsph.pl/api/v2/facts/random?language=en")
	
func _on_http_request_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray):
	var json = JSON.parse_string(body.get_string_from_utf8())
	print(body.get_string_from_utf8())
	if json == null:
		show_dialogue("The Eye loathes your impatience!")
		return
	var fact = json["text"]
	show_dialogue("I shall bestow upon you the knowledge of gods" + "\"" + fact + "\"")

func show_dialogue(text: String):
	$Label.visible = true
	$Label.text = text
	$DialogueTimer.start(4.0)

func _on_dialogue_timer_timeout():
	$Label.text = "Press E to talk to The Eye"
	is_requesting = false
