extends RigidBody3D

var vitesse = 13
var sx: int = 50
var sz: int = 50
var _mesh: MeshInstance3D = null

func _ready() -> void:
	_mesh = get_node("MeshInstance3D")
	if _mesh.material_override == null:
		_mesh.material_override = StandardMaterial3D.new()
	_mesh.material_override.albedo_color = Color.RED
	add_to_group("Zombie")

func _process(delta: float) -> void:
	var fz = 5 * (randf() - 0.5)
	apply_central_force(Vector3(-vitesse, 0, fz))  

	# Rebouclage sur X/Z
	if position.x > sx/2: position.x = -sx/2
	if position.x < -sx/2: position.x = sx/2
	if position.z > sz/2: position.z = -sz/2
	if position.z < -sz/2: position.z = sz/2

func _on_body_entered(body: Node) -> void:
	pass  # L’infection est gérée par le script Humain
