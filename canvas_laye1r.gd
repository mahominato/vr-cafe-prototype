extends CanvasLayer

func _on_play_pressed():
	# Ищем свинку по имени узла 'pih'
	var pig = get_tree().root.find_child("pih", true, false)
	
	if pig:
		# Ищем AnimationPlayer внутри свинки
		var anim = pig.find_child("AnimationPlayer", true, false)
		if anim:
			# Название анимации в точности как на вашем скриншоте
			anim.play("Armature|animasi idle")
			
			# Обновляем текст кнопки (выполнение требования по HUD)
			$Panel/Button.text = "Status: Playing"
			print("Анимация запущена!")
		else:
			print("Ошибка: AnimationPlayer не найден")
	else:
		print("Ошибка: Узел 'pih' не найден")


func _on_button_pressed():
	pass # Replace with function body.
