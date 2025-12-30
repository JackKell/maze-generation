class_name MazeGrid
extends Node3D

@export var MAZE_CELL_SCENE: PackedScene
@export var size: Vector2i = Vector2i(5, 5)
@export var cell_size: Vector2 = Vector2.ONE

var _cells: Dictionary[Vector2i, MazeCell] = {}

func _ready() -> void:
	initalize()

func initalize() ->  void:
	prepare()
	configure_grid()

func prepare() -> void:
	for x in range(size.x):
		for y in range(size.y):
			var new_cell: MazeCell = MAZE_CELL_SCENE.instantiate()
			var coords: Vector2i = Vector2i(x, y)
			new_cell.coords = coords
			new_cell.position = Vector3(x, 0, -y)
			_cells.set(coords, new_cell)
			add_child(new_cell, true)

func configure_grid():
	for coords: Vector2i in _cells.keys():
		var cell: MazeCell = _cells.get(coords)
		cell.north = _cells.get(coords + Vector2i(0, 1))
		cell.south = _cells.get(coords + Vector2i(0, -1))
		cell.east = _cells.get(coords + Vector2i(1, 0))
		cell.west = _cells.get(coords + Vector2i(-1, 0))

func get_cell(coords: Vector2i) -> MazeCell:
	return _cells.get(coords)

func get_cells() -> Array[MazeCell]:
	return _cells.values()
	
func get_grid() -> Dictionary[Vector2i, MazeCell]:
	return _cells.duplicate()

func reset() -> void:
	for cell: MazeCell in _cells.values():
		cell.clear_links()
