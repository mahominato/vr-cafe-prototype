extends RigidBody3D

var held_by = null

# Вызывается при подъёме объекта
func pick_up(controller):
	held_by = controller
	mode = RigidBodyMode.Kinematic  # новый способ!

# Вызывается при отпускании объекта
func drop():
	held_by = null
	mode = RigidBodyMode.Rigid  # новый способ!

# Обрабатывает физику, если объект поднят
func _physics_process(delta):
	if held_by:
		global_transform = held_by.global_transform
