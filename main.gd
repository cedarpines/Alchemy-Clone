extends Control

const element_scn = preload("res://element.tscn")

@onready var combine_area = $CombineArea
@onready var btn_container = $PanelContainer/HBoxContainer/Elements/VBoxContainer

var mouse_in_combine_area
var current_elt: Element

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Connect buttons to button pressed signal with text parameter
	for btn in btn_container.get_children():
		if btn is Button:
			btn.button_down.connect(_on_elt_button_down.bind(btn.text))
	
	# Only allow picking one object at a time, topmost
	get_viewport().physics_object_picking_sort = true
	get_viewport().physics_object_picking_first_only = true



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event):
	pass


## Create a new elt instance w/ type, connect signals, follow mouse
func spawn_elt(t: String) -> void:
	var elt = element_scn.instantiate()
	elt.type = t
	elt.released.connect(_on_elt_released)
	elt.grabbed.connect(_on_elt_grabbed)
	elt.combined.connect(_on_elt_combine)
	add_child(elt)
	elt.global_position = get_global_mouse_position()
	elt.dragging = true


## Spawn an element corresponding to the button pressed
func _on_elt_button_down(t: String) -> void:
	spawn_elt(t.to_lower())


## Force elt to drop only when in combine area
func _on_elt_released(elt: Element) -> void:
	if elt.area.overlaps_area(combine_area):
		elt.dragging = false
		current_elt = elt


## Draws element being dragged on top
func _on_elt_grabbed(elt: Element) -> void:
	current_elt = elt
	current_elt.move_to_front()


## Acts on combination
func _on_elt_combine(top_elt: Element, bot_elt: Element):
	var type1 = top_elt.type
	var type2 = bot_elt.type
