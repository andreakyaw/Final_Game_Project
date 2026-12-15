extends Area2D
var slept = false
@export var housing_dialogue: DialogueResource

@onready var photoSubmit = $"../../Gaby/PhotoSubmit"

@onready var BackgroundNight = $"../../BackgroundNight"
@onready var BackgroundDay = $"../../BackgroundDay"
@onready var BackgroundFilter = $"../../BackgroundNoFilter"
@onready var Gaby = $"../../Gaby"
@onready var IntroScreen = $"../../Start/ColorRect"

@onready var bed : Sprite2D = get_parent()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if name == "Area2D":
		$Label.hide()
		set_process(false)
		return
	
	print($"../../Start".get_children())
	$Label.hide()
	BackgroundNight.hide()
	BackgroundDay.hide()
	photoSubmit.photoSubmitted.connect(sleep)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if slept == true:
		return
	#dont show it until the blck screen dissapears
	if IntroScreen.is_visible_in_tree():
		return
	if overlaps_body(Gaby):#if Gaby is near bed
		$Label.show()
		if Input.is_physical_key_pressed(KEY_M):
			sleep()
	else:
		$Label.hide()
		
func sleep():
	if slept == true:
		return
	
	slept = true #she cants sleep again
	$Label.hide()
	#hide Gaby from screen
	Gaby.set_physics_process(false)
	Gaby.hide()
	#change the room to be nighttime
	BackgroundFilter.hide()
	BackgroundNight.show()
	BackgroundDay.hide()
	bed.texture = load("res://Assets/Areas/GABY'S DORM/bed textures/bed_dark_without_blue_filter.png")
	await get_tree().create_timer(3).timeout
	#now show daytime
	BackgroundFilter.hide()
	BackgroundNight.hide()
	BackgroundDay.show()
	bed.texture = load("res://Assets/Areas/GABY'S DORM/bed textures/bed_normal.png")
	Gaby.show()
	Gaby.set_physics_process(true)
	
	#after gaby wakes up wait 1 sec
	await get_tree().create_timer(20.0).timeout
	$DoorKnock.play()
	await $DoorKnock.finished
	DialogueManager.show_dialogue_balloon_scene(
		"res://balloon.tscn",
		housing_dialogue,
		"housing")
