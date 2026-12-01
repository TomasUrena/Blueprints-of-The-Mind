extends Node2D

func _ready() -> void:
	pass # Replace with function body.

func _process(_delta: float) -> void:
	pass

func _on_placementmanager_movement() -> void:
	$CAMERA.continueMoving()

func _on_placementmanager_stop_camera() -> void:
	$CAMERA.stopMoving()
