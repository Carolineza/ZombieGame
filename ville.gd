extends Node3D

var humain_scene  = preload("res://humain.tscn")
var zombie_scene  = preload("res://zombie.tscn")

var nb_humains = 150
var nb_zombies = 150

func _ready() -> void:
	for i in range(nb_humains):
		var hum: RigidBody3D = humain_scene.instantiate()
		hum.position = Vector3(randf_range(-25,25), 1, randf_range(-25,25))
		add_child(hum)

	for i in range(nb_zombies):
		var zomb: RigidBody3D = zombie_scene.instantiate()
		zomb.position = Vector3(randf_range(-25,25), 1, randf_range(-25,25))
		add_child(zomb)
