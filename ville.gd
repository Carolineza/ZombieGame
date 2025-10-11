extends Node3D

# === SCÈNES À CHARGER ===
var humain_scene = preload("res://humain.tscn")
var zombie_scene = preload("res://zombie.tscn")

# === PARAMÈTRES DU JEU ===
# Ces valeurs seront définies par le menu avant le lancement
var nb_humains: int = 0
var nb_zombies: int = 0

# === LABELS D'INTERFACE ===
var score_label: Label
var timer_label: Label  # Pour afficher le temps restant

# === GESTION DU TEMPS ===
var game_duration: float = 60.0  # Durée totale du jeu en secondes
var time_left: float             # Temps restant
var game_over: bool = false      # Indique si la partie est terminée


# ======================
#     INITIALISATION
# ======================
func _ready() -> void:
	# Récupération des labels dans la scène
	score_label = get_node("CanvasLayer/ScoreLabel")
	timer_label = get_node("CanvasLayer2/TimerLabel")

	# Initialisation du timer
	time_left = game_duration

	# --- Création des humains ---
	for i in range(nb_humains):
		var hum: RigidBody3D = humain_scene.instantiate()
		hum.position = Vector3(randf_range(-25, 25), 1, randf_range(-25, 25))
		add_child(hum)

	# --- Création des zombies ---
	for i in range(nb_zombies):
		var zomb: RigidBody3D = zombie_scene.instantiate()
		zomb.position = Vector3(randf_range(-25, 25), 1, randf_range(-25, 25))
		add_child(zomb)

	# Mise à jour initiale du score et du timer
	_update_score()
	_update_timer()


# ======================
#      MISE À JOUR
# ======================
func _process(delta: float) -> void:
	if game_over:
		return  # Stoppe tout si la partie est terminée

	# Décrémentation du temps
	time_left -= delta
	if time_left <= 0:
		time_left = 0
		_end_game()   # Appel de la fin du jeu
		return         # Empêche la réécriture "Temps restant : 0.0 s"

	# Mise à jour des affichages
	_update_timer()
	_update_score()


# ======================
#   MISE À JOUR SCORE
# ======================
func _update_score() -> void:
	var nb_humains_restants = get_tree().get_nodes_in_group("Humain").size()
	var nb_zombies_restants = get_tree().get_nodes_in_group("Zombie").size()

	if score_label:
		score_label.text = "Humains : %d | Zombies : %d" % [nb_humains_restants, nb_zombies_restants]


# ======================
#   MISE À JOUR TIMER
# ======================
func _update_timer() -> void:
	if timer_label:
		timer_label.text = "Temps restant : %.1f s" % time_left


# ======================
#      FIN DU JEU
# ======================
func _end_game() -> void:
	game_over = true

	# Comptage final
	var nb_humains_restants = get_tree().get_nodes_in_group("Humain").size()
	var nb_zombies_restants = get_tree().get_nodes_in_group("Zombie").size()

	# Détermination du résultat
	var result: String
	if nb_humains_restants > nb_zombies_restants:
		result = "🎉 Victoire des Humains !"
	elif nb_humains_restants < nb_zombies_restants:
		result = "💀 Défaite ! Les Zombies dominent."
	else:
		result = "🤝 Égalité parfaite !"

	# Affichage du message de fin à la place du timer
	if timer_label:
		timer_label.text = result
		timer_label.add_theme_color_override("font_color", Color.YELLOW)
		timer_label.add_theme_font_size_override("font_size", 28)

	# Désactive la physique pour tout figer à la fin
	for child in get_children():
		if child is RigidBody3D:
			child.freeze = true
