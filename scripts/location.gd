class_name Location
extends Node2D

@onready var detection_area: Area2D = %DetectionArea


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	detection_area.input_event.connect(_on_area_input_event)
	detection_area.mouse_entered.connect(_on_area_mouse_entered)
	detection_area.mouse_exited.connect(_on_area_mouse_exited)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_area_mouse_entered() -> void:
	print("hover")


func _on_area_mouse_exited() -> void:
	print("leave hover")


func _on_area_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		print("viewport: ", viewport)
		print("event: ", event)
		print("shape_idx: ", shape_idx)
