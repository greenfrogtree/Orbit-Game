extends Node2D
var ports: Array = [0,0,0,0,0]
@onready var sprites1: Array = [null, $Lazer1, $Shrapnel1, $Saw1, $Precision1, $Launcher1, $Blaster1, $Recon1, $Lava1, $Shield1, $Time1]
@onready var sprites2: Array = [null, $Lazer2, $Shrapnel2, $Saw2, $Precision2, $Launcher2, $Blaster2, $Recon2, null, $Shield2, null]
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	refresh()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	#if $Saw1/Saw!=null:
		#$Saw1/Saw.rotation += delta *PI/4
	#
	
	
func refresh():
	ports = Global.ports
	#print(str(ports))
	for thing in sprites1:
		if thing != null:
			thing.visible = false
	for thing in sprites2:
		if thing != null:
			thing.visible = false
	for i in range(ports.size()):
		#print(ports[i])
		#print(sprites1[ports[i]])
		if ports[i] != 0:
			if sprites1[ports[i]].visible:
				sprites2[ports[i]].visible = true
				if i == 0: 
					sprites2[ports[i]].rotation = 0
				else: 
					sprites2[ports[i]].rotation_degrees = i* 72
				
			else: 
				#print('making visible')
				sprites1[ports[i]].visible = true
				if i == 0: 
					sprites1[ports[i]].rotation = 0
				else: 
					sprites1[ports[i]].rotation_degrees = i* 72
					#print(str(sprites1[ports[i]].rotation))
					


func _on_area_2d_area_entered(area):
	pass # Replace with function body.
