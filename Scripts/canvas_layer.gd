extends CanvasLayer

func _ready():
	visible = false

func _process(delta):
	if Input.is_action_just_pressed("ui_cancel"):
		visible = !visible
		get_tree().paused = visible

func _on_button_pressed():
	get_tree().quit()
