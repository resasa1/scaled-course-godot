# gacha_scene.gd
extends Control

# Hubungkan node dari scene ke skrip agar mudah diakses
@onready var coin_label = $CoinLabel
@onready var result_grid = $ScrollContainer/ResultGrid

# Definisikan warna untuk setiap rarity, kita tetap butuh ini.
const RARITY_COLORS = {
	"Common": Color(0.8, 0.8, 0.8), # Abu-abu
	"Rare": Color(0.3, 0.5, 1.0),   # Biru
	"SR": Color(1.0, 0.8, 0.2)      # Emas
}

# Fungsi ini berjalan saat scene siap
func _ready():
	update_coin_label()

# Fungsi untuk mengupdate tampilan teks koin
func update_coin_label():
	coin_label.text = "Koin: " + str(PlayerData.gacha_coins)

# --- FUNGSI UTAMA YANG KITA UBAH TOTAL ---
# Perhatikan fungsi display_item di bawah ini.
# Semua proses pembuatan kartu terjadi di sini.

func display_item(image_path: String, rarity_text: String):
	# 1. Buat node-node dari nol menggunakan .new()
	var card_base = PanelContainer.new()  # Wadah utama kartu dengan latar belakang
	var vbox = VBoxContainer.new()        # Untuk menumpuk gambar dan label
	var texture_rect = TextureRect.new()  # Untuk menampilkan gambar item
	var rarity_label = Label.new()        # Untuk menampilkan teks rarity

	# 2. Atur properti untuk setiap node yang baru dibuat
	
	# Atur ukuran kartu
	card_base.custom_minimum_size = Vector2(160, 180)

	# Atur gambar
	texture_rect.texture = load(image_path)
	texture_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	# Buat gambar mengisi ruang vertikal yang tersedia di dalam VBox
	texture_rect.size_flags_vertical = Control.SIZE_EXPAND_FILL

	# Atur label
	rarity_label.text = rarity_text
	rarity_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	# Beri warna pada teks sesuai rarity
	if RARITY_COLORS.has(rarity_text):
		var color = RARITY_COLORS[rarity_text]
		rarity_label.add_theme_color_override("font_color", color)

	# 3. Rakit hierarki node secara manual dengan .add_child()
	# Masukkan gambar dan label ke dalam VBox
	vbox.add_child(texture_rect)
	vbox.add_child(rarity_label)
	# Masukkan VBox ke dalam kartu utama
	card_base.add_child(vbox)
	
	# 4. Tambahkan kartu yang sudah jadi ke dalam Grid di scene utama
	result_grid.add_child(card_base)

# --- FUNGSI GACHA (TETAP SAMA, TAPI PEMANGGILAN display_item SEKARANG MERUJUK KE FUNGSI BARU DI ATAS) ---

func perform_gacha(times: int):
	var cost = times * 100 # Asumsi 1x = 100 koin
	
	if PlayerData.gacha_coins < cost:
		print("Koin tidak cukup!")
		return
		
	PlayerData.gacha_coins -= cost
	update_coin_label()
	
	for child in result_grid.get_children():
		child.queue_free()
		
	for i in range(times):
		var chosen_rarity = "Common"
		var random_value = randf_range(0, 100)
		
		if random_value < PlayerData.rarity_chances.SR:
			chosen_rarity = "SR"
		elif random_value < PlayerData.rarity_chances.SR + PlayerData.rarity_chances.Rare:
			chosen_rarity = "Rare"
		else:
			chosen_rarity = "Common"
			
		var item_pool = PlayerData.items[chosen_rarity]
		var chosen_item_path = item_pool.pick_random()
		
		# Panggil fungsi display_item kita yang baru
		display_item(chosen_item_path, chosen_rarity)

# --- FUNGSI UNTUK TOMBOL (TIDAK BERUBAH) ---

func _on_gacha_1x_button_pressed():
	perform_gacha(1)

func _on_gacha_10x_button_pressed():
	perform_gacha(10)

func _on_back_button_pressed():
	get_tree().change_scene_to_file("res://main_menu.tscn")
