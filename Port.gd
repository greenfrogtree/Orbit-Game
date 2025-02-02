extends Node2D
@export var value = 0
@export var num = 0
@export var laser_damage = 1
@export var laser_tick = 0.125
@export var laser: Line2D
@export var precisiontime = 1
@export var missiletime = 0.5
@export var supertime = 0.25
@export var spreadtime = 2
@export var saw_damage = 5
@export var saw_tick = 0.1
@export var saw_sprite: Sprite2D
@export var shrapnel_particles: CPUParticles2D
@export var regen_health = 2
@export var regen_tick = 2
@export var shield_recharge = 2
@export var shield_icon: Sprite2D
@export var shrapnel_icon: Sprite2D
@export var shield_factor = 1
@export var blaster_limit = 5
var max_recon = 125
var regened_health = 0
var boosted = false
var precision_bullet = preload("res://bullet.tscn")
var regen_timer = regen_tick
var spreadtimer = 0
var precisiontimer = precisiontime
var missiletimer = missiletime
var supertimer = supertime
var spreadbullet = preload("res://spreadbullet.tscn")
var missile = preload("res://Missile.tscn")
var superbullet = preload ("res://superbullet.tscn")
var damage_tick = 0
var saw_timer =0
var saw_area = 0
var saw_activated = false
var saw_list: Array
var lamp_boost = 1
var lamps_boosting = []
var blaster_icon
var blaster_timer = 0
var blaster_over = 0
var restarted = false
var laser_sfx = false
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
	refresh()

	match value:
		1:
			pass
			
		2:
			pass
		3:
			$"SawArea/Saw Point".scale = Vector2(0.15,0.15)
			$"SawArea/Saw Point".position = Vector2(0,-25)
			if 	$"SawArea/Saw Point".scale.length() >0.1:
					$"SawArea/Saw Point".scale = Vector2(0.2,0.2)
			pass
		4:
			pass
		5:
			pass
		6:
			pass
		7:
			pass
		8: 
			var neighbors: Array = [-2,-2]
			neighbors[0] = num - 1
			neighbors[1] = num +1
			if neighbors[0] == -1: neighbors[0] = 4
			if neighbors[1] == 5: neighbors[1] = 0
			get_parent().ports[neighbors[0]].lamps_boosting.append(num)
			get_parent().ports[neighbors[0]].lamp_boost += 0.2
			get_parent().ports[neighbors[1]].lamps_boosting.append(num)
			get_parent().ports[neighbors[1]].lamp_boost += 0.2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if get_parent().get_parent().stopped:
		return
	match value:
		1:
			damage_tick -= delta
			if $RayCast2D.is_colliding() and $RayCast2D.get_collider().is_in_group("planet"):
				if !laser_sfx:
					laser_sfx = true
					get_parent().sounds[0].play2()
					get_parent().sounds[1].playing = true
				laser.start()
				laser.points[0]= to_local($Laser_Start.global_position)
				laser.points[1]= to_local($RayCast2D.get_collision_point())
				if damage_tick<= 0:
					$RayCast2D.get_collider().damage(laser_damage)
					damage_tick = laser_tick
					#print("laser_damage")

			else: 
				laser.end()
				if laser_sfx:
					laser_sfx = false
					get_parent().sounds[1].playing = false
			
		2:
			if $RayCast2D.is_colliding() and $RayCast2D.get_collider().is_in_group("planet"):
				#charging/play animation
				spreadtimer -= delta
				if spreadtimer <= 0:
					#fire
					spawn(spreadbullet)
					get_parent().sounds[2].play2()
					if shrapnel_icon.get_child(0)!= null:
						shrapnel_icon.get_child(0).emitting = true
					#print("spawn")
					spreadtimer = spreadtime/lamp_boost
					pass
			pass
		3:
			
			if saw_area > 0:
				if !saw_activated:
					saw_activated = true
					get_parent().sounds[3].playing = true
				$"SawArea/Saw Point".scale = lerp($"SawArea/Saw Point".scale, Vector2(0.2,0.2), 0.5)
				$"SawArea/Saw Point".position.y = lerpf($"SawArea/Saw Point".position.y, -28, 0.5)
				$"SawArea/Saw Point".rotation += 10*delta
					
				saw_timer -= delta
				if saw_timer <= 0:
					saw_timer = saw_tick/lamp_boost
					for thing in saw_list:
						thing.damage(saw_damage)
			if saw_area <= 0:
				$"SawArea/Saw Point".rotation += 5*delta
				if saw_activated:
					saw_activated = false
					get_parent().sounds[3].playing = false
				if 	$"SawArea/Saw Point".scale.length() >0.1:
					$"SawArea/Saw Point".scale -= Vector2(0.5,0.5)*delta
					$"SawArea/Saw Point".position.y += 20*delta

				
					
					
			
			pass
		4: 
			
			if $RayCast2D.is_colliding() and $RayCast2D.get_collider().is_in_group("planet"):
				#charging/play animation
				precisiontimer -= delta
				if precisiontimer <= 0:
					#fire
					spawn(precision_bullet)
					#print("spawn")
					precisiontimer = precisiontime/lamp_boost
					pass

		5:
			if $RayCast2D.is_colliding() and $RayCast2D.get_collider().is_in_group("planet"):
				#charging/play animation
				missiletimer -= delta
				if missiletimer <= 0:
					#fire
					spawn(missile)
					#print("spawn")
					missiletimer = missiletime/lamp_boost
					pass
			pass
		6:
			if $RayCast2D.is_colliding() and $RayCast2D.get_collider().is_in_group("planet"):
				#charging/play animation
				supertimer -= delta
				if supertimer <= 0 and blaster_over <= 0:
					#fire
					spawn(superbullet)
					spawn(superbullet)
					get_parent().sounds[4].play2()
					#print("spawn")
					supertimer = supertime/lamp_boost
				if blaster_over >= 0:
					blaster_over -=delta
					blaster_timer -= delta
				if blaster_timer <= blaster_limit and blaster_over <=0:
					blaster_timer += delta
				if blaster_timer >= blaster_limit:
					blaster_timer = 0
					blaster_over = blaster_limit
					restarted = false
					blaster_icon.get_child(0).emitting  = true		
					get_parent().sounds[5].play2()
				if blaster_over <= 0 and !restarted:
					restarted = true
					blaster_icon.get_child(0).emitting  = false
			else:
				blaster_over -= delta
				blaster_timer -= delta
			if blaster_timer <= 0:
				blaster_timer = 0
			blaster_icon.modulate = Color(1,1-blaster_timer/blaster_limit*2,1-blaster_timer/blaster_limit*2)
		7:
			regen_timer -= delta
			if regen_timer <= 0 and get_parent().get_parent().health <= get_parent().get_parent().max_health and regened_health <= max_recon : 
				regen_timer = regen_tick
				get_parent().get_parent().health += regen_health
				regened_health += regen_health
		8:
			pass
				
		9:
			pass
			if shield_factor <= 1:
				shield_factor += delta
				if shield_factor >1:
					shield_factor = 1
			shield_icon.scale.x= 2.5*shield_factor
			print(str(shield_factor))	
				
				
