extends Node2D

@onready var Player:Sprite2D=$Player
@export var movement:Array[Node ]
@onready var dice:=$Dice
@onready var done1:Panel=$CanvasLayer/Panel
@onready var done2:Label=$CanvasLayer/Panel/Label
var place:int=1
var space:int  
var game_finished=false

func _ready() -> void:
	space=movement.size()
	print(space)
	

func _on_dice_dice_has_rolled(roll: Variant) -> void:
	print(roll)
	while roll!=0:
		var tween=create_tween()
		tween.tween_property(Player,"position",movement[place].position,1)
		place+=1
		roll-=1
	if game_finished:
		return
	if movement>[51]:
		end_game()
		
func end_game():
	game_finished=true
	done1.show
		
