extends Resource


class_name newsContent


@export var data: Dictionary[String, headlineData] = {}


func getContent(id:String)-> headlineData:
	return data.get(id)
	
