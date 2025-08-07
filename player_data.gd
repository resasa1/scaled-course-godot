# player_data.gd
extends Node

# 1. Simpan jumlah koin gacha. Kita set awal ke 2000.
var gacha_coins = 9999999999999999

# 2. Definisikan item pool berdasarkan rarity.
#    Ganti path gambar dengan path gambarmu sendiri.
#    Pastikan kamu sudah menyiapkan file-file gambar ini.
var items = {
	"Common": [
		"res://assets/images/common.png",
		"res://assets/images/common2.jpeg",
		"res://assets/images/common.png",
		
	],
	"Rare": [
		"res://assets/images/rare.jpeg",
		"res://assets/images/rare.jpg"
	],
	"SR": [ # Super Rare
		"res://assets/images/superrare1.jpg",
		"res://assets/images/ultrarae.jpg"
	]
}

# 3. Definisikan probabilitas dalam persen.
#    SR: 5%, Rare: 25%, Common: 70% (Total harus 100%)
var rarity_chances = {
	"SR": 5,
	"Rare": 25,
	"Common": 70
}
