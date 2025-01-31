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
	enabled = true
	target_position = Vector2(0, -gap_distance)
	$RayCast2D.position = Vector2(0,-gap_distance -get_parent().radiation_gap)
	remote1.position = Vector2(0, -gap_distance)
	particles.emission_rect_extents.y = (gap_distance - get_parent().radius)*2
	particles2.emission_rect_extents.y = -300
	remote3.position = Vector2(0,  -get_parent().radius- particles.emission_rect_extents.y/4)
	line1.scale.y = 0.25*(gap_distance-get_parent().radius)/112
	line1.visible = true
	line2.visible = true
	#particles.scale.y =
	particles.amount = 0
	particles2.amount = 0
	remote2.position = Vector2(0,0)
	particles.visible = true
	particles2.visible = true
	await get_tree().create_timer(0.2).timeout
	particles.amount = 50
	particles2.amount = 300
	particles.emitting= true
	particles2.emitting = true
	
func off():
	$RayCast2D.enabled = false
	enabled = false
	particles.emission_rect_extents.y = 0
	particles2.emission_rect_extents.y = 0
	remote2.position.y=10000
	remote3.position.y=10000
	await get_tree().create_timer(0.06).timeout
	line1.visible = false
	line2.visible = false
	particles.emitting= false
	particles2.emitting = false
	particles.visible = false
	particles2.visible = false
	
