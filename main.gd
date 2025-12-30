extends Node3D


@onready var binary_tree_button: Button = %BinaryTreeButton
@onready var side_winder_button: Button = %SideWinderButton
@onready var aldous_broder_button: Button = %AldousBroderButton
@onready var wilsons_button: Button = %WilsonsButton
@onready var hunt_and_kill_button: Button = %HuntAndKillButton
@onready var recursive_backtracker_button: Button = %RecursiveBacktrackerButton

@onready var binary_tree_maze_generation: MazeGenerator = $BinaryTreeMazeGenerator
@onready var sidewinder_maze_generator: MazeGenerator = $SidewinderMazeGenerator
@onready var aldous_broder_maze_generator: MazeGenerator = $AldousBroderMazeGenerator
@onready var willisons_maze_generator: MazeGenerator = $WillisonsMazeGenerator
@onready var hunt_and_kill: MazeGenerator = $HuntAndKill
@onready var recursive_backtracker: MazeGenerator = $RecursiveBacktracker

func _ready() -> void:
	binary_tree_button.pressed.connect(_on_binary_tree_button_pressed)
	side_winder_button.pressed.connect(_on_side_winder_button_pressed)
	aldous_broder_button.pressed.connect(_on_aldous_broder_button_pressed)
	wilsons_button.pressed.connect(_wilsons_button_pressed)
	hunt_and_kill_button.pressed.connect(_hunt_and_kill_button_pressed)
	recursive_backtracker_button.pressed.connect(_recursive_backtracker_button_pressed)
	

func _on_binary_tree_button_pressed() -> void:
	binary_tree_maze_generation.generate()

func _on_side_winder_button_pressed() -> void:
	sidewinder_maze_generator.generate()
	
func _on_aldous_broder_button_pressed() -> void:
	aldous_broder_maze_generator.generate()

func _wilsons_button_pressed() -> void:
	willisons_maze_generator.generate()

func _hunt_and_kill_button_pressed() -> void:
	hunt_and_kill.generate()
	
func _recursive_backtracker_button_pressed() -> void:
	recursive_backtracker.generate()
