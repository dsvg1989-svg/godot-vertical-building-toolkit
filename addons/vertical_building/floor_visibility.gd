class_name VBTfloorVisibility
extends Node3D
## Explicit runtime floor visibility. Register visual-only roots, not gameplay nodes.

signal active_floor_changed(floor_id: int)
signal exterior_restored

var _floors: Dictionary = {}
var _original_visibility: Dictionary = {}
var _inside := false
var _active_floor := 0

func register_floor(floor_id: int, visual_root: Node3D) -> bool:
	if not is_instance_valid(visual_root) or _floors.has(floor_id):
		return false
	if _floors.values().has(visual_root):
		return false
	_floors[floor_id] = visual_root
	_original_visibility[floor_id] = visual_root.visible
	_apply()
	return true

func set_active_floor(floor_id: int) -> bool:
	if not _floors.has(floor_id) or not is_instance_valid(_floors[floor_id]):
		return false
	_inside = true
	_active_floor = floor_id
	_apply()
	active_floor_changed.emit(floor_id)
	return true

func restore_exterior() -> void:
	_inside = false
	_apply()
	exterior_restored.emit()

func _apply() -> void:
	for floor_id in _floors:
		var root = _floors[floor_id]
		if is_instance_valid(root):
			root.visible = _original_visibility[floor_id] and (not _inside or floor_id <= _active_floor)
