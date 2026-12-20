extends Control

@export var eye_detection:EyeDetection
@export var raw_text_label:Label
@export var type_label:Label
@export var status_code_label:Label
@export var detail_label:Label
@export var extra:Label
@export var is_face_to_detect:Label
@export var resume_button:Button
@export var pause_button:Button
@export var h_box_container: HBoxContainer

func _ready() -> void:
	eye_detection.available_cameras.connect(_available_cameras)
	
	pause_button.visible = false
	resume_button.visible = false
	await eye_detection.camera_opened
	pause_button.visible = true
	





func _on_eye_detection_telemetry_received(RawText: String, Type: String, Code: String, Detail: String, Extra: String) -> void:
	raw_text_label.text = "Raw Text: %s"%RawText
	type_label.text = "Type: %s"%Type
	status_code_label.text = "Status Code: %s"%Code
	detail_label.text = "Details: %s"%Detail
	extra.text = "Extra: %s"%Extra




func _on_eye_detection_face_detectable_state(State: bool) -> void:
	is_face_to_detect.text = "Is Face Detectable: %s"%str(State)


func _on_pressed() -> void:
	if eye_detection.paused:
		eye_detection.resume_process()
		resume_button.visible = false
		pause_button.visible = true
	else:
		eye_detection.pause_process()
		resume_button.visible = true
		pause_button.visible = false
		
		
func _available_cameras(cameras):
	for i in cameras:
		var button = Button.new()
		h_box_container.add_child(button)
		button.text = "Change_camera: " + str(i)
		button.pressed.connect(_camera_index_changed_pressed.bind(i))
		
func _camera_index_changed_pressed(index):
	eye_detection.change_camera(int(index))
	
	
	
