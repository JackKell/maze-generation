extends MazeGenerator

const GROUP_MARKER_SCENE: PackedScene = preload("uid://dfji6oeesxni0")
const TARGET_MARKER_SCENE: PackedScene = preload("uid://bso6gtajkloen")

@onready var current_cell_tracker: Node3D = $CurrentCellTracker

var is_generating: bool = false

var _breadcrumbs: Array[Node3D] = []
var _finished_marks: Array[Node3D] = []

func generate() -> void:
	if is_generating:
		return
	is_generating = true
	maze_grid.reset()
	_clear_finished_marks()
	_clear_bread_crumbs()
	var unvisited: Array[MazeCell] = maze_grid.get_cells()
	unvisited.shuffle()
	var visited: Dictionary[MazeCell, bool] = {}
	var first_finished: MazeCell = unvisited.pop_front()
	print(first_finished.coords)
	visited.set(first_finished, true)
	_add_finished_mark(first_finished)
	while !unvisited.is_empty():
		var start: MazeCell = unvisited.pick_random()
		var path: Array[MazeCell] = [start]
		var current: MazeCell = start
		var previous: MazeCell = null
		
		while true:
			var options: Array[MazeCell] = current.get_neighbors()
			var previous_index: int = options.find(previous)
			if previous_index != -1:
				options.remove_at(previous_index)
			previous = current
			current = options.pick_random()
			current_cell_tracker.global_position = current.global_position
			await get_tree().create_timer(0.1).timeout
			if visited.has(current):
				# finish and link everything
				path.append(current)
				for index: int in range(1, len(path)):
					var a: MazeCell = path.get(index - 1)
					var b: MazeCell = path.get(index)
					if unvisited.has(a):
						unvisited.remove_at(unvisited.find(a))
					if visited.get(a, false) == false:
						visited.set(a, true)
						_add_finished_mark(a)
					if unvisited.has(b):
						unvisited.remove_at(unvisited.find(b))
					if visited.get(b, false) == false:
						visited.set(b, true)
						_add_finished_mark(b)
					a.link(b)
				_clear_bread_crumbs()
				break
			elif path.has(current):
				# reset the path
				path.clear()
				#path.append(current)
				_clear_bread_crumbs()
				#_add_bread_crumb(current)
			else:
				# log the path
				path.append(current)
				_add_bread_crumb(current)
	_clear_finished_marks()
	is_generating = false
	
func _clear_bread_crumbs() -> void:
	for breadcrub: Node3D in _breadcrumbs:
		breadcrub.queue_free()
	_breadcrumbs.clear()

func _add_bread_crumb(cell: MazeCell) -> void:
	var bread_crumb: Node3D = GROUP_MARKER_SCENE.instantiate()
	add_child(bread_crumb)
	_breadcrumbs.append(bread_crumb)
	bread_crumb.global_position = cell.global_position

func _add_finished_mark(cell: MazeCell) -> void:
	var finished_mark: Node3D = TARGET_MARKER_SCENE.instantiate()
	add_child(finished_mark)
	_finished_marks.append(finished_mark)
	finished_mark.global_position = cell.global_position

func _clear_finished_marks() -> void:
	for finished_mark: Node3D in _finished_marks:
		finished_mark.queue_free()
	_finished_marks.clear()
