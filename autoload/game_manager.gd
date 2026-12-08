extends Node

enum GameState {
	BOOT,
	MENU,
	PLAY,
	UPGRADE,
	LOSE,
	WIN
}

var state: GameState

func _ready() -> void:
	state = GameState.MENU
