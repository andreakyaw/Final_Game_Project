extends Resource

class_name entries


@export var data: Array[diaryEntry] = []


func getEntry(number:int)-> diaryEntry:
	return data[number] 
