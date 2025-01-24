extends Node2D

@onready var ports = [$Port0,$Port1,$Port2,$Port3, $Port4, $Port5]
@export var shield1: Sprite2D
@export var shield2: Sprite2D
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function bo
	if Global.ports.count(9) >= 2:
		for i in range(5):
			if Global.ports[i] == 9 and ports[i].shield_icon == null:
				ports[i].shield_icon = shield1
			elif Global.ports[i] == 9 and ports[i].shield_icon != null:
				ports[i].shield_icon = shield2
	else:
		for i in range(5):
			if Global.ports[i] == 9 and ports[i].shield_icon == null:
				ports[i].shield_icon = shield1	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
