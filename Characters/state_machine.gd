class_name StateMachine
extends Node

@export var init_state: State = null

@onready var state: State = (func () -> State: return init_state if init_state != null else get_child(0)).call()

func _ready() -> void:
	for state_node: State in find_children("*","State"):
		state_node.finished.connect(_transition_state)
		state_node.character = owner
	await owner.ready

func _transition_state(target: String, data: Dictionary) -> void:
	if not has_node(target): 
		printerr(target + " does not exist - " + owner.name)
		return
	var prev_state: String = state.name
	state.exit_state()
	state = get_node(target)
	state.enter_state(prev_state,data)
	$"../AnimatedSprite2D".play(target.to_lower())
 
func _process(_delta: float) -> void:
	state.process_update(_delta)

func _physics_process(_delta: float) -> void:
	state.physics_update(_delta)

func _unhandled_input(_event: InputEvent) -> void:
	state.handle_input(_event)
