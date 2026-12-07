extends Resource

class_name entries


@export var data: Array[diaryEntry] = []


func getEntry(number:int)-> diaryEntry:
	if number >= 0 and number < data.size():
		return data[number]
	return null
