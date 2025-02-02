extends RemoteTransform2D
@export var speed =0.0
var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	speed = rng.randf_range(-2.0,2.0)
	rotation = rng.randf_range(0.0, TAU)
	var scalex = rng.randf_range(0.07,0.13)
	scale = Vector2(scalex,scalex)
	position.y -= 15
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	rotation +=speed*delta
