extends Control

func _on_start_button_pressed() -> void:
	GameManager.world_manager.load_ui("Collection")
	GameManager.world_manager.active_ui.play_all()


func _on_collection_button_pressed() -> void:
	GameManager.world_manager.load_ui("Collection")
