extends Node2D
var falling = false
var name_array = ["[center]E", "a", 'r','t','h']
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	if falling:
		$CanvasLayer/GameOver.position.y += delta * 300
func start():
	await get_tree().create_timer(0.5).timeout
	visible = true
	$Planet1/CanvasLayer.visible = true
	await get_tree().create_timer(0.5).timeout
	$Transition.open()
	await get_tree().create_timer(0.2).timeout
	for i in name_array:
		$Planet1/CanvasLayer/RichTextLabel.text += i
		await get_tree().create_timer(0.11).timeout
		$Hurt.play()
	await get_tree().create_timer(0.2).timeout
	$Music.playing = true
	$Player.stopped = false
	await get_tree().create_timer(0.5).timeout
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
		Global.round += 1
		await end()
		if !Global.library:
			get_tree().change_scene_to_file("res://SelectionScreen.tscn")
		elif Global.library:
			get_tree().change_scene_to_file("res://Tutorial.tscn")
		pass # Replace with function body.
