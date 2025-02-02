extends Node2D

@export var ports: Array[Node2D]
@export var shield1: Sprite2D
@export var shield2: Sprite2D
@export var shrapnel1: Sprite2D
@export var shrapnel2: Sprite2D
var shield_assigned = false
var shrapnel_assigned = false
@export var blaster: Sprite2D
@export var sounds: Array[AudioStreamPlayer2D]
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function bo
	if Global.ports.count(9) >= 2:
		for i in range(5):
			if Global.ports[i] == 9 and !shield_assigned:
				ports[i].shield_icon = shield1
				shield_assigned = true
			elif Global.ports[i] == 9 and shield_assigned:
				ports[i].shield_icon = shield2
	else:
		for i in range(5):
			if Global.ports[i] == 9 and ports[i].shield_icon == null:
				ports[i].shield_icon = shield1	
	if Global.ports.count(2) >= 2:
		for i in range(5):
			if Global.ports[i] == 2 and !shrapnel_assigned:
				ports[i].shrapnel_icon = shrapnel1
				shrapnel_assigned = true
			elif Global.ports[i] == 2 and shrapnel_assigned:
				ports[i].shrapnel_icon = shrapnel2
	else:
		for i in range(5):
			if Global.ports[i] == 2 and ports[i].shrapnel_icon == null:
				ports[i].shrapnel_icon = shrapnel1
	for i in range(5):
		if Global.ports[i] == 6:
			ports[i].blaster_icon = blaster
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func die():
	for i in ports:
		i.laser.visible = false
		i.saw_sprite.visible = false
