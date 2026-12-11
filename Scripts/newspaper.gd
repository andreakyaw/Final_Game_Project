extends Control

var pendingPhoto: Image
var pendingCount: int
@onready var photo = $"photo"
@onready var headline = $"headline"
@onready var article = $"article"
@onready var x:Button = $"x"


func _ready():
	x.pressed.connect(close)


func showNewspaper(photoData: Dictionary) -> void:
	self.visible = true
	headline.text = photoData["id"]
	article.text = photoData["situation"]

	photo.texture = ImageTexture.create_from_image(photoData["image"])
	
	
#if you walk up to bed, press e to sleep, in sleep phase show submit photo UI, after you confirm which photo, newspaper UI shows up

func close():
	self.visible = false
