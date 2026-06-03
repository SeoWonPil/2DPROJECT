extends Node2D

@onready var item_sprite = $ItemSprite

var current_item = "주먹도끼"

var items = {

	"주먹도끼": {
		"sell_price": 50,
		"enhance_cost": 10,
		"success_rate": 95,
		"destroy_rate": 0,
		"next_item": "돌창",
		"required_era": 1
	},

	"돌창": {
		"sell_price": 150,
		"enhance_cost": 30,
		"success_rate": 90,
		"destroy_rate": 0,
		"next_item": "빗살무늬토기",
		"required_era": 1
	},
	
	"빗살무늬토기": {
		"sell_price": 300,
		"enhance_cost": 50,
		"success_rate": 85,
		"destroy_rate": 2,
		"next_item": "반달돌칼",
		"required_era": 1
	},
	
	"반달돌칼": {
		"sell_price": 500,
		"enhance_cost": 80,
		"success_rate": 80,
		"destroy_rate": 5,
		"next_item": "청동거울",
		"required_era": 2
	},
	
	"청동거울": {
		"sell_price": 800,
		"enhance_cost": 120,
		"success_rate": 75,
		"destroy_rate": 7,
		"next_item": "비파형동검",
		"required_era": 2
	},
	
	"비파형동검": {
		"sell_price": 1200,
		"enhance_cost": 150,
		"success_rate": 70,
		"destroy_rate": 9,
		"next_item": "검은간토기",
		"required_era": 2
	},
	
	"검은간토기": {
		"sell_price": 1800,
		"enhance_cost": 180,
		"success_rate": 65,
		"destroy_rate": 11,
		"next_item": "세형동검",
		"required_era": 3
	},
	
	"세형동검": {
		"sell_price": 2500,
		"enhance_cost": 220,
		"success_rate": 63,
		"destroy_rate": 12,
		"next_item": "철검",
		"required_era": 3
	},
	
	"철검": {
		"sell_price": 3500,
		"enhance_cost": 250,
		"success_rate": 60,
		"destroy_rate": 14,
		"next_item": "",
		"required_era": 3
	}
}

func _ready():
	update_sprite()

func get_item_data():
	return items[current_item]

func set_item(item_name):

	current_item = item_name

	update_sprite()


func update_sprite():
	var image_path = "res://2D게임 이미지/" + current_item + ".png"

	if ResourceLoader.exists(image_path):
		item_sprite.texture = load(image_path)
