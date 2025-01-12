extends StaticBody2D
@export var planet: StaticBody2D
@export var factor: float = 2.0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func damage(num):
	#print("WEAK POINT")
	planet.damage(num *factor)
