extends Node2D
var name_array = ["[center]A", "l", 'p','h','a',' ','C', "e", "n", 't', 'a', 'u', 'r', 'i', ' ','b' ]

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func start():
	await get_tree().create_timer(0.5).timeout
	visible = true
	$Planet1/CanvasLayer.visible = true
	await get_tree().create_timer(0.5).timeout
	$Transition.open()
	
	for i in name_array:
		print(i)
		$Planet1/CanvasLayer/RichTextLabel.text += i
		$Hurt.play()
		await get_tree().create_timer(0.11).timeout
	
	await get_tree().create_timer(0.2).timeout
	$Music.playing = true
	$Player.stopped = false
	await get_tree().create_timer(1).timeout
	$Planet1.stopped = false
func end():
	$Player.stopped = true
	$Planet1.stopped = true
	$Transition.close()
	$Music.fade()
	await get_tree().create_timer(1).timeout 
func lose():
	$PlayerDeath.play()
	$Planet1.lose()
	$Player.lost = true
	await get_tree().create_timer(1).timeout
	await end()
	$CanvasLayer/GameOver.visible = true
	$Attack.play()
	await get_tree().create_timer(2).timeout
	await get_tree().create_timer(0.4).timeout
	get_tree().change_scene_to_file("res://Tutorial.tscn")
func _on_area_2d_area_entered(area):
	
	pass # Replace with function body.


func _on_area_2d_body_entered(body):
	if body.is_in_group("player"):
		await end()
		if !Global.library:
			get_tree().change_scene_to_file("res://win_scene.tscn")
		elif Global.library:
			get_tree().change_scene_to_file("res://Tutorial.tscn")
		pass # Replace with function body.
