extends Node2D

@export var Enemies : Array[PackedScene]


func spawn():
	var enemy
	enemy = Enemies.pick_random()
	var child
	child = enemy.instantiate()
	add_child(child)
	
