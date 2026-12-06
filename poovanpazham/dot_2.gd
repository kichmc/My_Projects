extends Node2D
class_name dot
var dragging := false
var drag_offset := Vector2.ZERO
var pos := Vector2.ZERO
var in_area = false
var Selected_area := Vector2.ZERO
var exited_area := Vector2.ZERO
var board 
var suc_snap = false
var last_pos := Vector2.ZERO
var turn = 1
var bros :Array
var done
var all_done
@export_enum("Black","Red") var player
func _ready() -> void:
    bros.clear()
    print(player)
    last_pos = global_position
    $Area2D.input_event.connect(_on_area_input)
    $Area2D.area_entered.connect(_entered)
    $Area2D.area_exited.connect(exited)
    board = get_tree().current_scene
func _on_area_input(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
            if board.turn == 1 and player == 0:
              dragging = true
            elif board.turn == -1 and player == 1:
              dragging = true
            drag_offset = global_position - get_global_mouse_position()
            get_viewport().set_input_as_handled()


func _input(event: InputEvent) -> void:
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
            dragging = false
            if in_area and not board.selected_pos.has(pos):
              if bros.has(pos) and board.count >= 6 or board.count < 6:
                print(board.count)
                print("yeahh")
                all_done = true
            if all_done:
                      print("bros :",bros)
                      board.count += 1
                      global_position = pos
                      suc_snap= true
                      last_pos = pos
                      board.selected_pos.append(pos)
                      board.turn = board.turn * -1
                      global_position = last_pos
                      all_done = false
            elif not bros.has(pos) and board.count > 6:
              global_position = last_pos
              all_done= false
            elif in_area and board.selected_pos.has(pos):
              global_position = last_pos
              all_done = false


func _process(_delta: float) -> void:
  if dragging:
        global_position = get_global_mouse_position() + drag_offset

    
    
func _entered(area: Area2D):
    in_area = true
    pos = area.global_position
func exited(area: Area2D):
    if suc_snap:
     bros.clear()
     in_area = false
     exited_area = area.global_position
     suc_snap = false
     board.selected_pos.erase(exited_area)
    
