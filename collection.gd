extends Node

var collection = []

func add_item(item_name):

	if item_name in collection:
		return false

	collection.append(item_name)
	return true


func has_item(item_name):
	return item_name in collection


func get_collection():
	return collection
