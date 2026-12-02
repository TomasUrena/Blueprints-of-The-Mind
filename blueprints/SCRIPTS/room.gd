extends Node2D

func _ready() -> void:
	pass # Replace with function body.

func _process(_delta: float) -> void:
	pass

func _on_placementmanager_movement() -> void:
	$CAMERA.continueMoving()

func _on_placementmanager_stop_camera() -> void:
	$CAMERA.stopMoving()

func _on_toolbar_movement(movement : bool) -> void:
	if movement:
		$CAMERA.continueMoving()
	else:
		$CAMERA.stopMoving()
	pass # Replace with function body.
