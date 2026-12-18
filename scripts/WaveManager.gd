extends Node

signal wave_changed(new_score: int)

var wave: int = 0

func increase_difficuly(wave: int) -> void:
	wave += 1
	wave_changed.emit(wave)

	
func reset_waves() -> void:
	wave = 0
	wave_changed.emit(wave)
