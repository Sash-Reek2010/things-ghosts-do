extends Area2D

var player_nearby = false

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
	$HTTPRequest.request("https://zenquotes.io/api/random")
func _on_http_request_completed(result, response_code, headers, body):
	var json = JSON.parse_string(body.get_string_from_utf8())
	var quote = json[0]["q"]
	show_dialogue("I shall bestow upon you the knowledge of gods" + "\"" + quote + "\"")

func show_dialogue(text: String):
	$Label.visible = true
	$Label.text = text
	await get_tree().create_timer(4.0).timeout
	$Label.text = "Press E to talk"
	

func _on_area_entered(area: Area2D) -> void:
	pass # Replace with function body.


func _on_area_exited(area: Area2D) -> void:
	pass # Replace with function body.
