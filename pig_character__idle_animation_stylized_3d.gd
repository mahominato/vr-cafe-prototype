extends Node3D

@onready var ap = $AnimationPlayer # Ссылка на плеер анимаций

func play_pig_animation():
	if ap:
		ap.play("Armature|animasi idle") # ЗАМЕНИТЕ "idle" на ваше название из Шага 1
		print("Анимация запущена через код!")
