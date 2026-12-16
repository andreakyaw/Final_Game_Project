extends Camera2D

var ssCount = 1;
@onready var focus = $"../Control/Focus" #inner part of focus, I don't want the frame to be shown in screenshots
@onready var photo = $"../Control/Focus/Photo"
var size
var cropZone:Rect2i
var cameraMode:bool


#these vars are to check when other UI is on screen
var dialogueActive: bool = false

@onready var savePhotoUI = $"../../UI/CanvasLayer/SavePhotoUi"

#IF YOU NEED TO DISABLE CAMERA FOR DIFFERENT REASON THAN UI. SET THIS TO TRUE IN THAT SCRIPT
var disableCameraManually = false;

func _ready():
	
	focus.add_to_group("ui")
	focus.visible = false
	cameraMode = false
	
	var dir = DirAccess.open("user://")
	dir.make_dir("screenshots")
	dir = DirAccess.open("user://screenshots")
	for n in dir.get_files():
		ssCount += 1
	cropZone = Rect2i(focus.position, focus.size)
	
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	


func screenshot():
	focus.visible = false
	var hidden_labels = []


	for node in get_tree().get_nodes_in_group("photographable"):
		if node is Label:
			print("Hiding: ", node.get_path(), " | ", node.visible)
			hidden_labels.append({
				"label": node,
				"visible": node.visible
			})
			node.hide()
			
	await RenderingServer.frame_post_draw
	
	var viewport = get_viewport()
	var img = viewport.get_texture().get_image()
	
	for entry in hidden_labels:
		entry.label.visible = entry.visible
	
	
	#cut out world - focus lens = result. whatever is between the lens 
	var xform = photo.get_global_transform_with_canvas()
	var globalPos = xform.origin
	var scaledSize = photo.size * xform.get_scale()
	var focusRect = Rect2i(Vector2i(globalPos), Vector2i(scaledSize))

	var viewportRect = Rect2i(Vector2i.ZERO, img.get_size())
	var cropRect = viewportRect.intersection(focusRect)

	var croppedImg = img.get_region(cropRect)
	
	
	#get texture of cropped image to start looking at what is in it
	#var photoTexture: ImageTexture = ImageTexture.create_from_image(croppedImg)	
	var cameraDeets = cameraDetails(focusRect)
	
	displayPhotoUI(croppedImg,cameraDeets)

	
func _process(_delta):
	print("Gaby: ", get_parent().global_position)
	print("Camera: ", global_position)
	
func _input(event):
	#if press c, activate picture mode
	
	if event.is_action_pressed("Camera"):
		if cameraMode:
			cameraModeToggle()
		elif !uiInWay():
			cameraModeToggle()
	
	if event is InputEventMouseMotion:
		# Update our TextureRect's position to the event position.
		#CanvasItem local coordinates to screen coordinates
		#basically we need to turn our local coordinates to global ones
		#if you don't, the box will NOT be near cursor
		#https://godotengine.org headache
		var cursorPosition = event.position
		var whereisthemouse = focus.get_parent().get_global_transform_with_canvas().affine_inverse() * cursorPosition
		focus.set_position(whereisthemouse - (focus.size / 2.0))
	
	#so if you are handling mouse inputs... if you only include InputEventMouseButton.... it will count press and release
	#fun fact
	if event is InputEventMouseButton and event.pressed and cameraMode:
		screenshot()

#if pressing c, toggle camera on and off basically
func cameraModeToggle():
	#await get_tree().create_timer(time_in_seconds).timeout <- cool command for delays. thanks reddit
	if(cameraMode):
		focus.visible = false
		cameraMode = false
	else:
		focus.visible = true
		cameraMode = true
		
			
func _on_dialogue_started(_resource: DialogueResource) -> void:
	dialogueActive = true

func _on_dialogue_ended(_resource: DialogueResource) -> void:
	dialogueActive = false
	
func uiInWay() -> bool:
	for ui in get_tree().get_nodes_in_group("ui"):
		if ui != self and ui.is_visible_in_tree():
			return true

	return dialogueActive

		
		
#takes photos of anything in photographable group
#npcs are in there
func cameraDetails(photoRect: Rect2i)->Node:
	for object in get_tree().get_nodes_in_group("photographable"):
		
		if object is Label:
			continue
		
		#get collision of object because without it, if you take a photo and object origin is not in the photo, won't register as object
		var collision = object.get_node_or_null("CollisionShape2D")

		if collision == null:
			continue
	
		#get collision shape
		var shapeRect = collision.shape.get_rect()
		var transform = collision.get_global_transform_with_canvas()

		var globalShapeRect = transform * shapeRect

		#if the photo we take covers any part of character, print name or do whatever
		if globalShapeRect.intersects(Rect2(photoRect)): 	
			return object
	return null
			
func displayPhotoUI(croppedImg,cameraDeets):
	focus.visible = false
	cameraMode = false
	savePhotoUI.showPhoto(croppedImg,cameraDeets)
	
	#display the photo in a mini pop UI to confirm if you want to save it
	
