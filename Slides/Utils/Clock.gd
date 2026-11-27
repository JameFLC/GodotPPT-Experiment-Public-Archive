extends Label

var time_start = 0
var time_now = 0

func _ready():
	time_start = Time.get_unix_time_from_system()


func _process(delta):

	time_now = Time.get_unix_time_from_system()

	if Input.is_action_pressed("ResetClock"):
		time_start = time_now

	var time_elapsed = time_now - time_start
	text = _format_seconds(time_elapsed)


func _format_seconds(time : float) -> String:
	var minutes := time / 60
	var seconds := fmod(time, 60)

	return "%02d:%02d" % [minutes, seconds]

