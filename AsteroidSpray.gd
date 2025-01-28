extends Node2D
@export var textures: Array[Texture2D]
var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	var bullets = [$Bullet, $Bullet2, $Bullet3, $Bullet4, $Bullet5, $Bullet6, $Bullet7]
	for i in bullets:
		i.get_child(1).texture = textures[rng.randi_range(0,2)]
		i.get_child(1).rotation = rng.randf_range(0, TAU)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
