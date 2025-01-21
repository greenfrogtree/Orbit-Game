extends Camera2D
@export var Character: CharacterBody2D
var CENTERY = 135
var CENTERX = 240

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta): 
	pass
	#if Character.position.x >= 240:
		#position.y += delta * Character.radius*0.3*max(0.8, abs(position.y-135)/200)
	#if Character.position.x <= 240:
		#position.y -= delta *Character.radius*0.3*max(0.8,abs(position.y-135)/200)
	position.y = CENTERY + (Character.position.y-CENTERY)/2
	position.x = CENTERX + (Character.position.x-CENTERX)/2
	

