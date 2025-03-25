extends Node2D
class_name Ball

## default to right movement
## pixels per second
@export var velocity:Vector2 = Vector2(400, 0)

var screenBounds:Rect2 = Rect2(0, 0, 1920, 1080)

func _physics_process(delta: float) -> void:
	position += velocity * delta
	
	#emergency reflect
	if !screenBounds.encloses(Rect2(position, Vector2.ZERO)):
		assert(false, "reached failsafe, reflect didn't call")
		velocity = -velocity


func reflectBall(n:Vector2):
	velocity = velocity.bounce(n)


func _on_bounce_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("wall"):
		reflectBall(Vector2(1, 0))
	else:
		reflectBall(Vector2(0, 1))
