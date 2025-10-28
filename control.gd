extends Control

@onready var display = $Display
@onready var buttons = $Buttons

var current_input := ""

func _ready():
	for button in buttons.get_children():
		button.pressed.connect(_on_button_pressed.bind(button.text))

func _on_button_pressed(text: String):
	match text:
		"C":
			current_input = ""
			display.text = ""
		"=":
			_calculate_result()
		_:
			current_input += text
			display.text = current_input

func _calculate_result():
	if current_input == "":
		return
	# 간단한 수식 계산 (안전하게 처리)
	var expression := Expression.new()
	var err := expression.parse(current_input)
	if err == OK:
		var result = expression.execute()
		display.text = str(result)
		current_input = str(result)
	else:
		display.text = "Error"
		current_input = ""
