extends Resource


class_name diaryEntry

@export var entryNumber: int 
@export var content: String = ""
@export var found: bool



func getText()-> String:
	return content
