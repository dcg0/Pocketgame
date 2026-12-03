extends AudioStreamPlayer


## An autoload with functions used to play/change the bgm.

const TITLE_THEME := "res://assets/audio/bgm/title_theme.wav"
const WORLD_THEME := "res://assets/audio/bgm/world_theme.wav"
const BATTLE_THEME := "res://assets/audio/bgm/battle_theme.wav"


## The index of the bus used to handle music[br]
## (The "Audio" tab at the bottom of the window).
const MUSIC_BUS_INDEX : int = 1


## Used in the maps script to handle transition to the bgm associated with said map.
func play_area_music(area : Area2D, transition_duration : float = 0.5) -> void:
	if not area.is_in_group("MapArea"):
		return
	
	_change_bgm(area.bgm, transition_duration)


## Plays music using their path in the file explorer as an argument.
func play_music_from_path(bgm_path : String, transition_duration : float = 0.5) -> void:
	var new_bgm : AudioStream = load(bgm_path)
	_change_bgm(new_bgm, transition_duration)

func play_title_music(transition_duration: float = 0.35) -> void:
	play_music_from_path(TITLE_THEME, transition_duration)

func play_world_music(transition_duration: float = 0.55) -> void:
	play_music_from_path(WORLD_THEME, transition_duration)

func play_battle_music(transition_duration: float = 0.25) -> void:
	play_music_from_path(BATTLE_THEME, transition_duration)


## Plays music using an audio stream as an argument.
func play_music_from_audio_stream(bgm : AudioStream, transition_duration : float = 0.5) -> void:
	_change_bgm(bgm, transition_duration)


# Handles the logic behind the transition between two musics.
func _change_bgm(new_bgm : AudioStream, transition_duration : float) -> void:
	if new_bgm == null:
		return
	if stream == new_bgm and playing:
		return
	var initial_volume : float = AudioServer.get_bus_volume_db(MUSIC_BUS_INDEX)
	
	if stream != null:
		var tween_fade_out : Tween = create_tween()
		tween_fade_out.tween_property(self, "volume_db", -80.0, transition_duration)
		await tween_fade_out.finished
		
	stream = new_bgm
	if stream is AudioStreamWAV:
		stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	volume_db = initial_volume
	play()
