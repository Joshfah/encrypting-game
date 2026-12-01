class_name AnnouncementLabel extends RichTextLabel

func set_announcement_text(category : PackedStringArray, category2 : PackedStringArray) -> void:
	if category.has("Berlin"):
		text = "Das folgende Wort ist ein [u]Ort[/u]"
	elif category.has("Brot"):
		text = "Das folgende Wort ist ein [u]Essen[/u]"
	elif category.has("Tom"):
		text = "Das folgende Wort ist ein [u]Name[/u]"
	elif category.has("Hund"):
		text = "Das folgende Wort ist ein [u]Tier[/u]"
	elif category.has("Pop"):
		text = "Das folgende Wort ist ein [u]Musikgenre[/u]"
	elif category.has("Blau"):
		text = "Das folgende Wort ist eine [u]Farbe[/u]"
	
	if category2:
		if category2.has("Berlin"):
			text += " oder ein [u]Ort[/u]"
		elif category2.has("Brot"):
			text += " oder ein [u]Essen[/u]"
		elif category2.has("Tom"):
			text += " oder ein [u]Name[/u]"
		elif category2.has("Hund"):
			text += " oder ein [u]Tier[/u]"
		elif category2.has("Pop"):
			text += " oder ein [u]Musikgenre[/u]"
		elif category2.has("Blau"):
			text += " oder eine [u]Farbe[/u]"
