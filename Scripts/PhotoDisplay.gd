extends Control

@onready var albumDisplay: GridContainer = $CenterContainer/AlbumDisplay
@onready var rightArrow = $rightArrow
@onready var leftArrow = $leftArrow

#these vars are to check when other UI is on screen
var dialogueActive: bool = false
@onready var camUI = $"../Control/Focus"
@onready var diaryUI = $"../Diary"

var currentPage = 0
var slots = 9
var pages: Array[GridContainer] = []

func _ready():
	
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
	pages.append(albumDisplay)
	loadAlbum()
	PhotoAlbum.photoUpdated.connect(loadAlbum)
	
	

func loadAlbum():
	var photos = PhotoAlbum.photos

	if photos.is_empty():
		print("No photos found")
		return

	# Remove old extra pages
	for i in range(1, pages.size()):
		pages[i].queue_free()
	pages = [albumDisplay]
	currentPage = 0
	albumDisplay.show()

	# Clear all 9 slots on the template page so duplicates start empty
	for slot in albumDisplay.get_children():
		slot.get_node("Photo").texture = null

	var pageCount = ceili(float(photos.size()) / slots)

	for i in range(1, pageCount):
		var newPage = albumDisplay.duplicate()
		albumDisplay.get_parent().add_child(newPage)
		newPage.hide()
		pages.append(newPage)

	for i in range(photos.size()):
		var pageIndex = i / slots
		var slotIndex = i % slots

		var page = pages[pageIndex]
		var slot = page.get_child(slotIndex)
		var photo = slot.get_node("Photo")

		var texture = ImageTexture.create_from_image(photos[i])
		photo.texture = texture

		
func _input(event):
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:

			if rightArrow.get_rect().has_point(rightArrow.to_local(get_global_mouse_position())):
				nextPage()

			elif leftArrow.get_rect().has_point(leftArrow.to_local(get_global_mouse_position())):
				previousPage()
	if event.is_action_pressed("Album") and !uiInWay():
		visible = !visible
				
func nextPage():
	if currentPage < pages.size() - 1:
		pages[currentPage].hide()
		currentPage += 1
		pages[currentPage].show()


func previousPage():
	if currentPage > 0:
		pages[currentPage].hide()
		currentPage -= 1
		pages[currentPage].show()
		
func _on_dialogue_started(_resource: DialogueResource) -> void:
	dialogueActive = true

func _on_dialogue_ended(_resource: DialogueResource) -> void:
	dialogueActive = false
	
func uiInWay()->bool:
	if(camUI.visible or diaryUI.visible or dialogueActive):
		return true
	else:
		return false
