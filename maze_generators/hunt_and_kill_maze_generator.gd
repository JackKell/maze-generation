extends MazeGenerator

func generate() -> void:
	maze_grid.reset()
	var unvisited: Array[MazeCell] = maze_grid.get_cells()
	unvisited.shuffle()
	var visited: Dictionary[MazeCell, bool] = {}
	var first_visited: MazeCell = unvisited.pop_front()
	visited.set(first_visited, true)
	var current: MazeCell = first_visited
	while !unvisited.is_empty():
		var unvisited_neighbors: Array[MazeCell] = []
		for neighbor: MazeCell in current.get_neighbors():
			if !visited.has(neighbor):
				unvisited_neighbors.append(neighbor)
		if !unvisited_neighbors.is_empty():
			# Link to unvisted neighbor
			var next: MazeCell = unvisited_neighbors.pick_random()
			for i in range(len(unvisited)):
				var cell: MazeCell = unvisited.get(i)
				if cell == next:
					unvisited.remove_at(i)
					break
			visited.set(next, true)
			current.link(next)
			current = next
		else:
			# Find new start point
			for i in range(len(unvisited)):
				var candidate: MazeCell = unvisited.get(i)
				var visited_neighbors: Array[MazeCell] = []
				for neighbor: MazeCell in candidate.get_neighbors():
					if visited.has(neighbor):
						visited_neighbors.append(neighbor)
				if !visited_neighbors.is_empty():
					visited.set(candidate, true)
					for j in range(len(unvisited)):
						var cell: MazeCell = unvisited.get(j)
						if cell == candidate:
							unvisited.remove_at(j)
							break
					current = candidate
					candidate.link(visited_neighbors.pick_random())
					break

func _get_visited_neighbors(cell: MazeCell, visited: Dictionary[MazeCell, bool]) -> Array[MazeCell]:
	var visited_neighbors: Array[MazeCell] = []
	for neighbor: MazeCell in cell.get_neighbors():
		if visited.has(neighbor):
			visited_neighbors.append(neighbor)
	return []
