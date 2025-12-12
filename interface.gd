extends Control
 
# variáveis instanciando os nós para ficar mais fácil o trabalho
@onready var text := $Control/CenterContainer/result
@onready var Game := $".."
@onready var progress_bar = $"Control/ProgressBar"
@onready var timer := $Timer
@onready var Money_txt : Label = $Panel/Money
# Explicação do 'isWorking' na função _on_button_trabalhar_pressed() e _on_timer_timeout()
var isWorking : bool = false

func _ready() -> void:
	progress_bar.max_value = 7.0
	Money_txt.text = "Dinheiro: " + str(Game.money)

# Colocar o pop-up nessa função, por enquanto só há um texto.
func _on_button_pressed() -> void:
	text.text = "Comprado"
	
func _process(delta: float) -> void:
	progress_bar.value = 100
	progress_bar.value -= timer.time_left


func _on_button_trabalhar_pressed() -> void:
	# Ao pressionar o botão de trabalhar, foi colocado uma variável booleana para evitar que o jogador
	# pressione várias vezes o botão enquanto está trabalhando.
	if not isWorking:
		timer.start()
		isWorking = true
		progress_bar.visible = true
	

func _on_timer_timeout() -> void:
	Game.money += 5
	# Retornando isWorking para false após o tempo acabar, indicando que o jogador pode apertar o botão
	# novamente, agora que passou os 7 segundos.
	isWorking = false
	progress_bar.visible = false
	money_text_update()

# Atualizando o dinheiro do jogo em uma function para não precisar atualizar a cada frame (otimização)
# Usar sempre que for atualizar o texto do dinheiro no jogo
func money_text_update() -> void:
	Money_txt.text = "Dinheiro: " + str(Game.money)
