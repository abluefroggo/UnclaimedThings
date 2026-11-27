extends Area2D

@export var item_data: ItemData

@onready var sprite: Sprite2D = $sprite

signal item_clicked(item)

var dragging := false
func _ready():
	if item_data:
		sprite.texture = item_data.texture
		print(item_data.item_name)
		print(item_data.description)
	else:
		print("No Item Data")

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		dragging = true
		item_clicked.emit(self)
func _input(event):
	if dragging and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		dragging = false
func _process(delta):
	if dragging:
		global_position = get_global_mouse_position()
