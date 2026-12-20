extends Node2D

@export_category("Eye_Detection_Node_Refrence")
@export var eye_detection: EyeDetection
@export_category("Visulization_options")
@export_enum("Lined_eyes", "Dotted_eyes", "Round_eyes") var type_of_steam:int
@export var Right_eye_color_1:Color = Color.RED
@export var Right_eye_color_2:Color = Color.BLUE
@export var Left_eye_color_1:Color = Color.GREEN
@export var Left_eye_color_2:Color = Color.YELLOW
@export var Left_Length_1 = 2.0
@export var Left_Length_2 = 1.5
@export var Right_Length_1 = 2.0
@export var Right_Length_2 = 1.5
@export_range(-1280, 1280) var Horizintal_offset = 0.0
@export_range(-720, 720) var Verticle_offset:float = 0.0


const CAMERA_VIEWPORT:Vector2 = Vector2(1280,720)

var is_detecting_eyes:bool = false

func _ready() -> void:
	if eye_detection:
		eye_detection.camera_opened.connect(_camera_opened)
		eye_detection.detection_closed.connect(_detection_closed)
	else:
		push_error("EyeVisulizationService: Eye Detection Node not Assigned")
		return
	
	
func _draw() -> void:
	if not is_detecting_eyes:
		return
		
		
	if type_of_steam == 0:
		draw_lined_eyes()
	if type_of_steam == 1:
		draw_dotted_eyes()
	if type_of_steam == 2:
		draw_round_eyes()
	
	
func _process(_delta: float) -> void:
	if not is_detecting_eyes:
		return
		
	var viewport_size = get_viewport_rect().size
	var hor_margin = Horizintal_offset
	var ver_margin = Verticle_offset
	position = (viewport_size/2) + Vector2(hor_margin, ver_margin)
	queue_redraw()


func _camera_opened():
	is_detecting_eyes = true
	
func _detection_closed():
	is_detecting_eyes = false


func draw_lined_eyes():
	var left_eye_cords = eye_detection.left_eye_coords.values()
	for eye_cords1 in left_eye_cords:
		for eye_cords2 in left_eye_cords:
			var pos = get_pos_from_cords(eye_cords1)
			var pos2 = get_pos_from_cords(eye_cords2)
			draw_line(pos, pos2, Left_eye_color_1, Left_Length_1)
			
			draw_circle(pos2, 1, Left_eye_color_2, false, Left_Length_2)
	
	var right_eye_cords = eye_detection.right_eye_coords.values()
	
	for eye_cords1 in right_eye_cords:
		for eye_cords2 in right_eye_cords:
			var pos = get_pos_from_cords(eye_cords1)
			var pos2 = get_pos_from_cords(eye_cords2)
			draw_line(pos, pos2, Right_eye_color_1, Right_Length_1)
			
			draw_circle(pos2, 1, Right_eye_color_2, false, Right_Length_2)



func draw_dotted_eyes():
	var left_eye_cords = eye_detection.left_eye_coords.values()
	for eye_cords in left_eye_cords:
		var pos = get_pos_from_cords(eye_cords)
		draw_circle(pos, Left_Length_1, Left_eye_color_1, false, Left_Length_2)

	var right_eye_cords = eye_detection.right_eye_coords.values()
	for eye_cords in right_eye_cords:
		var pos = get_pos_from_cords(eye_cords)
		draw_circle(pos, Right_Length_1, Right_eye_color_1, false, Right_Length_2)
		
		
		
func draw_round_eyes():
	if eye_detection.left_eye_coords.size():
		var left_eye_center = eye_detection.left_eye_coords["Center"]
		var left_eye_center_pos = get_pos_from_cords(left_eye_center)
		draw_circle(left_eye_center_pos, 10, Left_eye_color_1)
		draw_circle(left_eye_center_pos, 5, Left_eye_color_2)

	if eye_detection.right_eye_coords.size():
		var right_eye_center = eye_detection.right_eye_coords["Center"]
		var right_eye_center_pos = get_pos_from_cords(right_eye_center)
		draw_circle(right_eye_center_pos, 10, Right_eye_color_1)
		draw_circle(right_eye_center_pos, 5, Right_eye_color_2)


func get_pos_from_cords(cords:Array):
	var x = cords[0]
	var y = cords[1] 
	var pos = Vector2(x, y) - CAMERA_VIEWPORT / 2.0
	return pos
