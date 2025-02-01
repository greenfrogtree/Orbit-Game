extends SubViewport
var intended_position1 = Vector2(240,135)
var intended_position2 = Vector2(240,135)


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	$BigTriangle1.position = $BigTriangle1.position.lerp(intended_position1, delta * 10)
	$BigTriangle2.position = $BigTriangle2.position.lerp(intended_position2, delta * 10)
func open():
	intended_position1 = Vector2(-240,135)
	intended_position2 = Vector2(720,135)
func close():
	intended_position1 = Vector2(240,135)
	intended_position2 = Vector2(240,135)
