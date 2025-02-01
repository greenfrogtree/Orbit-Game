extends Node2D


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
	await get_tree().create_timer(0.5).timeout
	$Transition.open()
	$Music.playing = true
	$Player.stopped = false
	$Planet1.stopped = false
func end():
	$Player.stopped = true
	$Planet1.stopped = true
	$Transition.close()
	$Music.fade()
	await get_tree().create_timer(1).timeout 
