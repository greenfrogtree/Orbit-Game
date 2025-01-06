extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	var bullets = [$Bullet, $Bullet2, $Bullet3, $Bullet4]
	pass # Replace with function body.
	print("time1")
	#await get_tree().create_timer(1).timeout
	print("time2")
	await get_tree().create_timer(1).timeout
	for bullet in bullets:
		bullet.launched = true
		await get_tree().create_timer(1).timeout


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
