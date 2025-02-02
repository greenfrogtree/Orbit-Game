extends Node2D
@onready var ports = [$SubViewport2/RichTextLabel, $SubViewport2/RichTextLabel2, $SubViewport2/RichTextLabel3, $SubViewport2/RichTextLabel4, $SubViewport2/RichTextLabel5]
var selections = [0,0,0,0,0]
var cur_port = 0
var name_dict = ["[center]Empty", "[center]Laser", "[center]Shrapnel Gun", "[center]Giant Saw", "[center]Precision Striker", "[center]Missile", "[center]Blasters", "[center]Reconstructor", "[center]Lava Lamp", "[center]Shield"]
var text_dict = ["Empty, not much use at the moment, try adding something", 
				"Laser: Fires a lazer beam when pointed at the planet, has low damage but high range and accuracy.\nLimited to 2",
				 "Shrapnel Gun: Blasts a large spread of bullets, good damage up close, weaker at range. \nLimited to 2",
				 "Giant Saw: Shreds the planet when in range. High damage close to target, none at range\nLimited to 2",
				 "", "",
				 "Blasters: Fires twin bullets rapidly. Very powerful, but heats up with use. If overheated, they take considerable time to reignite. \nLimited to 1",
				 "Reconstructor: Regenerates health slowly if you are damaged, can heal up to half of your original health \nLimited to 1. ",
				 "Lava Lamp: Boosts adjacent projectile weapons' attack speeds/damage by a little bit. \nLimited to 1",
				 "Shield: Blocks hit, after every hit, it takes a couple seconds to regenerate. \nLimited to 2 "]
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
@export var storage = [0,2,2,0,0,0,0,0,0,2]
@export var testing = false
var storage_dict = [[0,2,2,0,0,0,0,0,0,2], [0,2,2,2,0,0,0,1,0,2],[0,2,2,2,0,0,0,1,1,2],[0,2,2,2,0,0,1,1,1,2]]
var spaceheld = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	start()
	pass # Replace with function body.
	selections = Global.ports
	storage = storage_dict[Global.round]
	if testing:
		storage = [2,2,2,2,2,2,2,2,2,2]
	for i in range(5):
		storage[selections[i]] -= 1
	for i in range(5):
		ports[i].text = name_dict[Global.ports[i]]
	$RichTextLabel.text = text_dict[selections[0]]
	print(storage)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	if Input.is_action_just_released("enter"):
		$Noise.play2()
		await end()
		get_tree().change_scene_to_file(Global.bosses[Global.round])
	$SubViewport/Graphics.rotation += PI/4*delta
	if Input.is_action_just_released("closer"):
		$Noise.play2()
		ports[cur_port].selected = false
		ports[cur_port].triangle()
		cur_port += 1
		if cur_port == 5:
			cur_port = 0
		ports[cur_port].selected = true
		$RichTextLabel.text = text_dict[selections[cur_port]]
		ports[cur_port].triangle()
	if Input.is_action_just_released("further"):
		$Noise.play2()
		ports[cur_port].triangle()
		ports[cur_port].selected = false
		cur_port -= 1
		if cur_port == -1:
			cur_port = 4
		ports[cur_port].selected = true
		ports[cur_port].triangle()
		$RichTextLabel.text = text_dict[selections[cur_port]]
	if Input.is_action_just_released("cw"):
		$Noise.play2()
		storage[selections[cur_port]]+=1
		selections[cur_port] +=1
		if selections[cur_port] >= 10:
			selections[cur_port] = 0
		while storage[selections[cur_port]] <= 0:
			selections[cur_port] +=1
			if selections[cur_port] >= 10:
				selections[cur_port] = 0
		Global.ports[cur_port] = selections[cur_port]
		#ports[cur_port].refresh()
		storage[selections[cur_port]]-=1
		ports[cur_port].text = name_dict[selections[cur_port]]
		$RichTextLabel.text = text_dict[selections[cur_port]]
		$SubViewport/Graphics.refresh()
	if Input.is_action_just_released("ccw"):
		$Noise.play2()
		storage[selections[cur_port]]+=1
		selections[cur_port] -=1
		if selections[cur_port] <= -1:
			selections[cur_port] = 9
		while storage[selections[cur_port]] <= 0:
			selections[cur_port] -=1
			if selections[cur_port] <= -1:
				selections[cur_port] = 9
		Global.ports[cur_port] = selections[cur_port]
		storage[selections[cur_port]]-=1
		ports[cur_port].text = name_dict[selections[cur_port]]
		$RichTextLabel.text = text_dict[selections[cur_port]]
		$SubViewport/Graphics.refresh()
func global_refresh():
	$SubViewport/Graphics.refresh()
func start():
	await get_tree().create_timer(0.5).timeout
	visible = true
	await get_tree().create_timer(0.5).timeout
	$Transition.open()
	$Music.playing = true
func end():
	$Transition.close()
	$Music.fade()
	await get_tree().create_timer(1).timeout 
