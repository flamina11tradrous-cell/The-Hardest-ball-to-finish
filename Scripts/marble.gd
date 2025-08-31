extends RigidBody2D
var bounce_factor = 0.4
var rolling_friction = 0.985
var marble_radius = 16.0 
func _ready():
	gravity_scale = 0 
	linear_damp = 0.5 
	angular_damp = 0.05  
	var physics_material = PhysicsMaterial.new()
	physics_material.bounce = bounce_factor
	physics_material.friction = 1.2  
	set_physics_material_override(physics_material)
func _integrate_forces(state):
	if state.linear_velocity.length() > 10.0: 
		state.linear_velocity *= rolling_friction
	else:
		state.linear_velocity *= 0.95
	var max_speed = 400.0
	if state.linear_velocity.length() > max_speed:
		state.linear_velocity = state.linear_velocity.normalized() * max_speed
	if state.linear_velocity.length() > 5.0:
		var rolling_speed = state.linear_velocity.length() / marble_radius
		state.angular_velocity = rolling_speed * sign(state.linear_velocity.x)
