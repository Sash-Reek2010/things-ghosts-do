extends Area2D

var player_nearby = false

func _ready():
	$Label.visible=false
	
func _on_body_entered(body):
	player_nearby=true
	$Label.visibile=true
	
func _on_body_exited(body):
	player_nearby=false
	$Label.visible=false

func _process(delta):
	if player_nearby and Input.is_action_just_pressed("ui_accept"):
		talk()
		
func talk():
	pass