func refresh():
	value = Global.ports[num]
func spawn(object):
	var thing = object.instantiate()
	thing.global_position = $BulletExitPoint.global_position
	thing.rotation = $BulletExitPoint.global_rotation

	get_tree().get_root().add_child(thing)

	
	
	

func _on_saw_area_body_entered(body):
	if body.is_in_group("planet"):
		saw_area +=1
		saw_list.append(body)

	pass # Replace with function body.


func _on_saw_area_body_exited(body):
	if body.is_in_group("planet"):
		saw_area -=1
		saw_list.erase(body)
	pass # Replace with function body.


func _on_area_2d_body_entered(body):
	if value == 9:
		print("shield!")
		if body.is_in_group("enemybullet")or body.get_parent().is_in_group("enemybullet"):
			if !body.is_in_group("homing") and shield_factor >=1:
				body.get_parent().die()
				shield_factor = 0
				get_parent().sounds[6].play2()


func _on_saw_area_area_entered(area):
	if area.is_in_group("station"):
		saw_area +=1
		saw_list.append(area)

	pass # Replace with function body.


func _on_saw_area_area_exited(area):
	if area.is_in_group("station"):
		saw_area -=1
		saw_list.erase(area)	
	pass # Replace with function body.


func _on_area_2d_area_entered(area):
	pass # Replace with function body.
	if value == 9:
		print("shield!")
		if area.is_in_group("enemybullet")or area.get_parent().is_in_group("enemybullet"):
			if !area.is_in_group("homing") and shield_factor >=1:
				area.get_parent().die()
				shield_factor = 0
				get_parent().sounds[6].play2()
