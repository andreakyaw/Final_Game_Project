extends Control

var pendingPhoto: Image
var pendingCount: int
@onready var photo = $"photo"
@onready var headline = $"headline"
#@onready var article = $"article"
@onready var x:Button = $"x"


@export var newsData: newsContent = preload("res://resources/newsPaperContent.tres")


func _ready():
	x.pressed.connect(close)


func showNewspaper(photoData: Dictionary) -> void:
	self.visible = true
	
	headline.text = photoData["situation"]
	
	var id = photoData["id"]
	#if(newsData.getContent(id)!= null):
	#	headline.text = photoData["situation"]
	#	article.text = newsData.getContent(id).body
	#else: #replace later with a default article for each day
	#	headline.text = "nothing"
	#	article.text = "nothing"

	photo.texture = ImageTexture.create_from_image(photoData["image"])
	
	
#if you walk up to bed, press e to sleep, in sleep phase show submit photo UI, after you confirm which photo, newspaper UI shows up

func close():
	self.visible = false
