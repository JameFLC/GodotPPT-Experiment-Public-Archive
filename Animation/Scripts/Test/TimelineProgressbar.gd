extends ProgressBar

@export var duration: float = .25
@export var transition = Tween.TRANS_EXPO
@export var ease = Tween.EASE_OUT

var _tween: Tween

func update_progress_bar(new_value: int, total: int):
	max_value = total

	if _tween:
		_tween.kill()

	_tween = create_tween()
	_tween.set_trans(transition).set_ease(ease).tween_property(self, "value", new_value, duration)
