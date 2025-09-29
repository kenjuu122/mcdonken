extends Sprite2D

@onready var ani:AnimationPlayer=$AnimationPlayer
@onready var time:Timer=$Timer
signal dice_has_rolled(roll)
func _ready() -> void:
	randomize()
func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Ui_click"):
		ani.play("roll")
		time.start()
		
func _on_timer_timeout() -> void:
	var dice_roll: int=randi_range(1,6)
	ani.play(str(dice_roll))
	emit_signal("dice_has_rolled",dice_roll)
		
