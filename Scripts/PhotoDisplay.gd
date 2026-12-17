extends Control

@onready var albumDisplay: GridContainer = $CenterContainer/AlbumDisplay
@onready var rightArrow = $rightArrow
@onready var leftArrow = $leftArrow

#should only be true when opening album normally, not when accessing it in submitPhoto
@export var showCheckPhotoUI: bool = false

var currentPage = 0
var slots = 9
var pages: Array[GridContainer] = []
var dialogueActive: bool = false

func _ready():
	
	add_to_group("ui")
	
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
	pages.append(albumDisplay)
	loadAlbum()
	PhotoAlbum.photoUpdated.connect(loadAlbum)
	
	

func loadAlbum():
	
	#get saved photos
	var photos = PhotoAlbum.photos


	# Remove old extra pages, start on first page
	for i in range(1, pages.size()):
		pages[i].queue_free()
	pages = [albumDisplay]
	currentPage = 0
	albumDisplay.show()
	

	# Clear original page on reload
	for slot in albumDisplay.get_children():
		slot.get_node("Photo").texture = null
		slot.photoIndex = -1 #fucking fuck i forgot to reset the fucking index
	
	
	#if folder empty, skip this big load sequence	
	if photos.is_empty():
		print("No photos found")
		return

	#how many pages needed
	var pageCount = ceili(float(photos.size()) / slots)

	#create amoung of pages needed, move through with arrows
	for i in range(1, pageCount):
		var newPage = albumDisplay.duplicate()
		albumDisplay.get_parent().add_child(newPage)
		newPage.hide()
		pages.append(newPage)

	#put photos into slots. get slot we are currently on and put photo there
	for i in range(photos.size()):
		var pageIndex = i / slots
		var slotIndex = i % slots

		#page based on index
		var page = pages[pageIndex]
		var slot = page.get_child(slotIndex)
		var photo = slot.get_node("Photo")
		
		slot.photoIndex = i
		
		#if signal isn't currently connected, connect it
		#note in future .signal.connect(). connects to that signal. Anything to right is what will call 
		#silly little me, there are two instances of the photoalbum so only run the following is parent is called PhotoSubmit and not Gaby
		if get_parent().name == "PhotoSubmit":
			if not slot.photoSelected.is_connected(get_parent().selectedPhoto):
				slot.photoSelected.connect(get_parent().selectedPhoto) #the signal that senses when photo selected and sends back their index

		var texture = ImageTexture.create_from_image(photos[i]["image"])
		photo.texture = texture

		
func _input(event):
	if event.is_action_pressed("Album") and !uiInWay():
		visible = !visible
		
	if not visible:
		return
	
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:

			if rightArrow.get_rect().has_point(rightArrow.to_local(get_global_mouse_position())):
				nextPage()

			elif leftArrow.get_rect().has_point(leftArrow.to_local(get_global_mouse_position())):
				previousPage()

				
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
	
func uiInWay() -> bool:
	for ui in get_tree().get_nodes_in_group("ui"):
		if ui != self and ui.is_visible_in_tree():  #CRASH OUT I FORGOT I HAVE TWO PHOTO ALBUMS UGHHGGH
			return true

	return dialogueActive

func _on_album_pressed():
	if uiInWay():
		return
	visible = !visible
