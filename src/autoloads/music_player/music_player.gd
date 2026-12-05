extends AudioStreamPlayer


## An autoload with functions used to play/change the bgm.


## The index of the bus used to handle music[br]
## (The "Audio" tab at the bottom of the window).
const MUSIC_BUS_INDEX : int = 1
const MUSIC_TARGET_VOLUME_DB := -9.0
const TITLE_MUSIC_PATH := "res://assets/audio/music/aventura_mundos.mp3"
const WORLD_MUSIC_PATH := "res://assets/audio/music/aventura_mundos.mp3"
const BATTLE_MUSIC_PATH := "res://assets/audio/music/arena_combate.mp3"

var current_music_path := ""


## Used in the maps script to handle transition to the bgm associated with said map.
func play_area_music(area : Area2D, transition_duration : float = 0.5) -> void:
	if not area.is_in_group("MapArea"):
		return

	_change_bgm(area.bgm, transition_duration)


## Plays music using their path in the file explorer as an argument.
func play_music_from_path(bgm_path : String, transition_duration : float = 0.5) -> void:
	if not ResourceLoader.exists(bgm_path):
		return
	if current_music_path == bgm_path and playing:
		return
	var new_bgm : AudioStream = load(bgm_path)
	if new_bgm is AudioStreamMP3:
		new_bgm.loop = true
	current_music_path = bgm_path
	_change_bgm(new_bgm, transition_duration)


## Plays music using an audio stream as an argument.
func play_music_from_audio_stream(bgm : AudioStream, transition_duration : float = 0.5) -> void:
	if bgm is AudioStreamMP3:
		bgm.loop = true
	_change_bgm(bgm, transition_duration)


func play_title_music() -> void:
	play_music_from_path(TITLE_MUSIC_PATH, 0.45)


func play_world_music() -> void:
	play_music_from_path(WORLD_MUSIC_PATH, 0.45)


func play_battle_music() -> void:
	play_music_from_path(BATTLE_MUSIC_PATH, 0.35)


func play_sfx_from_path(sfx_path: String, volume_db: float = -7.0) -> void:
	if not ResourceLoader.exists(sfx_path):
		return
	var sfx_player := AudioStreamPlayer.new()
	sfx_player.name = "SFXVoice"
	sfx_player.stream = load(sfx_path) as AudioStream
	sfx_player.bus = "Sounds"
	sfx_player.volume_db = volume_db
	add_child(sfx_player)
	sfx_player.finished.connect(func(): sfx_player.queue_free())
	sfx_player.play()


# Handles the logic behind the transition between two musics.
func _change_bgm(new_bgm : AudioStream, transition_duration : float) -> void:
	if new_bgm == null:
		return

	if stream != null:
		var tween_fade_out : Tween = create_tween()
		tween_fade_out.tween_property(self, "volume_db", -80.0, transition_duration)
		await tween_fade_out.finished

	stream = new_bgm
	volume_db = MUSIC_TARGET_VOLUME_DB
	play()
