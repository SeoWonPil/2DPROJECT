extends Node

var money = 100
var enhance_level = 0

@onready var money_label = $CanvasLayer/UI/MoneyLabel
@onready var item_label = $CanvasLayer/UI/ItemLabel
@onready var result_label = $CanvasLayer/UI/ResultLabel
@onready var chance_label = $CanvasLayer/UI/ChanceLabel
@onready var sell_price_label = $CanvasLayer/UI/SellPriceLabel
@onready var enhance_cost_label = $CanvasLayer/UI/EnhanceCostLabel
@onready var era_label = $CanvasLayer/UI/EraLabel

@onready var item = $CanvasLayer/Item
@onready var collection = $Collection
@onready var era = $Era
@onready var museum = $CanvasLayer/UI/Museum

@onready var background = $CanvasLayer/TextureRect
@onready var ending_screen = $CanvasLayer/EndingScreen/TextureRect

func _ready():
	randomize()
	update_ui()
	update_background()
	museum.hide()
	
	ending_screen.hide()

func update_ui():

	var item_data = item.get_item_data()

	# 돈 표시
	money_label.text = "🪙" + str(money)

	# 아이템 표시
	if item.current_item == "":
		item_label.text = ""
	else:
		item_label.text = \
			item.current_item + \
			" +" + str(enhance_level)

	# 확률 표시
	chance_label.text = \
		"성공 확률 : " + \
		str(item_data["success_rate"]) + "%\n" + \
		"파괴 확률 : " + \
		str(item_data["destroy_rate"]) + "%"

	# 판매 가격 표시
	sell_price_label.text = \
		"판매 가격 : " + \
		str(item_data["sell_price"])

	# 강화 비용 표시
	enhance_cost_label.text = \
		"강화 비용 : " + \
		str(item_data["enhance_cost"])
		
	# 현재 시대 표시
	era_label.text = era.get_current_era_name()

func enhance():
	result_label.show()

	# 아이템 없으면 강화 불가
	if item.current_item == "":
		result_label.text = "아이템이 없습니다."
		return

	var item_data = item.get_item_data()

	# 시대 제한으로 강화 불가
	if enhance_level >= 3 and item_data["next_item"] != "":

		var next_data = item.items[item_data["next_item"]]

		if era.era < next_data["required_era"]:

			result_label.text = \
				era.get_era_name(next_data["required_era"]) + \
				"에 진입해야 제작할 수 있습니다!"

			return

	var cost = item_data["enhance_cost"]

	# 돈 부족
	if money < cost:
		result_label.text = "돈이 부족합니다."
		return

	# 비용 차감
	money -= cost

	var success_rate = item_data["success_rate"]
	var destroy_rate = item_data["destroy_rate"]

	var roll = randi() % 100

	# 강화 성공
	if roll < success_rate:

		enhance_level += 1

		result_label.text = "강화 성공!"

		# +5 달성 시 진화
		if enhance_level >= 4:
			var next_item = item_data["next_item"]

			if next_item != "":

				var next_data = item.items[next_item]

				# 시대 제한 검사
				if era.era < next_data["required_era"]:

					result_label.text = \
						era.get_era_name(next_data["required_era"]) + \
						"에 진입해야 제작할 수 있습니다!"

					update_ui()
					return

				item.set_item(next_item)

				enhance_level = 0

				result_label.text = \
					next_item + "(으)로 진화했습니다!"

	# 파괴
	elif roll >= (100 - destroy_rate):

		item.set_item("주먹도끼")

		enhance_level = 0

		result_label.text = \
			"아이템이 파괴되었습니다!"

	# 일반 실패
	else:

		result_label.text = \
			"강화 실패!"

	update_ui()
	
func sell():

	# 아이템 없으면 판매 불가
	if item.current_item == "":
		return

	var item_data = item.get_item_data()

	money += item_data["sell_price"]

	# 결과 숨기기	result_label.hide()

	# 초기화
	item.set_item("주먹도끼")

	enhance_level = 0

	update_ui()


func _on_enhance_button_pressed():
	enhance()

func _on_sell_button_pressed():
	sell()

func _input(event):

	if event.is_action_pressed("museum"):

		museum.visible = !museum.visible

		if museum.visible:
			museum.update_collection(
				collection.get_collection()
			)
			
func store_item():

	if item.current_item == "":
		result_label.text = "보관할 아이템이 없습니다."
		return

	if collection.add_item(item.current_item):

		result_label.text = item.current_item + " 보관 완료!"

		item.set_item("주먹도끼")
		enhance_level = 0

	else:

		result_label.text = "이미 보관한 아이템입니다."

	update_ui()
	
func evolve():
	var missing = era.get_missing_items(
		collection.get_collection()
	)

	if missing.is_empty():
		#철기시대 다음 진화시 엔딩
		if era.era >= 3:
			show_ending()
			return
		
		era.evolve()
	
		update_background()

		result_label.text = era.get_era_name(era.era) + "로 진화했습니다!"

	else:
		result_label.text = \
			"진화 재료 부족!\n부족한 아이템 : " \
			+ ", ".join(missing)	
	
	update_ui()

func _on_store_button_pressed() -> void:
	store_item()

func _on_evolve_button_pressed() -> void:
	evolve()

func update_background():
	match era.era:
		1:
			background.texture = load(
				"res://2D게임 이미지/석기시대.png"
			)

		2:
			background.texture = load(
				"res://2D게임 이미지/청동기시대.png"
			)

		3:
			background.texture = load(
				"res://2D게임 이미지/철기시대.png"
			)

func show_ending():
	$CanvasLayer/EndingScreen.visible = true
	ending_screen.show()
	$CanvasLayer/UI.hide()
	result_label.hide()
