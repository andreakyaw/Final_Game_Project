extends Node
#vision: Keeps track of day. we want it to span 7 days

class_name timeManager

var maxDays = 7
var currentDay = 0
var objectiveMet = true
var diaryFound = true

@export var eventData: Dictionary[int, events] = {}

#default newsArticle
@export var newsArticles: Dictionary[int, String] = {
	0: "Pages and Polaroids",
	1: "Absolutely nothing!",
	2: "Absolutely nothing!",
	3: "Absolutely nothing!",
	4: "Absolutely nothing!",
	5: "Absolutely nothing!",
	6: "Absolutely nothing!",
	7: "Absolutely nothing!"
}


func incrementDay():
	if(currentDay<maxDays):
		currentDay=currentDay + 1
		objectiveMet = false   #reset objective per day
		
func getDefaultNews():
	return newsArticles.get(currentDay)
	
func getEvents():
	return eventData.get(currentDay)

func completeObjective():
	objectiveMet = true
	
func canIsleepYet()->bool:
	return objectiveMet
	
