extends Control

@onready var item_list = $ItemList

func update_collection(collection):

	item_list.clear()

	for item_name in collection:
		item_list.add_item(item_name)
