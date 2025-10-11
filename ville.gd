extends Node3D

var humain_scene = preload("res://humain.tscn")
var zombie_scene = preload("res://zombie.tscn")

var nb_humains = 100
var nb_zombies = 80

var score_label: Label  # référence au texte affiché à l’écran

func _ready() -> void:
	# Récupère le label dans la scène
	score_label = get_node("CanvasLayer/ScoreLabel")

	# Création des humains
	for i in range(nb_humains):
		var hum: RigidBody3D = humain_scene.instantiate()
		hum.position = Vector3(randf_range(-25, 25), 1, randf_range(-25, 25))
		add_child(hum)

	# Création des zombies
	for i in range(nb_zombies):
		var zomb: RigidBody3D = zombie_scene.instantiate()
		zomb.position = Vector3(randf_range(-25, 25), 1, randf_range(-25, 25))
		add_child(zomb)

	# Mise à jour initiale du score
	_update_score()

func _process(delta: float) -> void:
	_update_score()  # mise à jour continue du compteur

func _update_score() -> void:
	# Compte combien de noeuds sont encore dans les groupes
	var nb_humains_restants = get_tree().get_nodes_in_group("Humain").size()
	var nb_zombies_restants = get_tree().get_nodes_in_group("Zombie").size()

	# Met à jour le texte du label
	if score_label:
		score_label.text = "Humains : %d | Zombies : %d" % [nb_humains_restants, nb_zombies_restants]
