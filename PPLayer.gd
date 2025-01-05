extends CanvasLayer

@export var MainCam: Camera2D
@export var PPCam: Camera2D
@onready var subviewport: SubViewport = $SubViewport
# Called when the node enters the scene tree for the first time.
func _ready():
	Global.add_to_group.connect(add_to_pp_group)
	pass # Replace with function body.
	PPCam.global_position = MainCam.global_position
	$SubViewport/PPCamera.position_smoothing_enabled = true
	await get_tree().process_frame
	var ppstuff: Array = get_tree().get_nodes_in_group("pp")
	for i in ppstuff:
		i.call_deferred("reparent", subviewport, true)
	
func add_to_pp_group(node: Node, name: String):
	if name == "pp":
		node.call_deferred("reparent", subviewport, true)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	if !MainCam or !PPCam:
		return
	PPCam.set_global_transform(MainCam.get_global_transform())
