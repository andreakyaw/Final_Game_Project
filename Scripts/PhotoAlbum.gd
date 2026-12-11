extends Node
#gets images from the screenshots folder

var photos: Array[Dictionary] = []

signal photoUpdated


#the folder
const PHOTO_DIR = "user://screenshots/"


const DETAILS = "user://screenshots/details.json"

#load photos
func _ready():
	#open said folder
	var dir = DirAccess.open(PHOTO_DIR)
	
	if dir == null:
		print("no screenshots folder")
		return

	#keep all the specific details like id and headline in a json
	var details = {}
	if FileAccess.file_exists(DETAILS):
		var file = FileAccess.open(DETAILS, FileAccess.READ)
		details = JSON.parse_string(file.get_as_text())

		if not details is Dictionary:
			details = {}
	var files = dir.get_files()

	#now that we put a json file in screenshots, I don't want it to break and load in screenshots into album
	var pngFiles = []

	#keep only pngs
	for file in files:
		if file.ends_with(".png"):
			pngFiles.append(file)

	files = pngFiles
	
	#omfg it was sorting wrong this whole time because ss10 would come before ss2 omfg kms
	files.sort_custom(sortPhotos)
		
		
	#loads everything from screenshots folder. When we reload game, our beautiful photos are saved
	for file in files:
		var img = Image.new()
		var error = img.load(PHOTO_DIR + file)
		if error == OK:
			var info = details.get(file, {})
			photos.append({
				"image": img,
				"id": info.get("id", ""),  #get info from the json called details. before I was resetting it...
				"situation": info.get("situation", ""),
				"filename": file
			})
			
func addPhoto(img: Image, id: String, situation: String, filename: String):
	
	photos.append({"image": img,"id": id,"situation": situation,"filename": filename})
	
	_saveDetails()
	photoUpdated.emit()

#strip name ss and compare just the numbers, in retrospect I should have called it 1,2,3,4 
func sortPhotos(a,b):
	var A = int(a.get_basename().trim_prefix("ss"))
	var B = int(b.get_basename().trim_prefix("ss"))

	return A < B
	
	
#i hate json
func _saveDetails():
	var details = {}

	for p in photos:
		details[p["filename"]] = {
			"id": p["id"],
			"situation": p["situation"]
		}

	var file = FileAccess.open(DETAILS, FileAccess.WRITE)
	file.store_string(JSON.stringify(details))
	
	

	
	
	
	
