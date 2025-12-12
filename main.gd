extends Node2D

var items = ["lixo", "lixo", "lixo", "lixo", "useable", "useable", "useable", "rare"]
var money : float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_interface__on_button_pressed() -> void:
	#var random =
	var random
	var type = items[randi() % items.size()]
	print(type)
	if type == "lixo":
		random = randi_range(0, 10)
	if type == "useable":
		random = randi_range(10, 70)
	if type == "rare":
		random = randi_range(70, 100)
	
	# Deletar se não achar necessário mais
	$Interface/Control/CenterContainer/result.text = "Type: %s Price: %s" % [type, str(random)]
