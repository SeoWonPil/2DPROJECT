extends Node

var era = 1

func get_era_name(era_num):
	match era_num:
		1:
			return "석기시대"
		2:
			return "청동기시대"
		3:
			return "철기시대"

	return "알 수 없음"

func get_current_era_name():
	return get_era_name(era)

func get_missing_items(collection):

	var required = []

	match era:
		1:
			required = [
				"주먹도끼",
				"돌창",
				"빗살무늬토기"
			]
			
		2:
			required = [
				"반달돌칼",
				"청동거울",
				"비파형동검"
			]
		
		3:
			required = [
				"검은간토기",
				"세형동검",
				"철검"
			]

	var missing = []
	
	for item_name in required:

		if item_name not in collection:
			missing.append(item_name)

	return missing

func evolve():
	era += 1
