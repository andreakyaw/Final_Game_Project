extends Node
#vision: Keeps track of day. we want it to span 7 days

class_name timeManager

var maxDays = 7
var currentDay = 0


@export var eventData: Dictionary[int, events] = {}

#default newsArticle
@export var newsArticles: Dictionary[int, String] = {}


func incrementDay():
	if(currentDay<maxDays):
		currentDay=currentDay + 1
		
func getDefaultNews():
	return newsArticles.get(currentDay)
	
func getEvents():
	return eventData.get(currentDay)
