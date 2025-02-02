extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	if Input.is_action_just_released("enter"):
		await end()
		get_tree().change_scene_to_file("res://Tutorial.tscn")
func start():
	await get_tree().create_timer(0.5).timeout
	visible = true
	await get_tree().create_timer(0.5).timeout
	$Transition.open()
	$Music.playing = true
	await get_tree().create_timer(0.2).timeout
	await get_tree().create_timer(0.5).timeout
func end():
	$Transition.close()
	$Music.fade()
	await get_tree().create_timer(1).timeout 
