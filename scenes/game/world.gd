extends Node2D

## Tamanho de cada célula do mapa.
const TILE_SIZE: int = 32
## Quantidade de células em cada eixo.
const MAP_TILES: int = 80
## Dimensão total do mapa em pixels.
const MAP_SIZE: int = TILE_SIZE * MAP_TILES

func _draw() -> void:
	var map_rect := Rect2(
		Vector2.ZERO,
		Vector2(MAP_SIZE, MAP_SIZE)
	)

	# Desenha o fundo provisório.
	draw_rect(map_rect, Color("#466A43"))

	# Desenha as linhas da grade.
	for i in range(0, MAP_SIZE + 1, TILE_SIZE):
		# Linha vertical.
		draw_line(
			Vector2(i, 0),
			Vector2(i, MAP_SIZE),
			Color("#567B50"),
			1.0
		)

		# Linha horizontal.
		draw_line(
			Vector2(0, i),
			Vector2(MAP_SIZE, i),
			Color("#567B50"),
			1.0
		)

	# Desenha o contorno externo.
	draw_rect(
		map_rect,
		Color("#243F28"),
		false,
		2.0
	)
