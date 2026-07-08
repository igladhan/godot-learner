extends Control
## Lesson 01 — Hello, GDScript
## ===========================
## Goal: understand three things that show up in *every* Godot script.
##
##   1. variables      — named boxes that hold values
##   2. print()        — writes to the Output panel (bottom of the editor)
##   3. _ready()       — a function Godot calls automatically once, at start
##
## Read the comments top to bottom. Then press "Run the example" in the window
## and watch both the on-screen label AND the Output panel in the editor.


# ---------------------------------------------------------------------------
# 1. VARIABLES
# ---------------------------------------------------------------------------
# A variable declared with "var" at the top of a script belongs to the whole
# script (it's a "member variable"). You can add a type after a colon. Typing
# is optional in GDScript, but it catches mistakes and is good practice.

var player_name: String = "Learner"   # text
var score: int = 0                     # a whole number
var health: float = 100.0              # a number with decimals
var is_alive: bool = true              # true / false

# A reference to the label we'll print messages onto. It's null until _ready()
# creates it. The "= null" default makes that explicit.
var _output_label: Label = null


# ---------------------------------------------------------------------------
# 2. _ready()  — Godot's automatic "on start" function
# ---------------------------------------------------------------------------
# Godot calls _ready() one time, right after this node enters the scene.
# It's where you set things up. We use it here to build the on-screen UI.
func _ready() -> void:
	_build_ui()

	# print() writes to the editor's Output panel. Great for debugging.
	print("Lesson 01 is ready!")
	print("player_name = ", player_name)
	print("score = ", score, ", health = ", health, ", is_alive = ", is_alive)


# ---------------------------------------------------------------------------
# 3. A function we call ourselves when the button is pressed.
# ---------------------------------------------------------------------------
# This shows variables CHANGING. Each press adds 10 to score and removes 5 HP.
func _on_run_pressed() -> void:
	score += 10          # same as: score = score + 10
	health -= 5.0

	# Once health hits 0, flip the boolean.
	if health <= 0.0:
		health = 0.0
		is_alive = false

	# Build a multi-line message. Backslash-n makes a new line.
	var message := "Hello, %s!\n\n" % player_name
	message += "score  = %d\n" % score
	message += "health = %.1f\n" % health
	message += "alive  = %s" % str(is_alive)

	_output_label.text = message
	print("Button pressed -> score is now ", score)


# ---------------------------------------------------------------------------
# UI construction — not the lesson's focus, just so there's something to see.
# You'll learn to build UI in the editor later; here we do it in code.
# ---------------------------------------------------------------------------
func _build_ui() -> void:
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 20)
	center.add_child(box)

	var heading := Label.new()
	heading.text = "Lesson 01 · Hello, GDScript"
	heading.add_theme_font_size_override("font_size", 28)
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(heading)

	_output_label = Label.new()
	_output_label.text = "Press the button below.\n(Also watch the editor's Output panel.)"
	_output_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_output_label.custom_minimum_size = Vector2(360, 120)
	box.add_child(_output_label)

	var run_btn := Button.new()
	run_btn.text = "Run the example"
	run_btn.custom_minimum_size = Vector2(0, 44)
	run_btn.pressed.connect(_on_run_pressed)
	box.add_child(run_btn)
