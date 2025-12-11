extends TextureButton

class_name MemoryTile

@onready var frame_image: TextureRect = $FrameImage
@onready var item_image: TextureRect = $ItemImage

const SCALE_BIG: Vector2 = Vector2(1.5, 1.5)
const SCALE_ZERO: Vector2 = Vector2(0, 0)
const SCALE_TIME: float = 0.5
const TIME_ZERO: float = 0
const ROTATION: int = 360

func _ready() -> void:
	reveal(false)

func reveal(r: bool) -> void:
	frame_image.visible = r
	item_image.visible = r

func setup(image: Texture2D, frame: Texture2D) -> void:
	frame_image.texture = frame
	item_image.texture = image

func matches_other_tile(other: MemoryTile) -> bool:
	return other != self and other.item_image.texture == item_image.texture

func kill_on_success() -> void:
	z_index = 1
	var tween: Tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "disabled", true, TIME_ZERO)
	tween.tween_property(self, "rotation", ROTATION, SCALE_TIME)
	tween.tween_property(self, "scale", SCALE_BIG, SCALE_TIME)
	tween.set_parallel(false)
	tween.tween_interval(0.6)
	tween.tween_property(self, "scale", SCALE_ZERO, TIME_ZERO)
	

func _on_pressed() -> void:
	if Scorer.SelectionEnabled:
		reveal(true)
		SignalHub.emit_on_tile_selected(self)
