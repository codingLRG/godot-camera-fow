extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var idling: bool = false
var facing_left: bool = false

func _physics_process(delta: float) -> void:
	if velocity.x < 0 and not facing_left:
		facing_left = true
		$AnimatedSprite2D.flip_h = facing_left
	if velocity.x > 0 and facing_left:
		facing_left = false
		$AnimatedSprite2D.flip_h = facing_left
		
	if velocity.length() < 50:
		if not idling:
			$AnimatedSprite2D.play("idle")
			idling = true
	else:
		if idling:
			$AnimatedSprite2D.play("walk")
			idling = false
