extends AudioStreamPlayer2D

var last_pitch = 0.0
@export var upper_bound = 1.0
@export var lower_bound = 0.5
@export var volume_adjustment = 0 
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	volume_db -= 2*volume_adjustment * delta
func play2():
	randomize()
	pitch_scale = randf_range(lower_bound, upper_bound)
	while abs(pitch_scale - last_pitch) <= 0.1:
		randomize()
		pitch_scale = randf_range(lower_bound, upper_bound)
	last_pitch = pitch_scale
	play()
func fade():
	volume_adjustment = 10
