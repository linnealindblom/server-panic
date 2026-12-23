extends Node

const REPAIR = preload("res://assets/sound/400SoundsPack/UI/sci_fi_confirm.wav")
const PURCHASE = preload("res://assets/sound/400SoundsPack/MusicalEffects/8_bit_chime_quick.wav")
const FAILURE = preload("res://assets/sound/400SoundsPack/UI/sci_fi_error.wav")
const INCIDENT = preload("res://assets/sound/400SoundsPack/UI/sci_fi_disallow.wav")
const DENIED = preload("res://assets/sound/400SoundsPack/UI/toggle_off.wav")
const VICTORY = preload("res://assets/sound/400SoundsPack/UI/sci_fi_select.wav")
const GAME_OVER = preload("res://assets/sound/400SoundsPack/Retro/lose.wav")


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func play_sound(sound: AudioStream, volume: float = -10.0) -> void:
	var player = AudioStreamPlayer.new()

	player.stream = sound
	player.volume_db = volume

	add_child(player)

	player.finished.connect(player.queue_free)
	player.play()
