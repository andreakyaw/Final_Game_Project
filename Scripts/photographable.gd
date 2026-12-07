extends Resource

class_name photographable 

@export var id: String = ""
@export var headline: String = ""
@export var photographed: bool



func getId()-> String:
	return id
	
func getHeadline()-> String:
	return headline
	
func getIfPhotographed()-> bool:
	return photographed
