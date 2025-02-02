extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_area_2d_area_entered(area):
	
	pass # Replace with function body.


func _on_area_2d_2_area_entered(area):
	pass # Replace with function body.


func _on_area_2d_body_entered(body):
	pass # Replace with function body.
	$Noise.play2()
	await end()
	get_tree().change_scene_to_file("res://SelectionScreen.tscn")
	Global.library = false
	Global.round = 0
	Global.ports = [0,0,0,0,0]

func _on_area_2d_2_body_entered(body):
	pass # Replace with function body.
	$Noise.play2()
	await end()
	get_tree().change_scene_to_file("res://Library.tscn")
	Global.library = true
	Global.ports = [0,0,0,0,0]
func start():
	await get_tree().create_timer(0.5).timeout
	visible = true
	await get_tree().create_timer(0.5).timeout
	$Transition.open()
	$Music.playing = true
	$Player.stopped = false
func end():
	$Player.stopped = true
	$Transition.close()
	$Music.fade()
	await get_tree().create_timer(1).timeout 
