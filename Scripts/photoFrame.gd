# photoFrame.gd
extends Node

@export var is_album_slot: bool = false
@onready var photo: TextureRect = $Photo

func _ready():
	if not is_album_slot:
		_addPhoto()
		PhotoAlbum.photoUpdated.connect(_addPhoto)

func _addPhoto():
	if PhotoAlbum.photos.size() > 0:
		var img = PhotoAlbum.photos[-1]
		var tex = ImageTexture.create_from_image(img)
		photo.texture = tex
