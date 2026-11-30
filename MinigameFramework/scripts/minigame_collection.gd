extends Control

## This scene will be used at the background for minigame transitions
@export var transition_background: PackedScene
## Total lives the player has for this group of minigames
@export var total_lives: int = 3
## Number of minigames needed to be played for the difficulty to increase
@export var difficulty_rate: int = 1
## Amount the difficulty increases each time
@export var difficulty_step: float = 0.1
## The difficulty to start at
@export var starting_difficulty: float = 1.0
## How long to stay on the transition screen
@export var transition_time: float = 2.0

var _minigame_scenes: Array[PackedScene]
var _minigame_data: MinigameGroupData

@onready var minigame_list: ItemList = $MinigameList
@onready var menu_button: Button = $MenuButton
@onready var play_all_button: Button = $PlayAllButton

func _ready():
	_minigame_data = MinigameGroupData.new()
	_minigame_data.transition_background = transition_background
	_minigame_data.total_minigames = 0
	_minigame_data.total_lives = total_lives
	_minigame_data.difficulty_rate = difficulty_rate
	_minigame_data.difficulty_step = difficulty_step
	_minigame_data.starting_difficulty = starting_difficulty
	_minigame_data.transition_time = transition_time
	
	minigame_list.item_selected.connect(_on_selection)
	menu_button.pressed.connect(_on_menu_button_pressed)
	play_all_button.pressed.connect(play_all)
	
	for game: MinigameInfo in GameManager.minigame_collection:
		minigame_list.add_item(game.name, _make_disk_icon(game), true)
		_minigame_scenes.append(game.scene)


func _make_disk_icon(game: MinigameInfo) -> Texture2D:
	var disk := Image.create_empty(128, 128, false, Image.FORMAT_RGBA8)
	disk.fill(Color.TRANSPARENT)
	disk.fill_rect(Rect2i(10, 6, 108, 116), Color("#202020"))
	disk.fill_rect(Rect2i(13, 9, 102, 110), Color("#344766"))
	disk.fill_rect(Rect2i(30, 9, 68, 34), Color("#c0c0c0"))
	disk.fill_rect(Rect2i(74, 13, 16, 25), Color("#404040"))
	disk.fill_rect(Rect2i(21, 51, 86, 59), Color("#eeeeee"))
	disk.fill_rect(Rect2i(21, 103, 86, 7), Color("#bbbbbb"))

	if game.icon:
		var image := game.icon.get_image()
		if image and not image.is_empty():
			image.convert(Image.FORMAT_RGBA8)
			var scale_factor := minf(76.0 / image.get_width(), 46.0 / image.get_height())
			var icon_width := maxi(1, roundi(image.get_width() * scale_factor))
			var icon_height := maxi(1, roundi(image.get_height() * scale_factor))
			image.resize(icon_width, icon_height, Image.INTERPOLATE_LANCZOS)
			disk.blend_rect(image, Rect2i(0, 0, icon_width, icon_height),
				Vector2i((128 - icon_width) / 2, 54 + (46 - icon_height) / 2))
		else:
			push_warning("Could not read the icon for minigame '%s'." % game.name)
	else:
		push_warning("Minigame '%s' has no icon." % game.name)

	return ImageTexture.create_from_image(disk)


func _on_menu_button_pressed():
	GameManager.world_manager.load_ui("Menu")
	
func play_all():
	_minigame_data.minigames.clear()
	_minigame_data.minigames = _minigame_scenes.duplicate()
	minigame_list.deselect_all()
	GameManager.switch_to_minigames(_minigame_data, true)

func _on_selection(index: int):
	_minigame_data.minigames.clear()
	_minigame_data.minigames.append(_minigame_scenes[index])
	minigame_list.deselect_all()
	GameManager.switch_to_minigames(_minigame_data, true)
