extends MazeGenerator

@onready var group_marker: Node3D = $GroupMarker

func generate() -> void:
	group_marker.visible = true
	maze_grid.reset()
	var start: MazeCell = maze_grid.get_cells().pick_random()
	var visited: Dictionary[MazeCell, bool] = {}
	visited.set(start, true)
	var stack: Array[MazeCell] = [start]
	group_marker.global_position = start.global_position
	while !stack.is_empty():
		var current: MazeCell = stack.get(len(stack) - 1)
		#group_marker.global_position = current.global_position
		var tween = create_tween()
		tween.tween_property(group_marker, "global_position", current.global_position, 0.08)
		await tween.finished
		var unvisited_neighbors: Array[MazeCell] = []
		for neighbor: MazeCell in current.get_neighbors():
			if !visited.has(neighbor):
				unvisited_neighbors.append(neighbor)
		if unvisited_neighbors.is_empty():
			stack.pop_back()
		else:
			var next: MazeCell = unvisited_neighbors.pick_random()
			visited.set(next, true)
			current.link(next)
			stack.append(next)
	group_marker.visible = false
