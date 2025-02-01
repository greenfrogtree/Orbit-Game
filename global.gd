extends Node
var ports: Array = [0,0,0,0,0]
var boost: Array = [1,1,1,1,1]
var bosses = ["res://Planet_Earth.tscn","res://Planet_Orrakis.tscn" ,"res://Planet_X.tscn", "res://Alpha Centauri B.tscn"]
var round = 0
var library = false
#Empty: 0
#Laser Cell: 1
#Shrapnel Turret: 2
#Giant Saw :3
#Precision Striker: 4
#Missile Launcher: 5
#Super Blasters: 6
#Reconstructor: 7
#Lava Lamp: 8
#Shields: 9
#Time Machine: 10
var ability = 0
#Force Field
#Big Red Button
#Alien Allies

signal add_to_group(node: Node, group_name: String)


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
