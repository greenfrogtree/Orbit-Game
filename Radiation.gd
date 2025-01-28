extends RayCast2D
@export var line1: Sprite2D
@export var line2: Sprite2D
@export var particles: CPUParticles2D
@export var particles2: CPUParticles2D
@export var remote1: RemoteTransform2D
@export var remote2: RemoteTransform2D
@export var remote3: RemoteTransform2D
var cur_gap
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func on(gap_distance):
	print(str(gap_distance))
	$RayCast2D.enabled = true
	target_position = Vector2(0, -gap_distance)
	$RayCast2D.position = Vector2(0,-gap_distance -get_parent().radiation_gap)
	remote1.position = Vector2(0, -gap_distance)
	particles.emission_rect_extents.y = (gap_distance - get_parent().radius)*2
	remote3.position = Vector2(0,  -get_parent().radius- particles.emission_rect_extents.y/4)
	line1.scale.y = 0.25*(gap_distance-get_parent().radius)/112
	line1.visible = true
	line2.visible = true
	#particles.scale.y =
	await get_tree().create_timer(0.2).timeout
	particles.emitting= true
	particles2.emitting = true
	
func off():
	$RayCast2D.enabled = false
	particles.emitting= false
	particles2.emitting = false
	line1.visible = false
	line2.visible = false
