class_name BossData

static var bossToBallVolleyPath:Dictionary[StringName, StringName] = {
	"orangeGirl" : "res://bosses/1_ballVollies/orange_ball_volley.tscn",
	"greenGuy" : "res://bosses/1_ballVollies/orange_ball_volley.tscn",
	"redGuy" : "res://bosses/1_ballVollies/orange_ball_volley.tscn",
	"blueMom" : "res://bosses/1_ballVollies/orange_ball_volley.tscn",
	"grayGrandma" : "res://bosses/1_ballVollies/orange_ball_volley.tscn"
}

static func bossToBallVolleyPathGet(key:StringName):
	return bossToBallVolleyPath.get(key)
