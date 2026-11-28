extends Node2D

const CELL := 24
const STEP_TIME := 0.15
const GRID := Vector2i(20, 30)

var body: Array[Vector2i] = []
var dir := Vector2i(1, 0)
var timer := 0.0

func _ready() -> void:
	for i in 5:
		body.append(Vector2i(10 - i, 15))
	queue_redraw()

func _process(delta: float) -> void:
	timer += delta
	if timer >= STEP_TIME:
		timer = 0.0
		var head := body[0] + dir
		head.x = posmod(head.x, GRID.x)
		head.y = posmod(head.y, GRID.y)
		body.insert(0, head)
		body.pop_back()
		queue_redraw()

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(GRID * CELL)), Color(0.1, 0.1, 0.15))
	for i in body.size():
		var color := Color(0.4, 1.0, 0.4) if i == 0 else Color(0.2, 0.7, 0.2)
		draw_rect(Rect2(Vector2(body[i] * CELL), Vector2(CELL - 2, CELL - 2)), color)
