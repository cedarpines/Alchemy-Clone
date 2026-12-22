class_name Element extends Node2D

# Properties
@onready var sprite: Sprite2D = get_node("Sprite2D")
@onready var area: Area2D = get_node("Area2D")

@export var type : String = "default"

signal grabbed(element: Element)
signal released(element: Element)
signal combined(top_elt: Element, bot_elt: Element)

var dragging: bool = false
var bot_area: Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.texture = load("res://assets/sprites/" + type + ".png")
	grabbed.emit(self)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dragging:
		global_position = get_viewport().get_mouse_position()


func _input(event: InputEvent) -> void:
	# if dragging and release left button, signal up
	# used to allow dropping in certain area only
	if dragging and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT \
	 and not event.pressed: 
		released.emit(self)
		check_combo()


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	# if input is a mouse click
	if event is InputEventMouseButton:
		# if its a left click
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			grabbed.emit(self)
			dragging = true
		# (Double counted by _input if enabled)
		#elif event.button_index == MOUSE_BUTTON_LEFT and !event.pressed:
			#released.emit(self)
			#check_combo()


func _on_area_2d_area_entered(area: Area2D) -> void:
	## Save area for check after drop
	bot_area = area


func check_combo() -> void:
	if area.overlaps_area(bot_area):
		combined.emit(self, bot_area.owner)
