extends Area2D

var nearby = false

#if gaby runs into paper
@onready var page = get_parent()

@export var diaryData: entries = preload("res://resources/entries.tres")
# Called when the node enters the scene tree for the first time.
func _ready():
	$Label.hide()
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)
		
func on_body_entered(body):
	if body.name == "Gaby":
		nearby = true
		$Label.show()
func on_body_exited(body):
	if body.name == "Gaby":
		nearby = false
		$Label.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if nearby and Input.is_action_just_pressed("inspect"):
		$Label.hide()
		
		#I'm passing in the page number stored as a meta value
		var specificDiaryEntry : diaryEntry= diaryData.getEntry(page.get_meta("entryNum"))
		specificDiaryEntry.found = true
		page.visible = !visible
		
		#diplay again if Gaby is near
		if nearby:
			$Label.show()
