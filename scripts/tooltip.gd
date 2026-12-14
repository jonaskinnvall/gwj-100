class_name Tooltip
extends Control

@export var trigger_node: Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if trigger_node is Node2D or trigger_node is Control:
		trigger_node.mouse_entered.connect(_on_area_mouse_entered)
		trigger_node.mouse_exited.connect(_on_area_mouse_exited)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_area_mouse_entered() -> void:
	print("hover")


func _on_area_mouse_exited() -> void:
	print("leave hover")
