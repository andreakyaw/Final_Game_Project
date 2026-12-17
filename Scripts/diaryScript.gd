extends Control


@onready var rightArrow = $rightArrow
@onready var leftArrow = $leftArrow
@onready var leftPage : TextEdit= $leftPage
@onready var rightPage : TextEdit = $rightPage


#ok so for the diary, we have a static amount of entries. change it here
#each page is going to be assigned to the entry. so entry 0 could be a buffer that says property of Taylor
#entry 1 corresponds to page 1, 2 to 2, etc


@export var diaryData: entries

var currentPage = 0

#these vars are to check when other UI is on screen
var dialogueActive: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	add_to_group("ui")
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
	leftPage.selecting_enabled = false
	rightPage.selecting_enabled = false
	
	#have to manually do it because it SUCKS
	leftPage.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	leftPage.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	leftPage.add_theme_stylebox_override("read_only", StyleBoxEmpty.new())

	rightPage.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	rightPage.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	rightPage.add_theme_stylebox_override("read_only", StyleBoxEmpty.new())
	
	entryToText()
	
	
	


#need script that writes text into page based 
#if page is even than write to left side, 0,2,4,6 
#if odd, write to right
#only write if found
func entryToText():
	
	if diaryData == null :
		leftPage.text = "Hasn't been discovered"
		rightPage.text = "Hasn't been discovered"
		return
	
	var totalEntries: int = diaryData.data.size()
	#to find the right page since left is even, right is odd
	var rightIndex: int = currentPage + 1
	
	var leftPageinfo = null
	var rightPageinfo = null

	if currentPage < totalEntries:
		leftPageinfo = diaryData.getEntry(currentPage)

	if rightIndex < totalEntries:
		rightPageinfo = diaryData.getEntry(rightIndex)
	
	if leftPageinfo != null and leftPageinfo.found:
		leftPage.text = leftPageinfo.getText()
	else:
		leftPage.text = "Hasn't been discovered"
		
	
	
	if rightPageinfo != null and rightIndex < totalEntries and rightPageinfo.found:
		rightPage.text = rightPageinfo.getText()
	else:
		rightPage.text = "Hasn't been discovered"
		


func _input(event):
	if event.is_action_pressed("Diary") and !uiInWay() and TimeManager.diaryFound:
		visible = !visible
		return
		
	if not visible:
		return
		
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:

			if rightArrow.get_rect().has_point(rightArrow.to_local(get_global_mouse_position())):
				nextPage()

			elif leftArrow.get_rect().has_point(leftArrow.to_local(get_global_mouse_position())):
				previousPage()
	


func nextPage():
	if diaryData != null and (currentPage + 2) < diaryData.data.size():
		currentPage += 2
		entryToText()


func previousPage():
	if currentPage >= 2:
		currentPage -= 2
		entryToText()
		
func _on_dialogue_started(_resource: DialogueResource) -> void:
	dialogueActive = true

func _on_dialogue_ended(_resource: DialogueResource) -> void:
	dialogueActive = false
	
func uiInWay() -> bool:
	for ui in get_tree().get_nodes_in_group("ui"):
		if ui != self and ui.is_visible_in_tree():
			return true

	return dialogueActive
