extends Control


@onready var rightArrow = $rightArrow
@onready var leftArrow = $leftArrow
@onready var leftPage : TextEdit= $leftPage
@onready var rightPage : TextEdit = $rightPage


#ok so for the diary, we have a static amount of entries. change it here
#each page is going to be assigned to the entry. so entry 0 could be a buffer that says property of Taylor
#entry 1 corresponds to page 1, 2 to 2, etc
var entryAmount = 7

@export var diaryData: entries

var currentPage = 0
var pages: Array[GridContainer] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


#need script that writes text into page based 
#if page is even than write to left side, 0,2,4,6 
#if odd, write to right
#only write if found
func entryToText():
	if(currentPage%2==0):
		if(diaryData.getEntry(currentPage).found):
			leftPage.text = diaryData.getEntry(currentPage).getText()
	else:
		if(diaryData.getEntry(currentPage).found):
			rightPage.text = diaryData.getEntry(currentPage).getText()


	
#need script that determines page
#currentpage has 2

func _input(event):
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:

			if rightArrow.get_rect().has_point(rightArrow.to_local(get_global_mouse_position())):
				nextPage()

			elif leftArrow.get_rect().has_point(leftArrow.to_local(get_global_mouse_position())):
				previousPage()
	if event.is_action_pressed("Diary"):
		visible = !visible


func nextPage():
	if currentPage < pages.size() - 1:
		pages[currentPage].hide()
		currentPage += 2
		pages[currentPage].show()


func previousPage():
	if currentPage > 0:
		pages[currentPage].hide()
		currentPage -= 2
		pages[currentPage].show()
