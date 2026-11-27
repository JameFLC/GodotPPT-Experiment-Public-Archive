extends Node

signal frame_changed(new_frame: int, frame_count: int)

var _frames: Array[KeyframeCollection]
var _current_frame: int = 0
var _is_first_game_frame: bool = true

func _ready() -> void:
	_frames = get_all_keyframes(self)

func _process(_delta: float) -> void:
	# Delay the setup to the first frame to avoid script execution order collision
	if _is_first_game_frame:
		_is_first_game_frame = false
		setup_property_keyframes()
		return

	# Disable interaction if no frames exist
	if _frames.size() == 0:
		return

	handle_input()

	if Input.is_action_just_pressed("Next") or Input.is_action_just_pressed("Previous"):
		print("Current frame is now " + str(_current_frame))

func get_all_keyframes(node) -> Array[KeyframeCollection]:
	var keyframes : Array[KeyframeCollection] = []

	for N in node.get_children().filter(func(N): return N is Keyframe):
		var keyframe = KeyframeCollection.new()
		keyframe.keyframes.append(N)
		if N.get_child_count() > 0:
			var baba = get_all_subkeyframes(N)
			keyframe.keyframes.append_array(baba)
		keyframes.append(keyframe)
	return keyframes
# Get all sub frames for each keyframe
func get_all_subkeyframes(node) -> Array[Keyframe]:
	var keyframes : Array[Keyframe] = []
	for N in node.get_children().filter(func(N): return N is Keyframe):
		if N.get_child_count() > 0:
			keyframes.append(N)
			keyframes.append_array(get_all_subkeyframes(N))
		else:
			keyframes.append(N)
	return keyframes

func setup_property_keyframes() -> void:
	# A dictionary containing a unique identifier of the property as key and a tuple of frame_index and propertyKeyframe as value
	var existing_properties : Dictionary = {}
	# Used to check if the previous equivalent keyframe is adjacent
	var frame_index: int = 0
	for frame_collection in _frames:
		frame_index += 1
		for frame in frame_collection.keyframes.filter(func(f): return f is PropertyKeyframe):
			var property_frame = frame as PropertyKeyframe
			var node_path = property_frame.get_node_path()

			# Check if an previous equivalent property keyframe exist
			if existing_properties.has(node_path):

				# Setup the default
				property_frame.override_default_value(existing_properties[node_path].property_keyframe.get_end_value())

				# Setup reference between adjacent keyframes
				existing_properties[node_path].property_keyframe.set_next_keyframe_ref(property_frame)
				property_frame.set_next_keyframe_ref(existing_properties[node_path].property_keyframe)

				# Check the previous equivalent keyframe is adjacent in the timeline
				if existing_properties[node_path].index == frame_index - 1:
					# The on_previous function will be handled by the on_active of the previous as it is
					property_frame.disable_on_previous()

			existing_properties[node_path] = Tuple.new(frame_index, property_frame)

	frame_changed.emit(0,_frames.size())

func handle_input() -> void:
	# Handle go to next keyframe behaviours
	if Input.is_action_just_pressed("Next"):
		go_to_next_frame()
		return

	# Handle go to previous keyframe behaviours
	if Input.is_action_just_pressed("Previous"):
		go_to_previous_frame()
		return

func go_to_next_frame() -> void:
	# Apply new desired current frame before activating behaviours
		var new_frame = min(_current_frame + 1, _frames.size())

		if new_frame == _current_frame:
			return
		_current_frame = new_frame
		# Handle new ative keyframes
		var i: int = max(0, _current_frame -1)
		for frame in _frames[i].keyframes:
			frame.on_is_active()

		# Handle previously active keyframes that have special behaviours
		if i >= 1:
			for frame in _frames[i - 1].keyframes:
				frame.on_next_is_active()

		frame_changed.emit(_current_frame,_frames.size())

func go_to_previous_frame() -> void:
	# Handle previously active keyframes
		var i: int = min(_current_frame - 1, _frames.size())
		if i >= 0:
			for frame in _frames[i].keyframes:
				frame.on_previous_is_active()

		# Apply new desired current frame before activating behaviours
		var new_frame = max(0, _current_frame - 1)

		if new_frame == _current_frame:
			return
		_current_frame = new_frame

		i = min(_current_frame - 1, _frames.size())
		if i >= 0:
			for frame in _frames[i].keyframes:
				frame.on_is_active()

		frame_changed.emit(_current_frame,_frames.size())

func go_to_frame(new_frame: int) -> void:
	new_frame = clamp(new_frame, 0, _frames.size())
	print("goto " + str(new_frame) + " out of " + str(_current_frame))
	if new_frame < _current_frame:
		while new_frame < _current_frame:
			go_to_previous_frame()
	else:
		while new_frame > _current_frame:
			go_to_next_frame()
