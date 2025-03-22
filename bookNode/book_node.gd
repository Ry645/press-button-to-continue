@tool

extends Control
class_name BookNode

signal turnedToPage(pageNum:int)
@onready var pages:Array[Node]
@export var currentPage:int = 0

@export var pageNumberToPrintName:int = 0
@export var printName:bool = false
@export var pageNameToPrintNumber:String = ""
@export var printNumber:bool = false

#func _process(delta: float) -> void:
	#if Input.is_action_just_pressed("space"):
		#nextPage()
	#if Input.is_action_just_pressed("ui_text_backspace"):
		#previousPage()

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		if printName:
			printPageName(pageNumberToPrintName)
			printName = false
		if printNumber:
			printPageNumber(pageNameToPrintNumber)
			printNumber = false

func _ready() -> void:
	pages = get_children()
	var toRemove:Array
	for page in pages:
		if page.is_in_group("bookStatic"):
			toRemove.append(page)
	
	for page in toRemove:
		# gets rid of bookStatic nodes
		pages.erase(page)
		page.visible = true
	
	if pages.size() > currentPage:
		goToPage(currentPage)

##first page starts at zero
func goToPage(pageNum:int):
	for page in pages:
		page.visible = false
	
	pages[pageNum].visible = true
	currentPage = pageNum
	turnedToPage.emit(pageNum)

func nextPage():
	if currentPage < pages.size() - 1:
		goToPage(currentPage + 1)

func previousPage():
	if currentPage > 0:
		goToPage(currentPage - 1)



func printPageNumber(pageName:String):
	for i in range(pages.size()):
		if pages[i].name == pageName:
			print(i)

func printPageName(num:int):
	print(pages[num].name)
