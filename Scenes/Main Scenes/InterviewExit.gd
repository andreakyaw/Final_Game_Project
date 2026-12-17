extends Area2D

var nearby = false

#@export var Gabysdorm: PackedScene
@export_file("*.tscn") var Gabysdorm: String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if nearby and Input.is_action_just_pressed("inspect"):
		SceneChange.scene = 1
		get_tree().change_scene_to_file(Gabysdorm)
	#if nearby and Input.is_action_just_pressed("inspect"):
		#SceneChange.scene = 1
		#get_tree().change_scene_to_packed(Gabysdorm)
		#get_tree().change_scene_to_file(Gabysdorm)

func _on_body_entered(body):
	if body.name == "Gaby":
		nearby = true
		$Label.show()

func _on_body_exited(body):
	if body.name == "Gaby":
		nearby = false
		$Label.hide()
