extends Node2D

var damage
# Called when the node enters the scene tree for the first time.
func _ready():
	var bullets = [$Bullet4, $Bullet3, $Bullet2, $Bullet]
	pass # Replace with function body.
	#print("time1")
	#await get_tree().create_timer(1).timeout

	await get_tree().create_timer(0.5).timeout
	#print("time2")
	for bullet in bullets:
		if bullet!= null: bullet.launched = true
		if $Attack:
			$Attack.play2()
		await get_tree().create_timer(0.1).timeout
	if damage!= null:
		for i in bullets:
			if i != null:
				i.damage = damage


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
