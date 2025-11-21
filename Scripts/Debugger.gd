extends PanelContainer


@onready var commandBox : CodeBox = $MarginContainer/CommandBox
var activeRobot : Robot

func _ready() -> void:
	var robotNodes = get_tree().get_nodes_in_group("Robot")
	for node in robotNodes: 
		var robot : Robot = node as Robot
		robot.activeLine.connect(setActiveLine)
		robot.toggleTracker.connect(toggleTrackerView)

func toggleTrackerView(robot: Robot):
	self.visible = true
	activeRobot = robot
	loadFromRobot(robot)

func loadFromRobot(robot : Robot):
	commandBox.clearChildren()
	commandBox.robotToCompiler(robot.commandIArray)

func setActiveLine(iteration: int):
	commandBox.setActiveChild(iteration)
