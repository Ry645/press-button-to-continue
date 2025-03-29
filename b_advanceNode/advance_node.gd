extends Node
class_name AdvanceNode

@export var index:int = 0
@export var minIndex:int = 0
## non-inclusive
@export var maxIndex:int = 10

signal advanced(i:int)

func advance():
	setIndex(index + 1)

func setIndex(i:int):
	if index >= maxIndex - 1 || index <= minIndex:
		return
	
	index = i
	advanced.emit(i)
