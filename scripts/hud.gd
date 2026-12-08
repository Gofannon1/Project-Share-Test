extends CanvasLayer

@onready var coin_counter: Label = $"Coin Counter"

func _process(_delta: float) -> void:
	coin_counter.text = "Coins: " + str(GameManager.coins)
