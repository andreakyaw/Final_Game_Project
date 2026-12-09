extends Area2D
var slept = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.hide()
	$"../BackgroundNight".hide()
	$"../BackgroundDay".hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if slept == true:
		return
	#dont show it until the blck screen dissapears
	if $"../Start/ColorRect".is_visible_in_tree():
		return
	if overlaps_body($"../Gaby"):#if Gaby is near bed
		$Label.show()
		if Input.is_physical_key_pressed(KEY_E):
			slept = true #she cants sleep again
			$Label.hide()
			#hide Gaby from screen
			$"../Gaby".set_physics_process(false)
			$"../Gaby".hide()
			#change the room to be nighttime
			$"../BackgroundNoFilter".hide()
			$"../BackgroundNight".show()
			$"../BackgroundDay".hide()
			await get_tree().create_timer(3).timeout
			#now show daytime
			$"../BackgroundNoFilter".hide()
			$"../BackgroundNight".hide()
			$"../BackgroundDay".show()
			$"../Gaby".show()
			$"../Gaby".set_physics_process(true)
	else:
		$Label.hide()
