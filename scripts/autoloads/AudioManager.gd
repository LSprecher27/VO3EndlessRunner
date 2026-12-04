
extends Node

var music_player: AudioStreamPlayer
var sfx_players: Array[AudioStreamPlayer] = []
const MAX_SFX_CHANNELS := 8

func _ready() -> void:

	process_mode = Node.PROCESS_MODE_ALWAYS
	
	# Create dedicated background music player
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	

	for i in range(MAX_SFX_CHANNELS):
		var player := AudioStreamPlayer.new()
		add_child(player)
		sfx_players.append(player)


func play_sfx(stream: AudioStream, volume_db: float = 0.0) -> void:
	if stream == null:
		return
	for player in sfx_players:
		if not player.playing:
			player.stream = stream
			player.volume_db = volume_db
			player.play()
			return


func play_music(stream: AudioStream, volume_db: float = -4.0) -> void:
	if stream == null or music_player.stream == stream:
		return
	music_player.stream = stream
	music_player.volume_db = volume_db
	music_player.play()
