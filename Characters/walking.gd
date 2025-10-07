extends State

const WALKING: float = 300
const ACCEL: float = 10

var _input_vector: Vector2 = Vector2.ZERO

func enter_state(_last_state: String, data: Dictionary) -> void:
	pass

func exit_state() -> void:
	_input_vector = Vector2.ZERO

func process_update(_delta: float) -> void:
	pass

func physics_update(_delta: float) -> void:
	_input_vector.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	_input_vector.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	character.velocity = lerp(character.velocity, _input_vector * WALKING, _delta * ACCEL)
	if character.velocity.abs().floor().is_zero_approx():
		character.velocity = Vector2.ZERO
	character.move_and_slide()

func handle_input(_event: InputEvent):
	pass
