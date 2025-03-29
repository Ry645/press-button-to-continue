extends Node2D
class_name BallVolley

var balls:Array[Ball]
var ballSetSpeeds = 1600.0

func _ready() -> void:
	GameGlobal.setCombatEnabled.connect(Callable(self, "onSetCombatEnabled"))
	
	for child in get_children():
		if child is Ball:
			balls.append(child)
			child.speed = 0.0
			child.velocity = Vector2.ZERO
			child.friendly = false

func launchBall():
	if balls.size() == 0:
		if noBallsQuestionMark():
			queue_free()
		return
	
	var ball = balls[0]
	var newBall = ball.duplicate()
	balls.append(newBall)
	add_child(newBall)
	# FIXED bug where freed ball
	if ball == null:
		return
	ball.speed = ballSetSpeeds
	if ball.centerPoint:
		Ball.startBallToCenterPoint(ball, GameGlobal.buttonRef.get_node("buttonShield").global_position);
	
	balls.erase(ball)

func noBallsQuestionMark():
	for child in get_children():
		if child is Ball:
			return false
	return true

func _on_start_timer_timeout() -> void:
	$launchTimer.start()


func _on_launch_timer_timeout() -> void:
	launchBall()

func onSetCombatEnabled(enabled:bool):
	if !enabled:
		queue_free()
