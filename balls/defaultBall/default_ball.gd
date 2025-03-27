#TODO add number on ball for dp gained
#TODO statboost only decreases when ball passes

extends Node2D
class_name Ball

## default to right movement
## pixels per second
@export var speed:float = 400.0
@export var ballColor:String = "default"

var velocity:Vector2
var screenBounds:Rect2 = Rect2(0, 0, 1920, 1080)
## determines dec stat boost
## resets to false on bounce
var interactedWith:bool = false

func _physics_process(delta: float) -> void:
	position += velocity * delta
	
	#emergency reflect
	if !screenBounds.encloses(Rect2(position, Vector2.ZERO)):
		print("ball failsafe reached")
		velocity = -velocity
		var margin:Vector2 = Vector2(20.0, 20.0)
		var a = position.clamp(margin, screenBounds.end - margin)
		position = position.clamp(margin, screenBounds.end - margin)


func reflectBall(n:Vector2):
	velocity = velocity.bounce(n)

func _on_bounce_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("wall"):
		reflectBall(Vector2(1, 0))
	else:
		reflectBall(Vector2(0, 1))
	
	SoundFX.playAudioPlayer(7)
	interactedWith = false

func randomizeVelocity():
	var randomUnitVector:Vector2 = Vector2.UP.rotated(randf_range(0, TAU)).normalized()
	velocity = randomUnitVector * speed

# hover, interact, canHover, canInteract
## does nothing since it's all handled by ball ring, no outline
func hover(args:Array = []):
	pass

## has to include ball ring as first arg
func interact(args:Array = []):
	var ballRing:BallRing = args[0]
	
	if $interactableArea.canInteract(args):
		GameGlobal.ballCaught.emit(self)
		ballRing.activateEffect()
		
		interactedWith = true


func _on_interactable_area_area_exited(area: Area2D) -> void:
	if area.get_parent() is BallRing:
		GameGlobal.ballLeftRing.emit(self)
