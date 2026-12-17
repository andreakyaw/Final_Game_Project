extends Node

#godot please tell me there is another way...
#this serves as a dialogueManager. How many times has an interact been pressed
var sceneStart: bool = true
var dialogueLocked: bool = false
var smileClicked = 0
var whiteboardClicked = 0
var corkboardClicked = 0
var sierraClickedMonday = 0
var lonerClicked = 0
var girliesClicked = 0
var wolvesClicked = 0
var RAClicked = 0
var interviewed = false
var morning = false

#nerds
var nerdsClicked = 0
var nerdsClicksSinceScheduleTalk = 0
var nerdsClicksSinceUSBTalk = 0
var litcher = false
var linkedLists = false


#lab door
var discussedUSBwNerds = false 
var hasKeys = false
var hasUSB = false
var hasSchedule = false
var knowsLabLocked = false
var labDoorClickedPostUSB = 0

#janitor
var janitorClicked = 0
var janitorClickedSinceKeyTalk = 0
var friendsWithJanitor = false

var talkedToSteph = false

#taylor
var closeWithTaylor = false

var endGame = false
