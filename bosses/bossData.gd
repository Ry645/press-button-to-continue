class_name BossData

static var bossToBallVolleyPath:Dictionary[StringName, StringName] = {
	"orangeGirl" : "res://bosses/1_ballVollies/yeahThatllDo.tscn", # TODO HACK WARNING REPLACE AS SOON AS POSSIBLE
	"greenGuy" : "res://bosses/1_ballVollies/yeahThatllDo.tscn",
	"redGuy" : "res://bosses/1_ballVollies/yeahThatllDo.tscn",
	"blueMom" : "res://bosses/1_ballVollies/yeahThatllDo.tscn",
	"grayGrandma" : "res://bosses/1_ballVollies/yeahThatllDo.tscn"
}

static func bossToBallVolleyPathGet(key:StringName):
	return bossToBallVolleyPath.get(key)
