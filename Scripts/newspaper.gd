extends Control

var pendingPhoto: Image
var pendingCount: int
@onready var photo = $"photo"
@onready var headline = $"headline"
#@onready var article = $"article"
@onready var x:Button = $"x"


@export var newsData: newsContent = preload("res://resources/newsPaperContent.tres")

signal newspaperClosed

func _ready():
	x.pressed.connect(close)


func showNewspaper(photoData: Dictionary) -> void:
	self.visible = true
	
	headline.text = photoData["situation"]
	
	#var id = photoData["id"]
	#if(newsData.getContent(id)!= null):
	#	headline.text = photoData["situation"]
	#	article.text = newsData.getContent(id).body
	#else: #replace later with a default article for each day
	#	headline.text = "nothing"
	#	article.text = "nothing"

	photo.texture = ImageTexture.create_from_image(photoData["image"])
	photo.show()
	
	
#if you walk up to bed, press m to sleep, in sleep phase show submit photo UI, after you confirm which photo, newspaper UI shows up

#if chud doesn't submit photo or submits photo with nothing
func showDefaultNewspaper() -> void:
	self.visible = true
	headline.text = TimeManager.getDefaultNews()
	photo.show()
	
	#they may not have a photo
func close():
	self.visible = false
	newspaperClosed.emit()
