class_name MazeCell
extends Node3D

const _NULL_INDEX: int = -1

@onready var east_wall: MeshInstance3D = %EastWall
@onready var north_east_wall: MeshInstance3D = %NorthEastWall
@onready var north_wall: MeshInstance3D = %NorthWall
@onready var north_west_wall: MeshInstance3D = %NorthWestWall
@onready var south_east_wall: MeshInstance3D = %SouthEastWall
@onready var south_wall: MeshInstance3D = %SouthWall
@onready var south_west_wall: MeshInstance3D = %SouthWestWall
@onready var west_wall: MeshInstance3D = %WestWall
@onready var coords_label_3d: Label3D = %CoordsLabel3D

var coords: Vector2i
var links: Array[MazeCell]

var north: MazeCell
var east: MazeCell
var south: MazeCell
var west: MazeCell

func _ready() -> void:
	coords_label_3d.text = "( "+ str(coords.x) + "," + str(coords.y) +" )"

func get_neighbors() -> Array[MazeCell]:
	var neighbors: Array[MazeCell] = []
	if north:
		neighbors.append(north)
	if south:
		neighbors.append(south)
	if east:
		neighbors.append(east)
	if west:
		neighbors.append(west)
	return neighbors

func link(other_cell: MazeCell, bidirectional: bool = true) -> void:
	if !links.has(other_cell):
		links.append(other_cell)
		if bidirectional:
			other_cell.link(self, false)
		update_walls()

func unlink(other_cell: MazeCell, bidirectional: bool = true) -> void:
	var index: int = links.find(other_cell)
	if index != _NULL_INDEX:
		links.remove_at(index)
		if bidirectional:
			other_cell.unlink(self, false)
		update_walls()

func update_walls() -> void:
	var has_north_wall: bool = !is_linked(north)
	var has_east_wall: bool = !is_linked(east)
	var has_south_wall: bool = !is_linked(south)
	var has_west_wall: bool = !is_linked(west)
	north_wall.visible = has_north_wall
	east_wall.visible = has_east_wall
	south_wall.visible = has_south_wall
	west_wall.visible = has_west_wall
	north_east_wall.visible = has_north_wall or has_east_wall
	south_east_wall.visible = has_south_wall or has_east_wall
	south_west_wall.visible = has_south_wall or has_west_wall
	north_west_wall.visible = has_north_wall or has_west_wall

func is_linked(other_cell: MazeCell) -> bool:
	return links.has(other_cell)

func clear_links() -> void:
	links.clear()
	update_walls()
