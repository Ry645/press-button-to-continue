#TODO reset shop should make a sound and cost money and later increase in cost

extends Node2D
class_name Ball

## default to right movement
## pixels per second
@export var speed:float = 400.0
@export var ballColor:String = "default"
## only affects collision layer on ready
@export var friendly:bool = true

var velocity:Vector2
var screenBounds:Rect2 = Rect2(0, 0, 1920, 1080)
## determines dec stat boost
## resets to false on bounce
var interactedWith:bool = false

func _ready() -> void:
	if !friendly:
		$interactableArea.collision_layer = 0b1000
		$interactableArea.collision_mask = 0b1000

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
	setInteractedWith(false)

func randomizeVelocity():
	var randomUnitVector:Vector2 = Vector2.UP.rotated(randf_range(0, TAU)).normalized()
	velocity = randomUnitVector * speed

func activateX():
	$animatedSprite2d/xMark.visible = true

func xIsActive():
	return $animatedSprite2d/xMark.visible

static func startBallToCenterPoint(ball:Ball, centerPoint:Vector2):
	var directionToPoint:Vector2 = (centerPoint - ball.global_position).normalized()
	ball.velocity = directionToPoint * ball.speed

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
		
		setInteractedWith(true)

func canHover(args:Array = []) -> bool:
	return !interactedWith

func setInteractedWith(yes:bool):
	interactedWith = yes
	
	if yes:
		modulate.a = 0.35
	else:
		modulate.a = 1.0

func _on_interactable_area_area_exited(area: Area2D) -> void:
	if area.get_parent() is BallRing:
		GameGlobal.ballLeftRing.emit(self)
	if area.get_parent() is ButtonShield:
		if is_queued_for_deletion():
			return
		
		GameGlobal.alterPatience.emit(5.0)
		SoundFX.playAudioPlayer(6)
		queue_free()
