extends MazeGenerator

const GROUP_MARKER_SCENE: PackedScene = preload("uid://dfji6oeesxni0")
const TARGET_MARKER_SCENE: PackedScene = preload("uid://bso6gtajkloen")

var is_generating: bool = false

func generate() -> void:
	if is_generating:
		return
	is_generating = true
	maze_grid.reset()
	var last_row_index = maze_grid.size.y - 1
	var last_col_index = maze_grid.size.x - 1
	var group_markers: Array[Node3D] = []
	for y in range(maze_grid.size.y):
		var run: Array[MazeCell] = []
		for x in range(maze_grid.size.x):
			var current_cell: MazeCell = maze_grid.get_cell(Vector2i(x, y))
			var group_marker: Node3D = GROUP_MARKER_SCENE.instantiate()
			add_child(group_marker)
			group_marker.global_position = current_cell.global_position
			group_markers.append(group_marker)
			run.append(current_cell)
			if y != last_row_index and (x == last_col_index or randi() % 2 == 1):
				# Close Run
				var random_cell: MazeCell = run.pick_random()
				random_cell.link(random_cell.north)
				run.clear()
				var target_marker: Node3D = TARGET_MARKER_SCENE.instantiate()
				add_child(target_marker)
				target_marker.global_position = random_cell.north.global_position
				group_markers.append(target_marker)
				await get_tree().create_timer(0.2).timeout
				for marker in group_markers:
					marker.queue_free()
				group_markers.clear()
			else:
				# Continue Run
				if current_cell.east:
					current_cell.link(current_cell.east)
			await get_tree().create_timer(0.1).timeout
	for marker in group_markers:
		marker.queue_free()
	group_markers.clear()
	is_generating = false
