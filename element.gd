class_name Element extends Node2D

# Properties
@onready var sprite: Sprite2D = get_node("Sprite2D")
@onready var area: Area2D = get_node("Area2D")

@export var type : String = "default"

signal grabbed(element: Element)
signal released(element: Element)

var dragging: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.texture = load("res://assets/sprites/" + type + ".png")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dragging:
		global_position = get_viewport().get_mouse_position()


func _input(event: InputEvent) -> void:
	# if dragging and release left button, isgnal up
	if dragging and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT \
	 and not event.pressed: 
		released.emit(self)


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	# if input is a mouse click
	if event is InputEventMouseButton:
		# if its a left click
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			grabbed.emit(self)
			dragging = true
		# if the left button is not being pressed
		elif event.button_index == MOUSE_BUTTON_LEFT and !event.pressed:
			released.emit(self)
