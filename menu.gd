extends Control

# === RÉFÉRENCES AUX NOEUDS ===
@onready var humain_spin: SpinBox = $CenterContainer/Panel/Form/RowHumain/HumainSpin
@onready var zombie_spin: SpinBox = $CenterContainer/Panel/Form/RowZombie/ZombieSpin
@onready var play_button: Button = $CenterContainer/Panel/Form/PlayButton


# === INITIALISATION ===
func _ready() -> void:
	# Si tu as connecté "pressed()" depuis le panneau Nœud, cette ligne n'est pas nécessaire
	# Mais tu peux la garder sans problème :
	play_button.pressed.connect(_on_play_pressed)


# === QUAND ON APPUIE SUR "JOUER" ===
func _on_play_pressed() -> void:
	# Vérifie que les SpinBox existent bien
	assert(humain_spin != null, "❌ HumainSpin introuvable !")
	assert(zombie_spin != null, "❌ ZombieSpin introuvable !")

	# Récupère les valeurs choisies
	var nb_h = int(humain_spin.value)
	var nb_z = int(zombie_spin.value)

	# Charge la scène principale (ville)
	var ville_packed: PackedScene = load("res://ville.tscn")
	var ville = ville_packed.instantiate()

	# Transmet les valeurs au script ville.gd
	ville.nb_humains = nb_h
	ville.nb_zombies = nb_z

	# Affiche la scène du jeu et ferme le menu
	get_tree().root.add_child(ville)
	queue_free()  # Supprime le menu une fois la ville lancée
