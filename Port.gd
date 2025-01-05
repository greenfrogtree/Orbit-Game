extends Node2D
@export var value = 0
@export var num = 0
@export var laser_damage = 10
@export var laser_tick = 0.1
@export var laser: Line2D
@export var precisiontime = 2
var precisiontimer = 0
var bullet = preload("res://bullet.tscn")

var damage_tick = 0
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
#Force Field
#Big Red Button
#Alien Allies
# Called when the node enters the scene tree for the first time.
func _ready():
	match value:
		1:
			pass
			
		2:
			pass
		3:
			pass
		4:
			pass
		5:
			pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	match value:
		1:
			damage_tick -= delta
			if $RayCast2D.is_colliding() and $RayCast2D.get_collider().is_in_group("planet"):
				laser.start()
				laser.points[0]= to_local($Laser_Start.global_position)
				laser.points[1]= to_local($RayCast2D.get_collision_point())
				if damage_tick<= 0:
					$RayCast2D.get_collider().damage(laser_damage)
					damage_tick = laser_tick
					print("laser_damage")
			else: laser.end()
		2:
			pass
		3:
			pass
		4: 
			
			if $RayCast2D.is_colliding() and $RayCast2D.get_collider().is_in_group("planet"):
				#charging/play animation
				precisiontimer -= delta
				if precisiontimer <= 0:
					#fire
					spawn(bullet)
					pass

		5:
			pass
func refresh():
	value = Global.ports[num]
func spawn(object):
	var thing = object.instantiate()
	thing.global_position = global_position
	thing.rotation = get_parent().rotation
