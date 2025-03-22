extends Node2D

@export var bookNode:BookNode

func _ready() -> void:
	if !bookNode:
		bookNode = get_tree().get_nodes_in_group("bookNode")[0]

func advance():
	if $bookNodePageDelay.is_stopped():
		$bookNodePageDelay.start()
		bookNode.nextPage()
