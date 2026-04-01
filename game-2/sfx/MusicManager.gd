extends Node

var player: AudioStreamPlayer
var tween: Tween

func _ready():
	player = AudioStreamPlayer.new()
	add_child(player)
	player.bus = "Master"
	
	# Замени путь на свой файл
	var track = load("res://sfx/fidelfortune-cyberpunk-inspirational-futuristic-music-272636.mp3")
	play(track)

func play(stream: AudioStream, fade_duration: float = 1.5):
	if tween:
		tween.kill()
	
	player.stream = stream
	player.volume_db = -80.0
	player.play()
	
	tween = create_tween()
	tween.tween_property(player, "volume_db", -5.0, fade_duration)

func stop(fade_duration: float = 1.5):
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(player, "volume_db", -80.0, fade_duration)
	await tween.finished
