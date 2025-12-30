extends MazeGenerator

@onready var current_cell_tracker: Node3D = $CurrentCellTracker
@onready var connection_ring: Node3D = $ConnectionRing

var is_generating: bool = false

func generate() -> void:
	if is_generating:
		return
	is_generating = true
	current_cell_tracker.visible = true
	connection_ring.visible = true
	maze_grid.reset()
	for y in range(maze_grid.size.y):
		for x in range(maze_grid.size.x):
			var cell = maze_grid.get_cell(Vector2i(x, y))
			var candidates: Array[MazeCell] = []
			if cell.east:
				candidates.append(cell.east)
			if cell.north:
				candidates.append(cell.north)
			current_cell_tracker.global_position = cell.global_position
			if !candidates.is_empty():
				var picked: MazeCell = candidates.pick_random()
				cell.link(picked)
				connection_ring.global_position = picked.global_position
			await get_tree().create_timer(0.1).timeout
	is_generating = false
	current_cell_tracker.visible = false
	connection_ring.visible = false
