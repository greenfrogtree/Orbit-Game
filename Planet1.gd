extends StaticBody2D
@export var health = 1000

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	$CanvasLayer/ProgressBar.max_value = health
	$CanvasLayer/ProgressBar.value = health

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	$CanvasLayer/ProgressBar.value = health
func damage(num):
	health-= num
	#Health bar stuff
