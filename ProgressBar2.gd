extends ProgressBar
@export var player: CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	max_value = player.health
	value = max_value

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	value = player.health
