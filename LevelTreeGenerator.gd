extends Node2D
class_name LevelTreeGenerator

@export var levels: Array[PackedScene] = []
var levelNodePS : PackedScene = preload("res://LevelNode.tscn")
@export var gapBetweenNode : int = 100
@export var nodeSizeX : int = 64
@export var nodeSizeY : int = 64
@export var levelDetails: LevelDetailsController 
@export var lineColor: Color

var isReversed: bool = false
func _ready():
	var viewport = get_viewport_rect()
	var viewPortX = viewport.size.x
	var viewPortY = viewport.size.y
	global_position = Vector2(viewPortX / 2, viewPortY / 2)
	generateNodes()

func generateNodes():
	var i = 0
	var line: Line2D = Line2D.new()
	line.default_color = lineColor
	#line.global_position = self.global_position
	add_child(line)
	var sixCounter: int = 0
	for level in levels:
			
		var levelNodeS = levelNodePS.instantiate()
		var levelNode = levelNodeS as LevelNode
		levelNode.levelScene = level
		add_child(levelNodeS)
		var nodePos : Vector2 = Vector2.ZERO
		nodePos = Vector2(getXCoords(i),getYCoords(i))
		levelNodeS.global_position = nodePos
		line.add_point(nodePos - global_position)
		levelNode.levelClicked.connect(onLevelClick)
		
		i += 1
	pass

func getXCoords(i):
	return global_position.x + i * (gapBetweenNode + nodeSizeX)

func getYCoords(i): 
	return global_position.y
	#if isReversed:
		#return ( i * (gapBetweenNode + nodeSizeY)) - global_position.y 
	#else:
		#return ( i * (gapBetweenNode + nodeSizeY)) + global_position.y / 2

func onLevelClick(levelNode: LevelNode):
	levelDetails.initializeDetails(levelNode)
	pass
