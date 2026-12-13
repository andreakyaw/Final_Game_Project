# photoFrame.gd
extends Node

#knows when photo selected
signal photoSelected(index: int)

@export var isAlbumSlot: bool = false


@onready var photo: TextureRect = $Photo

@export var photoIndex: int
@onready var displayPhoto = $"Photo/checkPhoto"


func _ready():
	
	photo.gui_input.connect(_onPhotoClicked)

	if not isAlbumSlot:
		_addPhoto()
		PhotoAlbum.photoUpdated.connect(_addPhoto)

func _addPhoto():
	if PhotoAlbum.photos.size() > 0:
		var img = PhotoAlbum.photos[-1]["image"]
		var tex = ImageTexture.create_from_image(img)
		photo.texture = tex

func _onPhotoClicked(event: InputEvent):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			var photoData = PhotoAlbum.photos[photoIndex]
			
			var album = get_parent().get_parent().get_parent()

			if album and album.showCheckPhotoUI:
				displayPhoto.showPhoto(photoData)
				
			#when clicked, photoSelected has that index
			photoSelected.emit(photoIndex)
