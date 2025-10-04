extends CanvasLayer

signal start_game

func show_message(text):
	$MessageLabel.text = text
	$MessageLabel.show()
	$MessageTimer.start()
	
func show_game_over():
		show_message("Game over!")
		await $MessageTimer.timeout
		$MessageLabel.text = "Dodge the creeps"
		$MessageLabel.show()
		await  get_tree().create_timer(1.0).timeout
		$StartGameButton.show()
		
func update_score(score):
	$ScoreLabel.text = 	str(score)
	
	

func _on_start_game_button_pressed():
	$StartGameButton.hide()
	start_game.emit()
	


func _on_message_timer_timeout() -> void:
	$MessageLabel.hide()
