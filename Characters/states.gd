class_name State
extends Node

var character: CharacterBody2D

signal finished(next_state: String, data: Dictionary)

func enter_state(_last_state: String, data: Dictionary) -> void:
	pass

func exit_state() -> void:
	pass

func process_update(_delta: float) -> void:
	pass

func physics_update(_delta: float) -> void:
	pass

func handle_input(_event: InputEvent):
	pass
