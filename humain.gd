extends RigidBody3D

var vitesse: float = 15  # vitesse normale
var vitesse_reduite: float = 5  # vitesse lorsqu'il est touché
var sx: int = 50
var sz: int = 50
var _mesh: MeshInstance3D = null
var infecte: bool = false  # false = vert, true = jaune

var ralentissement_timer: float = 0  # temps restant de ralentissement

func _ready() -> void:
	_mesh = get_node("MeshInstance3D")
	if _mesh.material_override == null:
		_mesh.material_override = StandardMaterial3D.new()
	_mesh.material_override.albedo_color = Color.GREEN
	add_to_group("Humain")

func _process(delta: float) -> void:
	var fz = 5 * (randf() - 0.5)

	# Appliquer vitesse normale ou réduite si ralentissement actif
	var vitesse_actuelle = vitesse
	if ralentissement_timer > 0:
		vitesse_actuelle = vitesse_reduite
		ralentissement_timer -= delta  # réduire le timer chaque frame

	apply_central_force(Vector3(vitesse_actuelle, 0, fz))

	# Rebouclage X/Z
	if position.x > sx/2: position.x = -sx/2
	if position.x < -sx/2: position.x = sx/2
	if position.z > sz/2: position.z = -sz/2
	if position.z < -sz/2: position.z = sz/2

func _on_body_entered(body: Node) -> void:
	# Humain normal + Zombie → infection et ralentissement
	if not infecte and body.is_in_group("Zombie"):
		infecte = true
		_mesh.material_override.albedo_color = Color.YELLOW
		ralentissement_timer = 0.5  # humain ralenti pendant 2 secondes

	# Humain infecté + Humain normal → sauvetage
	elif infecte and body.is_in_group("Humain") and not body.infecte:
		infecte = false
		_mesh.material_override.albedo_color = Color.GREEN

	# Humain infecté + Zombie → suppression
	elif infecte and body.is_in_group("Zombie"):
		queue_free()
