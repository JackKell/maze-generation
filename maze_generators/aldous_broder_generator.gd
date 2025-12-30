extends MazeGenerator

var is_generating: bool = false

func generate() -> void:
	if is_generating:
		return
	is_generating = true
	maze_grid.reset()
	var random_index: Vector2i = Vector2i(randi() % maze_grid.size.x, randi() % maze_grid.size.y)
	var unvisited = maze_grid.size.x * maze_grid.size.y - 1
	var current_cell: MazeCell = maze_grid.get_cell(random_index)
	while unvisited > 0:
		var neighbor: MazeCell = current_cell.get_neighbors().pick_random()
		if neighbor.links.is_empty():
			current_cell.link(neighbor)
			unvisited -= 1
		current_cell = neighbor
	is_generating = false
