extends Node2D
@onready var bullets = [$Bullet, $Bullet2, $Bullet3, $Bullet4, $Bullet5, $Bullet6, $Bullet7, $Bullet8]

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	await get_tree().create_timer($Bullet.appear_time).timeout
	for i in bullets:
		if i != null:
			i.launched = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
