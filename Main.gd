extends Control
## Main.gd — the lesson browser.
##
## This is the entry point of the whole project (see project.godot ->
## run/main_scene). Its only job is to show a menu of lessons and, when you
## click one, load that lesson's scene into the screen with a "Back" button.
##
## You normally won't edit this file while learning — each *lesson* lives in its
## own folder under res://lessons/. To add a lesson, drop its scene path into
## the LESSONS array below.

# ---------------------------------------------------------------------------
# The lesson registry.
# Each entry is a Dictionary describing one lesson. Order here = order on screen.
# ---------------------------------------------------------------------------
const LESSONS: Array[Dictionary] = [
	{
		"title": "01 · Hello, GDScript",
		"desc": "Variables, print(), and _ready(). The absolute basics.",
		"scene": "res://lessons/01_hello/lesson_01.tscn",
	},
]

# Container that holds whichever lesson is currently open.
var _lesson_host: Control
# The menu itself, so we can hide/show it.
var _menu: Control


func _ready() -> void:
	# Give the whole app a dark background so text is readable.
	var bg := ColorRect.new()
	bg.color = Color("1d2027")
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	_build_menu()
	_lesson_host = _make_full_rect(Control.new())
	add_child(_lesson_host)
	_lesson_host.hide()


## Builds the scrollable list of lesson buttons.
func _build_menu() -> void:
	_menu = _make_full_rect(Control.new())
	add_child(_menu)

	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 32)
	_menu.add_child(margin)

	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 12)
	margin.add_child(col)

	var title := Label.new()
	title.text = "Godot Learner"
	title.add_theme_font_size_override("font_size", 40)
	col.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "Pick a lesson. Read the comments in each script — that's the point."
	subtitle.modulate = Color(1, 1, 1, 0.7)
	col.add_child(subtitle)

	# A little spacer.
	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(0, 16)
	col.add_child(spacer)

	for lesson in LESSONS:
		col.add_child(_make_lesson_button(lesson))


## Creates one clickable card for a lesson.
func _make_lesson_button(lesson: Dictionary) -> Button:
	var btn := Button.new()
	btn.text = "%s\n%s" % [lesson["title"], lesson["desc"]]
	btn.alignment = HORIZONTAL_ALIGNMENT_LEFT
	btn.custom_minimum_size = Vector2(0, 64)
	btn.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	# pressed.bind() lets us pass the scene path to the handler.
	btn.pressed.connect(_open_lesson.bind(String(lesson["scene"])))
	return btn


## Loads a lesson scene and shows it with a Back button.
func _open_lesson(scene_path: String) -> void:
	var packed := load(scene_path) as PackedScene
	if packed == null:
		push_error("Could not load lesson scene: " + scene_path)
		return

	# Clear whatever was open before.
	for child in _lesson_host.get_children():
		child.queue_free()

	var instance := packed.instantiate()
	_lesson_host.add_child(instance)

	# A Back button pinned to the top-left, always on top.
	var back := Button.new()
	back.text = "← Back to menu"
	back.position = Vector2(16, 16)
	back.pressed.connect(_close_lesson)
	_lesson_host.add_child(back)

	_menu.hide()
	_lesson_host.show()


func _close_lesson() -> void:
	for child in _lesson_host.get_children():
		child.queue_free()
	_lesson_host.hide()
	_menu.show()


## Helper: makes a Control fill the entire parent rect.
func _make_full_rect(c: Control) -> Control:
	c.set_anchors_preset(Control.PRESET_FULL_RECT)
	return c
