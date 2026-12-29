local ContextActionService = game:GetService("ContextActionService")
local EncodingService = game:GetService("EncodingService")
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

export type Key = Enum.KeyCode | Enum.UserInputType | string

export type Element<T> = {
	get: (self: Element<T>) -> T,
	set: (self: Element<T>, value: T, silent: boolean?) -> Element<T>,
	on: (self: Element<T>, callback: (value: T) -> ()) -> () -> (),
	reset: (self: Element<T>) -> Element<T>,
	fire: (self: Element<T>) -> Element<T>,
	focus: (self: Element<T>) -> Element<T>,
	text: (self: Element<T>, text: string) -> Element<T>,
	desc: (self: Element<T>, text: string?) -> Element<T>,
	tip: (self: Element<T>, text: string?) -> Element<T>,
	callback: (self: Element<T>, callback: (...any) -> ()) -> Element<T>,
	show: (self: Element<T>, state: boolean?) -> Element<T>,
	lock: (self: Element<T>, state: boolean?, reason: string?) -> Element<T>,
	float: (self: Element<T>, state: boolean?) -> Element<T>,
	list: (self: Element<T>, items: { any }) -> Element<T>,
	tone: (self: Element<T>, kind: string?) -> Element<T>,
	remove: (self: Element<T>) -> (),
	[string]: any,
}

export type Item = {
	text: string?,
	value: any,
	desc: string?,
	icon: string?,
	disabled: boolean?,
	group: string?,
}

type Common = {
	id: string?,
	desc: string?,
	tip: string?,
	icon: string?,
	needs: any,
	save: boolean?,
	run: boolean?,
	float: boolean?,
	hidden: boolean?,
	locked: boolean?,
}

export type ButtonOptions = Common & { callback: ((...any) -> ())?, key: Key?, confirm: boolean?, kind: string? }
export type ToggleOptions = Common & { default: boolean?, callback: ((boolean) -> ())?, key: Key? }
export type SliderOptions = Common & {
	min: number?,
	max: number?,
	default: any,
	step: number?,
	suffix: string?,
	format: ((number) -> string)?,
	live: boolean?,
	range: boolean?,
	callback: ((any) -> ())?,
}
export type InputOptions = Common & {
	placeholder: string?,
	default: any,
	numeric: boolean?,
	min: number?,
	max: number?,
	length: number?,
	lines: number?,
	secret: boolean?,
	enter: boolean?,
	clear: boolean?,
	live: boolean?,
	check: ((any) -> (boolean, string?))?,
	callback: ((any) -> ())?,
}
export type DropdownOptions = Common & {
	items: { any }?,
	default: any,
	multi: boolean?,
	none: boolean?,
	format: ((any) -> string)?,
	image: ((any) -> string)?,
	callback: ((any) -> ())?,
}
export type SegmentedOptions = Common & {
	items: { any }?,
	default: any,
	format: ((any) -> string)?,
	callback: ((any) -> ())?,
}
export type PlayersOptions = Common & {
	multi: boolean?,
	me: boolean?,
	team: boolean?,
	filter: ((Player) -> boolean)?,
	format: ((Player) -> string)?,
	callback: ((any) -> ())?,
}
export type KeybindOptions = Common & {
	default: Key?,
	mode: string?,
	callback: ((...any) -> ())?,
	changed: ((Key?) -> ())?,
}
export type ColorOptions = Common & {
	default: any,
	alpha: number?,
	live: boolean?,
	callback: ((Color3, number) -> ())?,
}
export type ProgressOptions = Common & { default: number?, format: ((number) -> string)? }
export type LabelOptions = Common & { rich: boolean? }
export type NoteOptions = Common & { kind: string? }
export type CustomOptions = Common & { name: string?, height: number? }

export type Section = {
	section: (self: Section, title: string?) -> Section,
	badge: (self: Section, value: any) -> Section,
	text: (self: Section, text: string) -> Section,
	show: (self: Section, state: boolean?) -> Section,
	fold: (self: Section, state: boolean?) -> Section,
	select: (self: Section) -> Section,
	remove: (self: Section) -> (),
	button: (self: Section, text: string, callback: any, options: ButtonOptions?) -> Element<nil>,
	buttons: (self: Section, list: { any }) -> { Element<nil> },
	toggle: (self: Section, text: string, default: any, callback: any, options: ToggleOptions?) -> Element<boolean>,
	slider: (
		self: Section,
		text: string,
		min: any,
		max: any,
		default: any,
		callback: any,
		options: SliderOptions?
	) -> Element<any>,
	input: (self: Section, text: string, placeholder: any, callback: any, options: InputOptions?) -> Element<any>,
	dropdown: (
		self: Section,
		text: string,
		items: any,
		default: any,
		callback: any,
		options: DropdownOptions?
	) -> Element<any>,
	segmented: (
		self: Section,
		text: string,
		items: any,
		default: any,
		callback: any,
		options: SegmentedOptions?
	) -> Element<any>,
	progress: (self: Section, text: string, default: any, options: ProgressOptions?) -> Element<number?>,
	players: (self: Section, text: string, callback: any, options: PlayersOptions?) -> Element<any>,
	keybind: (self: Section, text: string, default: any, callback: any, options: KeybindOptions?) -> Element<Key?>,
	color: (self: Section, text: string, default: any, callback: any, options: ColorOptions?) -> Element<Color3>,
	label: (self: Section, text: string, options: LabelOptions?) -> Element<string>,
	note: (self: Section, title: string, text: string?, options: any) -> Element<string>,
	custom: (self: Section, builder: (frame: Frame, kit: any) -> any, options: CustomOptions?) -> Element<any>,
	[string]: any,
}

export type Toast = {
	close: () -> (),
	update: (title: string?, message: string?, kind: string?, seconds: number?) -> (),
	progress: (value: number?) -> (),
}

export type Choice = {
	text: string,
	kind: string?,
	value: any,
	callback: ((...any) -> ())?,
}

export type Notice = {
	title: string,
	message: string?,
	seconds: number?,
	kind: string?,
	actions: { Choice }?,
}

export type SaveOptions = {
	key: string?,
	shared: boolean?,
	auto: boolean?,
	version: number?,
	migrate: ((values: { [string]: any }, from: number) -> { [string]: any })?,
}

export type Profiles = {
	list: (self: Profiles) -> { string },
	active: (self: Profiles) -> string,
	select: (self: Profiles, name: string) -> (boolean, string?),
	create: (self: Profiles, name: string, values: { [string]: any }?) -> (boolean, string?),
	rename: (self: Profiles, old: string, new: string) -> (boolean, string?),
	delete: (self: Profiles, name: string) -> (boolean, string?),
	auto: (self: Profiles, state: boolean?) -> boolean,
	commit: (self: Profiles) -> boolean,
	export: (self: Profiles) -> string,
	import: (self: Profiles, text: string) -> (boolean, string?),
}

export type Pass = {
	key: string,
	expires: number?,
	data: any,
	left: (self: Pass) -> number,
	tier: (self: Pass, name: string) -> any,
	forget: (self: Pass) -> (),
}

export type Theme = {
	background: Color3?,
	accent: Color3?,
	text: Color3?,
	[string]: Color3?,
}

export type Words = { [string]: string }

export type UnlockOptions = {
	check: (string | (key: string) -> (any, string?))?,
	keys: { string }?,
	hashes: { string }?,
	exact: boolean?,
	pattern: string?,
	link: string?,
	links: { { text: string, url: string } }?,
	note: string?,
	reason: string?,
	remember: boolean?,
	attempts: number?,
	cooldown: number?,
	pill: boolean?,
	name: string?,
	theme: (string | Theme)?,
	strings: { [string]: string }?,
	language: string?,
	sound: boolean?,
	scale: number?,
}

export type WindowOptions = {
	name: string?,
	size: Vector2?,
	key: Key?,
	gamepad: Enum.KeyCode?,
	pill: boolean?,
	modal: boolean?,
	animate: boolean?,
	hidden: boolean?,
	scale: number?,
	font: string?,
	theme: (string | Theme)?,
	strings: { [string]: string }?,
	language: string?,
	direction: string?,
	settings: boolean?,
	closable: boolean?,
	confirmClose: boolean?,
	user: boolean?,
	toasts: string?,
	floating: boolean?,
	sound: boolean?,
	volume: number?,
	sounds: { [string]: any }?,
	save: (boolean | SaveOptions)?,
	pass: Pass?,
	closed: (() -> ())?,
	expired: (() -> ())?,
}

export type Window = {
	store: Profiles,
	tab: (self: Window, name: string, icon: string?) -> Section,
	group: (self: Window, name: string) -> Window,
	notify: (
		self: Window,
		title: string | Notice,
		message: string?,
		seconds: number?,
		kind: string?,
		actions: { Choice }?
	) -> Toast,
	dialog: (
		self: Window,
		title: string,
		message: string?,
		buttons: { Choice }?,
		answered: ((...any) -> ())?
	) -> () -> (),
	confirm: (self: Window, title: string, message: string?, danger: boolean?) -> boolean,
	prompt: (
		self: Window,
		title: string,
		message: string?,
		placeholder: string?,
		default: string?,
		check: ((string) -> (boolean, string?))?
	) -> string?,
	choose: (self: Window, title: string, message: string?, items: { any }) -> any,
	show: (self: Window, state: boolean?) -> Window,
	ready: (self: Window, callback: () -> ()) -> Window,
	binds: (self: Window, state: boolean?) -> Window,
	on: (self: Window, event: string, callback: (...any) -> ()) -> () -> (),
	theme: (self: Window, theme: string | Theme) -> Window,
	preference: (self: Window, key: string, value: any?) -> any,
	get: (self: Window, id: string) -> Element<any>?,
	values: (self: Window) -> { [string]: any },
	load: (self: Window, values: { [string]: any }) -> Window,
	reset: (self: Window) -> Window,
	watch: (self: Window, callback: (values: { [string]: any }) -> ()) -> () -> (),
	track: (self: Window, item: any) -> any,
	sfx: (self: Window, name: string, pitch: number?) -> (),
	close: (self: Window) -> (),
	destroy: (self: Window) -> (),
}

local player = Players.LocalPlayer
while not player do
	task.wait()
	player = Players.LocalPlayer
end
local playerGui = player:WaitForChild("PlayerGui", 1e9)

local HOST = {
	read = readfile,
	write = writefile,
	exists = isfile,
	folder = makefolder,
	clip = setclipboard or toclipboard,
	request = request or http_request,
	asset = getcustomasset,
}

local px, part, dim, vec = UDim2.fromOffset, UDim2.fromScale, UDim2.new, Vector2.new
local HERE = debug.info(1, "s")
local KEY = Enum.KeyCode
local INPUT = Enum.UserInputType
local LEFT = Enum.TextXAlignment.Left
local RIGHT = Enum.TextXAlignment.Right
local CENTER = Enum.TextXAlignment.Center
local TOP = Enum.TextYAlignment.Top
local HORIZONTAL = Enum.FillDirection.Horizontal
local FILL = Enum.UIFlexAlignment.Fill
local GROW = Enum.AutomaticSize.Y
local WRAP = Enum.AutomaticSize.X
local WHITE = Color3.new(1, 1, 1)
local BLACK = Color3.new(0, 0, 0)
local MIDDLE = Vector2.new(0.5, 0.5)
local EAST = Vector2.new(1, 0.5)
local WEST = Vector2.new(0, 0.5)

local EDGE = 16
local SIDE = 180
local RAIL = 60
local HEADER = 48
local MARGIN = 8
local HALO = 80
local NARROW = 380
local SHORT = 280
local COMPACT = 460
local SLIM = 560
local WIDE = 720
local SLICE = 8
local RESULTS = 24
local KEPT = 20
local LONGEST = 200000

local FAMILY = "rbxasset://fonts/families/BuilderSans.json"
local GLYPHS = "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
local TICK = "rbxasset://sounds/volume_slider.ogg"

local PLAIN = {
	["x"] = "×",
	["minus"] = "–",
	["gear"] = "≡",
	["magnifying-glass"] = "⌕",
	["chevron-small-right"] = "›",
	["chevron-small-left"] = "‹",
	["chevron-small-down"] = "+",
	["chevron-small-up"] = "–",
	["arrow-spin-counter-clockwise"] = "↺",
	["check-small"] = "✓",
	["pin"] = "↗",
	["arrow-curved-path-left"] = "↺",
	["trash-can"] = "×",
}

local SEEDS = { "accent", "background", "text" }
local SIZES = { Compact = 0.8, Normal = 0.9, Large = 1 }
local SIZE_NAMES = { "Compact", "Normal", "Large" }
local TILES = { Compact = 48, Normal = 56, Large = 68 }
local TEXT_ROOM = { Medium = 0, Large = 4, Larger = 8, Largest = 12 }

local THEMES = {
	dark = {
		background = Color3.fromRGB(21, 22, 27),
		accent = Color3.fromRGB(240, 182, 102),
		text = Color3.fromRGB(236, 237, 242),
	},
	light = {
		background = Color3.fromRGB(240, 241, 245),
		accent = Color3.fromRGB(54, 96, 216),
		text = Color3.fromRGB(28, 31, 41),
	},
}

local EASE = {
	quad = function(alpha)
		return 1 - (1 - alpha) ^ 2
	end,
	quint = function(alpha)
		return 1 - (1 - alpha) ^ 5
	end,
	line = function(alpha)
		return alpha
	end,
}

local MOTION = {
	quick = { 0.12, EASE.quad },
	soft = { 0.22, EASE.quint },
	glide = { 0.34, EASE.quint },
	open = { 0.42, EASE.quint },
	leave = { 0.16, EASE.quad },
	fuse = { 4, EASE.line },
	glow = { 2, EASE.quad },
	sweep = { 1.2, EASE.line },
}

local FADES = {
	BackgroundTransparency = true,
	GroupTransparency = true,
	TextTransparency = true,
	ImageTransparency = true,
	Transparency = true,
	ScrollBarImageTransparency = true,
	BackgroundColor3 = true,
	TextColor3 = true,
	ImageColor3 = true,
	Color = true,
}

local UNVEIL = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.3, 0),
	NumberSequenceKeypoint.new(0.7, 1),
	NumberSequenceKeypoint.new(1, 1),
})

local HALVES = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.6),
	NumberSequenceKeypoint.new(0.49, 0.6),
	NumberSequenceKeypoint.new(0.5, 0.9),
	NumberSequenceKeypoint.new(1, 0.9),
})
local FOG = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.3, 1),
	NumberSequenceKeypoint.new(1, 0),
})

local function cue(volume, ...)
	return { id = TICK, volume = volume, notes = { ... } }
end

local CUES = {
	press = cue(0.3, 1),
	on = cue(0.3, 1, 1.5),
	off = cue(0.26, 1.125, 0.75),
	tick = cue(0.1, 1),
	tab = cue(0.22, 1.25),
	expand = cue(0.2, 0.84, 1.125),
	collapse = cue(0.18, 1.125, 0.84),
	open = cue(0.24, 0.75, 1, 1.5),
	close = cue(0.2, 1.125, 0.75),
	notify = cue(0.26, 1.25, 1.5),
	success = cue(0.26, 1, 1.25, 1.5),
	warning = cue(0.26, 1.125, 1),
	error = cue(0.28, 0.75, 0.63),
}

local FEEL = {
	tick = "UIHover",
	tab = "UIHover",
	press = "UIClick",
	on = "UIClick",
	off = "UIClick",
	success = "UINotification",
	warning = "UINotification",
	error = "UINotification",
}

local LOUD = { notify = true, success = true, warning = true, error = true }

local DEFAULTS = {
	theme = "dark",
	size = "Normal",
	language = "auto",
	sound = true,
	volume = 0.6,
	haptics = false,
	floating = true,
	tile = "Normal",
	fixed = false,
	stealth = false,
}

local TONES = {
	success = { color = "success", icon = "circle-check", cue = "success" },
	warning = { color = "warning", icon = "triangle-exclamation", cue = "warning" },
	danger = { color = "danger", icon = "circle-x", cue = "error" },
}
local INFO = { color = "accent", icon = "circle-i", cue = "notify" }

local LANGUAGES = { "en", "ar", "es", "pt", "fr", "tr", "id" }
local LANGUAGE_NAMES = {
	en = "English",
	ar = "العربية",
	es = "Español",
	pt = "Português",
	fr = "Français",
	tr = "Türkçe",
	id = "Indonesia",
}
local LEFTWARD = { ar = true, fa = true, he = true, ur = true }
local WORDS: any = {}

local STRINGS = {}
for line in
	string.gmatch(
		[[
search|Search|بحث|Buscar|Buscar|Rechercher|Ara|Cari
empty|Nothing found|لا توجد نتائج|Sin resultados|Nada encontrado|Aucun résultat|Sonuç yok|Tidak ditemukan
blank|Nothing here yet|لا يوجد شيء هنا بعد|Aún no hay nada|Nada por aqui ainda|Rien ici pour le moment|Henüz bir şey yok|Belum ada apa pun
sure|Press again to confirm|اضغط مرة أخرى للتأكيد|Pulsa otra vez para confirmar|Pressione de novo para confirmar|Appuyez encore pour confirmer|Onaylamak için tekrar bas|Tekan lagi untuk konfirmasi
none|None|لا شيء|Ninguno|Nenhum|Aucun|Yok|Tidak ada
press|Press a key|اضغط أي زر|Pulsa una tecla|Pressione uma tecla|Appuyez sur une touche|Bir tuşa bas|Tekan tombol
needs|Choose %s first|اختر %s أولًا|Primero elige %s|Escolha %s primeiro|Choisissez d'abord %s|Önce %s seç|Pilih %s dulu
needsOn|Turn on %s first|شغّل %s أولًا|Primero activa %s|Ative %s primeiro|Activez d'abord %s|Önce %s seçeneğini aç|Aktifkan %s dulu
locked|This is locked right now|هذا مقفول الآن|Está bloqueado ahora|Está bloqueado agora|C'est verrouillé pour le moment|Şu anda kilitli|Sedang terkunci
selected|%d selected|المختار: %d|%d seleccionados|%d selecionados|%d sélectionnés|%d seçildi|%d dipilih
reset|Reset to default|إرجاع للافتراضي|Restablecer|Restaurar padrão|Réinitialiser|Varsayılana dön|Kembalikan awal
all|Select all|تحديد الكل|Seleccionar todo|Selecionar tudo|Tout sélectionner|Tümünü seç|Pilih semua
clear|Clear|مسح|Borrar|Limpar|Effacer|Temizle|Hapus
copy|Copy|نسخ|Copiar|Copiar|Copier|Kopyala|Salin
yes|Confirm|تأكيد|Confirmar|Confirmar|Confirmer|Onayla|Konfirmasi
cancel|Cancel|إلغاء|Cancelar|Cancelar|Annuler|İptal|Batal
done|Done|تم|Listo|Pronto|Terminé|Tamam|Selesai
undo|Undo|تراجع|Deshacer|Desfazer|Annuler|Geri al|Urungkan
hide|Hide|إخفاء|Ocultar|Ocultar|Masquer|Gizle|Sembunyikan
close|Close|إغلاق|Cerrar|Fechar|Fermer|Kapat|Tutup
closeTitle|Close this window?|إغلاق النافذة؟|¿Cerrar esta ventana?|Fechar esta janela?|Fermer cette fenêtre ?|Bu pencere kapatılsın mı?|Tutup jendela ini?
closeText|It stays closed until the script runs again.|تبقى مغلقة حتى يعمل السكربت من جديد.|Seguirá cerrada hasta que el script se ejecute de nuevo.|Ela fica fechada até o script rodar de novo.|Elle reste fermée jusqu'au prochain lancement du script.|Betik yeniden çalışana kadar kapalı kalır.|Tetap tertutup sampai skrip dijalankan lagi.
unsavedText|Your last changes are not saved.|آخر تعديلاتك غير محفوظة.|Tus últimos cambios no están guardados.|Suas últimas mudanças não foram salvas.|Vos dernières modifications ne sont pas enregistrées.|Son değişikliklerin kaydedilmedi.|Perubahan terakhir belum disimpan.
saveClose|Save and close|حفظ وإغلاق|Guardar y cerrar|Salvar e fechar|Enregistrer et fermer|Kaydet ve kapat|Simpan dan tutup
hint|Press %s to show or hide this window|اضغط %s لإظهار النافذة أو إخفائها|Pulsa %s para mostrar u ocultar la ventana|Pressione %s para mostrar ou ocultar a janela|Appuyez sur %s pour afficher ou masquer la fenêtre|Pencereyi göstermek veya gizlemek için %s|Tekan %s untuk menampilkan atau menyembunyikan
broke|Something went wrong here|حدث خطأ هنا|Algo salió mal aquí|Algo deu errado aqui|Une erreur s'est produite ici|Burada bir sorun oluştu|Terjadi kesalahan di sini
float|Make it a floating button|تحويله إلى زر عائم|Convertir en botón flotante|Transformar em botão flutuante|En faire un bouton flottant|Yüzen düğme yap|Jadikan tombol melayang
unfloat|Remove the floating button|إزالة الزر العائم|Quitar el botón flotante|Remover o botão flutuante|Retirer le bouton flottant|Yüzen düğmeyi kaldır|Hapus tombol melayang
floated|Drag it anywhere. Drop it on the bin to remove it.|اسحبه لأي مكان، وأفلته على السلة لإزالته.|Arrástralo a donde quieras. Suéltalo en la papelera para quitarlo.|Arraste para onde quiser. Solte na lixeira para remover.|Déplacez-le où vous voulez. Lâchez-le sur la corbeille pour le retirer.|İstediğin yere sürükle. Kaldırmak için çöpe bırak.|Seret ke mana saja. Lepas di tempat sampah untuk menghapus.
settings|Settings|الإعدادات|Ajustes|Configurações|Paramètres|Ayarlar|Pengaturan
appearance|Appearance|المظهر|Apariencia|Aparência|Apparence|Görünüm|Tampilan
theme|Theme|الثيم|Tema|Tema|Thème|Tema|Tema
saveTheme|Save theme|حفظ الثيم|Guardar tema|Salvar tema|Enregistrer le thème|Temayı kaydet|Simpan tema
themeSame|Keep the same name to update this theme.|اترك الاسم كما هو لتحديث هذا الثيم.|Deja el mismo nombre para actualizar este tema.|Mantenha o nome para atualizar este tema.|Gardez le même nom pour mettre à jour ce thème.|Bu temayı güncellemek için adı değiştirme.|Biarkan nama sama untuk memperbarui tema ini.
themeSaved|Theme saved|تم حفظ الثيم|Tema guardado|Tema salvo|Thème enregistré|Tema kaydedildi|Tema disimpan
themeChanged|Theme changed|تم تغيير الثيم|Tema cambiado|Tema alterado|Thème modifié|Tema değişti|Tema diganti
previous|Previous color|اللون السابق|Color anterior|Cor anterior|Couleur précédente|Önceki renk|Warna sebelumnya
change|Change the shortcut|تغيير الاختصار|Cambiar el atajo|Mudar o atalho|Changer le raccourci|Kısayolu değiştir|Ubah pintasan
behind|It shows up when you hide the window|سيظهر عند إخفاء النافذة|Aparece al ocultar la ventana|Aparece ao ocultar a janela|Il apparaît quand vous masquez la fenêtre|Pencereyi gizleyince görünür|Muncul saat jendela disembunyikan
tile|Floating button size|حجم الأزرار العائمة|Tamaño de los botones|Tamanho dos botões|Taille des boutons|Yüzen düğme boyutu|Ukuran tombol melayang
fixed|Lock floating buttons in place|تثبيت الأزرار العائمة|Fijar los botones flotantes|Fixar os botões flutuantes|Fixer les boutons flottants|Yüzen düğmeleri sabitle|Kunci posisi tombol melayang
arrange|Arrange floating buttons|ترتيب الأزرار العائمة|Ordenar los botones flotantes|Organizar os botões flutuantes|Ranger les boutons flottants|Yüzen düğmeleri düzenle|Rapikan tombol melayang
resetValues|Reset values|إرجاع القيم|Restablecer|Redefinir|Réinitialiser|Sıfırla|Atur ulang
dark|Dark|داكن|Oscuro|Escuro|Sombre|Koyu|Gelap
light|Light|فاتح|Claro|Claro|Clair|Açık|Terang
accent|Accent color|اللون البارز|Color de acento|Cor de destaque|Couleur d'accent|Vurgu rengi|Warna aksen
background|Background color|لون الخلفية|Color de fondo|Cor de fundo|Couleur de fond|Arka plan rengi|Warna latar
text|Text color|لون النص|Color del texto|Cor do texto|Couleur du texte|Yazı rengi|Warna teks
size|Interface size|حجم الواجهة|Tamaño de la interfaz|Tamanho da interface|Taille de l'interface|Arayüz boyutu|Ukuran antarmuka
compact|Compact|صغير|Compacto|Compacto|Compacte|Küçük|Kecil
normal|Normal|عادي|Normal|Normal|Normale|Normal|Normal
large|Large|كبير|Grande|Grande|Grande|Büyük|Besar
language|Language|اللغة|Idioma|Idioma|Langue|Dil|Bahasa
auto|Automatic|تلقائي|Automático|Automático|Automatique|Otomatik|Otomatis
experience|Experience|الاستخدام|Experiencia|Experiência|Expérience|Deneyim|Pengalaman
sound|Sounds|الأصوات|Sonidos|Sons|Sons|Sesler|Suara
volume|Volume|مستوى الصوت|Volumen|Volume|Volume|Ses düzeyi|Volume
haptics|Vibration|الاهتزاز|Vibración|Vibração|Vibration|Titreşim|Getaran
floating|Floating buttons|الأزرار العائمة|Botones flotantes|Botões flutuantes|Boutons flottants|Yüzen düğmeler|Tombol melayang
floatingText|Turn any button or toggle into a small button on the screen|حوّل أي زر أو مفتاح إلى زر صغير على الشاشة|Convierte cualquier botón en uno pequeño en la pantalla|Transforme qualquer botão em um pequeno na tela|Transformez n'importe quel bouton en petit bouton à l'écran|Herhangi bir düğmeyi ekranda küçük bir düğmeye dönüştür|Ubah tombol apa pun menjadi tombol kecil di layar
stealth|Stealth mode|وضع التخفي|Modo discreto|Modo discreto|Mode discret|Gizli mod|Mode senyap
stealthText|Nothing stays on screen while the window is hidden|لا يبقى شيء على الشاشة والنافذة مخفية|Nada queda en pantalla con la ventana oculta|Nada fica na tela com a janela oculta|Rien ne reste à l'écran quand la fenêtre est masquée|Pencere gizliyken ekranda hiçbir şey kalmaz|Tidak ada yang tersisa di layar saat jendela disembunyikan
key|Show or hide window|إظهار النافذة أو إخفاؤها|Mostrar u ocultar ventana|Mostrar ou ocultar janela|Afficher ou masquer la fenêtre|Pencereyi göster veya gizle|Tampilkan atau sembunyikan jendela
keyKept|Pick another key instead. The window needs one to come back.|اختر زرًا آخر بدلًا منه. النافذة تحتاج زرًا لتعود.|Elige otra tecla. La ventana necesita una para volver.|Escolha outra tecla. A janela precisa de uma para voltar.|Choisissez une autre touche. La fenêtre en a besoin pour revenir.|Başka bir tuş seç. Pencerenin geri gelmesi için gerekli.|Pilih tombol lain. Jendela membutuhkannya untuk kembali.
resetSettings|Reset all settings|إرجاع كل الإعدادات|Restablecer ajustes|Redefinir configurações|Réinitialiser les paramètres|Tüm ayarları sıfırla|Atur ulang pengaturan
profiles|Settings profiles|ملفات الإعدادات|Perfiles de ajustes|Perfis de ajustes|Profils de réglages|Ayar profilleri|Profil pengaturan
profile|Active profile|الملف النشط|Perfil activo|Perfil ativo|Profil actif|Etkin profil|Profil aktif
create|New profile|ملف جديد|Nuevo perfil|Novo perfil|Nouveau profil|Yeni profil|Profil baru
rename|Rename|إعادة تسمية|Renombrar|Renomear|Renommer|Yeniden adlandır|Ganti nama
delete|Delete|حذف|Eliminar|Excluir|Supprimer|Sil|Hapus
autoSave|Save automatically|حفظ تلقائي|Guardar automáticamente|Salvar automaticamente|Enregistrer automatiquement|Otomatik kaydet|Simpan otomatis
save|Save now|حفظ الآن|Guardar ahora|Salvar agora|Enregistrer|Şimdi kaydet|Simpan sekarang
export|Copy settings|نسخ الإعدادات|Copiar ajustes|Copiar ajustes|Copier les réglages|Ayarları kopyala|Salin pengaturan
import|Paste settings|لصق الإعدادات|Pegar ajustes|Colar ajustes|Coller des réglages|Ayarları yapıştır|Tempel pengaturan
importText|Paste the text you copied earlier.|الصق النص الذي نسخته من قبل.|Pega el texto que copiaste antes.|Cole o texto que você copiou.|Collez le texte copié auparavant.|Daha önce kopyaladığın metni yapıştır.|Tempel teks yang tadi disalin.
imported|Settings applied|تم تطبيق الإعدادات|Ajustes aplicados|Configurações aplicadas|Paramètres appliqués|Ayarlar uygulandı|Pengaturan diterapkan
deleted|Deleted|تم الحذف|Eliminado|Excluído|Supprimé|Silindi|Dihapus
restored|Settings are back to default|رجعت الإعدادات للافتراضي|Ajustes restablecidos|Configurações redefinidas|Paramètres réinitialisés|Ayarlar varsayılana döndü|Pengaturan kembali ke awal
invalid|That text is not valid|النص غير صالح|Ese texto no es válido|Esse texto não é válido|Ce texte n'est pas valide|Bu metin geçerli değil|Teks tidak valid
foreign|That text belongs to a different window|هذا النص يخص نافذة أخرى|Ese texto es de otra ventana|Esse texto é de outra janela|Ce texte vient d'une autre fenêtre|Bu metin başka bir pencereye ait|Teks itu milik jendela lain
taken|That name is already used|الاسم مستخدم بالفعل|Ese nombre ya existe|Esse nome já existe|Ce nom existe déjà|Bu ad zaten var|Nama itu sudah dipakai
nameless|Write a name first|اكتب اسمًا أولًا|Escribe un nombre|Escreva um nome|Écrivez un nom|Önce bir ad yaz|Tulis nama dulu
full|The limit is 20. Delete one first|الحد 20. احذف واحدًا أولًا|El límite es 20. Elimina uno primero|O limite é 20. Exclua um primeiro|La limite est de 20. Supprimez-en un|Sınır 20. Önce birini sil|Batasnya 20. Hapus satu dulu
saved|All changes saved|كل التغييرات محفوظة|Cambios guardados|Alterações salvas|Modifications enregistrées|Tüm değişiklikler kaydedildi|Semua perubahan tersimpan
session|Kept until you leave the game|محفوظة حتى تخرج من اللعبة|Se guarda hasta que salgas del juego|Mantido até você sair do jogo|Conservé jusqu'à la fin de la partie|Oyundan çıkana kadar saklanır|Disimpan sampai kamu keluar
unsaved|Changes not saved yet|تغييرات غير محفوظة بعد|Cambios sin guardar|Alterações não salvas|Modifications non enregistrées|Kaydedilmemiş değişiklikler|Perubahan belum disimpan
failed|Could not write the settings file|تعذر كتابة ملف الإعدادات|No se pudo escribir el archivo|Não foi possível gravar o arquivo|Impossible d'écrire le fichier|Ayar dosyası yazılamadı|Gagal menulis berkas
access|Access|المفتاح|Acceso|Acesso|Accès|Erişim|Akses
accessLeft|Time left: %s|الوقت المتبقي: %s|Tiempo restante: %s|Tempo restante: %s|Temps restant : %s|Kalan süre: %s|Sisa waktu: %s
accessForever|Never expires|بلا انتهاء|No caduca|Não expira|N'expire jamais|Süresiz|Tanpa batas waktu
forget|Forget this key|نسيان هذا المفتاح|Olvidar esta clave|Esquecer esta chave|Oublier cette clé|Bu anahtarı unut|Lupakan kunci ini
ending|Your key ends in %s|ينتهي مفتاحك بعد %s|Tu clave caduca en %s|Sua chave expira em %s|Votre clé expire dans %s|Anahtarın %s sonra bitiyor|Kuncimu berakhir dalam %s
unlock|Enter your key|أدخل مفتاحك|Introduce tu clave|Insira sua chave|Saisissez votre clé|Anahtarını gir|Masukkan kuncimu
unlockText|One key opens everything.|مفتاح واحد يفتح كل شيء.|Una clave lo abre todo.|Uma chave abre tudo.|Une clé ouvre tout.|Tek anahtar her şeyi açar.|Satu kunci membuka semuanya.
keyHint|Paste your key here|الصق المفتاح هنا|Pega tu clave aquí|Cole sua chave aqui|Collez votre clé ici|Anahtarını buraya yapıştır|Tempel kuncimu di sini
continue|Continue|متابعة|Continuar|Continuar|Continuer|Devam et|Lanjut
getKey|Get a key|احصل على مفتاح|Obtener clave|Obter chave|Obtenir une clé|Anahtar al|Dapatkan kunci
checking|Checking|جارٍ التحقق|Comprobando|Verificando|Vérification|Kontrol ediliyor|Memeriksa
wrong|That key did not work|هذا المفتاح لا يعمل|Esa clave no funciona|Essa chave não funciona|Cette clé ne fonctionne pas|Bu anahtar çalışmadı|Kunci itu tidak berfungsi
unchecked|The key could not be checked. Try again|تعذر التحقق من المفتاح. حاول مرة أخرى|No se pudo comprobar la clave. Inténtalo de nuevo|Não foi possível verificar a chave. Tente de novo|Impossible de vérifier la clé. Réessayez|Anahtar kontrol edilemedi. Tekrar dene|Kunci tidak bisa diperiksa. Coba lagi
wait|Too many tries. Wait %s|محاولات كثيرة. انتظر %s|Demasiados intentos. Espera %s|Muitas tentativas. Aguarde %s|Trop d'essais. Attendez %s|Çok fazla deneme. %s bekle|Terlalu banyak percobaan. Tunggu %s
welcome|Welcome|أهلًا بك|Bienvenido|Bem-vindo|Bienvenue|Hoş geldin|Selamat datang
expired|Your key has expired|انتهت صلاحية مفتاحك|Tu clave ha caducado|Sua chave expirou|Votre clé a expiré|Anahtarının süresi doldu|Kuncimu sudah berakhir
holds|Hold|استمرار|Mantener|Segurar|Maintenir|Basılı tut|Tahan
toggles|Toggle|تبديل|Alternar|Alternar|Basculer|Aç/kapat|Alih
clash|Also used by %s|مستخدم أيضًا في %s|También lo usa %s|Também usado por %s|Aussi utilisé par %s|%s de bunu kullanıyor|Juga dipakai %s
low|The lowest is %s|أقل قيمة %s|El mínimo es %s|O mínimo é %s|Le minimum est %s|En az %s|Paling kecil %s
high|The highest is %s|أعلى قيمة %s|El máximo es %s|O máximo é %s|Le maximum est %s|En çok %s|Paling besar %s
digits|Write a number|اكتب رقمًا|Escribe un número|Escreva um número|Écrivez un nombre|Bir sayı yaz|Tulis angka
days|%dd %dh|%d يوم %d س|%d d %d h|%d d %d h|%d j %d h|%dg %ds|%dh %dj
hours|%dh %dm|%d س %d د|%d h %d min|%d h %d min|%d h %d min|%ds %ddk|%dj %dm
minutes|%dm %ds|%d د %d ث|%d min %d s|%d min %d s|%d min %d s|%ddk %dsn|%dm %dd
seconds|%ds|%d ث|%d s|%d s|%d s|%dsn|%dd
name|Name|الاسم|Nombre|Nome|Nom|Ad|Nama
copyText|Select the text below and copy it|حدد النص وانسخه|Selecciona el texto y cópialo|Selecione o texto e copie|Sélectionnez le texte et copiez-le|Metni seç ve kopyala|Pilih teks lalu salin
copied|Copied|تم النسخ|Copiado|Copiado|Copié|Kopyalandı|Tersalin
]],
		"[^\n]+"
	)
do
	local row = string.split(line, "|")
	STRINGS[table.remove(row, 1) :: string] = row
end

local COMMON = string.split("id desc tip icon needs save run float hidden locked callback", " ")
local ALLOWED: any = {
	button = "key confirm kind",
	toggle = "default key",
	slider = "min max default step suffix format live range",
	input = "placeholder default numeric min max length lines secret enter clear live check",
	dropdown = "items default multi none format image",
	segmented = "items default format",
	progress = "default format",
	players = "multi me team filter format",
	keybind = "default mode changed",
	color = "default alpha live",
	label = "rich",
	note = "kind",
	custom = "name height",
	window = "name save hidden size key gamepad pill modal animate scale font theme strings language direction settings closable confirmClose user toasts floating sound volume sounds pass closed expired",
	unlock = "check keys hashes exact pattern link links note reason remember attempts cooldown pill name theme strings language sound scale",
}
for kind, names in ALLOWED do
	ALLOWED[kind] = string.split(names, " ")
end

local HELD = {
	{ "Ctrl", KEY.LeftControl, KEY.RightControl },
	{ "Shift", KEY.LeftShift, KEY.RightShift },
	{ "Alt", KEY.LeftAlt, KEY.RightAlt },
}
local MODIFIERS = {}
for _, modifier in HELD do
	MODIFIERS[modifier[2].Name], MODIFIERS[modifier[3].Name] = true, true
end
local KEY_NAMES = {
	RightControl = "Right Ctrl",
	LeftControl = "Left Ctrl",
	RightShift = "Right Shift",
	LeftShift = "Left Shift",
	RightAlt = "Right Alt",
	LeftAlt = "Left Alt",
	Return = "Enter",
	BackSlash = "\\",
	Backquote = "`",
	PageUp = "Page Up",
	PageDown = "Page Down",
	CapsLock = "Caps Lock",
	MouseButton2 = "Mouse 2",
	MouseButton3 = "Mouse 3",
	ButtonR3 = "R3",
	ButtonL3 = "L3",
	ButtonR1 = "R1",
	ButtonL1 = "L1",
	ButtonR2 = "R2",
	ButtonL2 = "L2",
	ButtonA = "A",
	ButtonB = "B",
	ButtonX = "X",
	ButtonY = "Y",
	DPadUp = "D-pad ↑",
	DPadDown = "D-pad ↓",
	DPadLeft = "D-pad ←",
	DPadRight = "D-pad →",
}

local customs = {}
local sessions = {}
local registry = shared.UIRegistry
if type(registry) ~= "table" or registry.version ~= 3 then
	registry = { version = 3, order = 1000, close = {} }
	shared.UIRegistry = registry
end
local windows = {}

local function fire(callback, ...)
	if type(callback) == "function" then
		task.spawn(callback, ...)
	end
end

local function watch(object, property, callback)
	return object:GetPropertyChangedSignal(property):Connect(callback)
end

local function await(begin)
	local thread = coroutine.running()
	local answered, waiting, result = false, false, nil
	begin(function(value)
		if answered then return end
		answered, result = true, value
		if waiting then
			task.spawn(thread, value)
		end
	end)

	if answered then return result end
	waiting = true
	return coroutine.yield()
end

local function merge(base, extra)
	for key, value in extra or {} do
		base[key] = value
	end
	return base
end

local function drop(list, item)
	local index = table.find(list, item)
	if index then
		table.remove(list, index)
	end
	return index ~= nil
end

local function copy(value)
	return type(value) == "table" and table.clone(value) or value
end

local function same(a, b)
	if type(a) ~= "table" or type(b) ~= "table" then return a == b end
	for key, value in a do
		if not same(value, b[key]) then return false end
	end
	for key in b do
		if a[key] == nil then return false end
	end
	return true
end

local function finite(value, fallback)
	value = tonumber(value)
	return value and value == value and math.abs(value) ~= math.huge and value or fallback
end

local function trim(text)
	return (string.match(tostring(text or ""), "^%s*(.-)%s*$"))
end

local function clip(text, limit)
	local over = utf8.len(text) and utf8.offset(text, limit + 1)
	return over and string.sub(text, 1, over - 1) or text
end

local function caller()
	local level = 3
	while true do
		local source, line = debug.info(level, "sl")
		if not source then
			return ""
		elseif source ~= HERE and source ~= "[C]" then
			return ` ({source}:{line})`
		end
		level += 1
	end
end

local function complain(message)
	warn(`UI: {message}{caller()}`)
end

local function distance(a, b)
	local row = {}
	row[0] = 0
	for column = 1, #b do
		row[column] = column
	end
	for line = 1, #a do
		local corner = row[0]
		row[0] = line
		for column = 1, #b do
			local cost = string.byte(a, line) == string.byte(b, column) and corner or corner + 1
			corner = row[column]
			row[column] = math.min(cost, corner + 1, row[column - 1] + 1)
		end
	end

	return row[#b]
end

local function closest(word, list)
	local best, score = nil, 3
	for _, other in list do
		local far = distance(string.lower(word), string.lower(other))
		if far < score then
			best, score = other, far
		end
	end

	return best
end

local function inspect(kind, options, shared)
	for name in options do
		if not table.find(ALLOWED[kind], name) and not (shared and table.find(COMMON, name)) then
			local known = merge(table.clone(ALLOWED[kind]), {})
			for _, other in shared and COMMON or {} do
				table.insert(known, other)
			end
			local near = closest(tostring(name), known)
			complain(`Unknown option "{name}" for {kind}.` .. (near and ` Did you mean "{near}"?` or ""))
		end
	end

	return options
end

local function gather(kind, names, ...)
	local args = table.pack(...)
	local options = {}
	local first = args[1]
	if args.n == 1 and type(first) == "table" and (names[1] ~= "items" or first.items ~= nil) then
		return inspect(kind, table.clone(first), true)
	end
	local slot = 1
	for index = 1, args.n do
		local value = args[index]
		local name = names[slot]
		if type(value) == "function" then
			options.callback = value
			slot = #names + 1
		elseif type(value) == "table" and (name == nil or name == "callback") then
			merge(options, value)
			break
		elseif name then
			options[name] = value
			slot += 1
		end
	end

	return inspect(kind, options, true)
end

local function blanks(text)
	local list = {}
	for blank in string.gmatch(text, "%%[%d%.]*%a") do
		table.insert(list, blank)
	end
	return table.concat(list)
end

local FOLDS = {}
do
	local function pair(from, to)
		FOLDS[utf8.char(from)] = to and utf8.char(to) or ""
	end

	for code = 0xC0, 0xDE do
		if code ~= 0xD7 then
			pair(code, code + 32)
		end
	end

	for code = 0x391, 0x3A9 do
		pair(code, code + 32)
	end
	for code = 0x410, 0x42F do
		pair(code, code + 32)
	end
	for code = 0x400, 0x40F do
		pair(code, code + 80)
	end
	for code = 0x64B, 0x652 do
		pair(code, nil)
	end
	pair(0x640, nil)
	pair(0x622, 0x627)
	pair(0x623, 0x627)
	pair(0x625, 0x627)
	pair(0x629, 0x647)
	pair(0x649, 0x64A)
	pair(0x624, 0x648)
	pair(0x626, 0x64A)
	pair(0x130, 0x69)
	pair(0x11E, 0x11F)
	pair(0x15E, 0x15F)
end

local function fold(text)
	text = string.lower(text)
	if string.find(text, "[\128-\255]") then
		text = string.gsub(text, "[\194-\244][\128-\191]*", FOLDS)
	end
	return text
end

local function arabic(text)
	return string.find(text, "[\216-\219][\128-\191]") ~= nil
end

local DIGITS = {}
for digit = 0, 9 do
	DIGITS[utf8.char(0x660 + digit)] = tostring(digit)
	DIGITS[utf8.char(0x6F0 + digit)] = tostring(digit)
end
DIGITS[utf8.char(0x66B)] = "."
DIGITS[utf8.char(0x66C)] = ","
DIGITS[utf8.char(0x2212)] = "-"
DIGITS[utf8.char(0xA0)] = ""

local function parse(text)
	text = string.gsub(tostring(text), "[\194-\244][\128-\191]*", DIGITS)
	text = string.gsub(text, "%s", "")
	local sign, body = string.match(text, "^([%-+]?)([%d.,]*)")
	if not body or not string.find(body, "%d") then return nil end
	local comma, dot = select(2, string.gsub(body, ",", "")), select(2, string.gsub(body, "%.", ""))
	if comma > 0 and dot > 0 then
		local last = string.match(body, "([.,])[^.,]*$")
		body = string.gsub(body, last == "." and "," or "%.", "")
		body = string.gsub(body, ",", ".")
	elseif comma > 1 or comma == 1 and string.match(body, "^[1-9]%d?%d?,%d%d%d$") then
		body = string.gsub(body, ",", "")
	elseif dot > 1 then
		body = string.gsub(body, "%.", "")
	else
		body = string.gsub(body, ",", ".")
	end

	local value = finite(body)
	return value and (sign == "-" and -value or value) or nil
end

local function guard(callback, fallback)
	return function(item)
		local ok, result = pcall(callback, item)
		if ok and result ~= nil then return tostring(result) end
		return fallback and fallback(item) or ""
	end
end

local function grouped(value)
	local sign, whole, rest = string.match(tostring(value), "^(%-?)(%d+)(.*)$")
	if not whole or #whole < 4 or string.find(rest, "e", 1, true) then
		return tostring(value)
	end
	local text = string.gsub(string.reverse(whole), "(%d%d%d)", "%1,")
	return sign .. string.gsub(string.reverse(text), "^,", "") .. rest
end

local function roomy(text)
	return (utf8.len(text) or #text) * 8
end

local function initial(text)
	local over = utf8.offset(text, 2)
	return string.upper(over and string.sub(text, 1, over - 1) or text)
end

local function clock()
	return workspace:GetServerTimeNow()
end

local function isTouch()
	return UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

local function usingGamepad()
	return UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
end

local function isPress(input)
	local kind = input.UserInputType
	return input.UserInputState == Enum.UserInputState.Begin and (kind == INPUT.MouseButton1 or kind == INPUT.Touch)
end

local function flat(position)
	return vec(position.X, position.Y)
end

local function hex(color)
	return "#" .. string.upper(color:ToHex())
end

local function unhex(value)
	if typeof(value) == "Color3" then return value end
	local text = string.lower(trim(value))
	local r, g, b = string.match(text, "^rgba?%(%s*(%d+)[,%s]+(%d+)[,%s]+(%d+)")
	if r then
		return Color3.fromRGB(math.min(tonumber(r), 255), math.min(tonumber(g), 255), math.min(tonumber(b), 255))
	end
	local code = string.match(text, "^#?(%x+)$")
	if code and (#code == 3 or #code == 6) then
		return Color3.fromHex(#code == 3 and string.gsub(code, "%x", "%0%0") or code)
	end
	return nil
end

local function admit(key, value)
	if table.find(SEEDS, key) then
		local color = value ~= nil and unhex(value)
		return true, color and hex(color) or nil
	elseif type(DEFAULTS[key]) == "boolean" then
		return type(value) == "boolean", value
	elseif key == "volume" then
		value = finite(value)
		return value ~= nil, value and math.clamp(value, 0, 1)
	elseif key == "language" then
		return value == "auto" or table.find(LANGUAGES, value) ~= nil, value
	end

	local known = key == "size" and SIZES or key == "tile" and TILES or {}
	return value ~= nil and known[value] ~= nil, value
end

local function linear(value)
	return value <= 0.04045 and value / 12.92 or ((value + 0.055) / 1.055) ^ 2.4
end

local function luminance(color)
	return 0.2126 * linear(color.R) + 0.7152 * linear(color.G) + 0.0722 * linear(color.B)
end

local function contrast(a, b)
	local first, second = luminance(a), luminance(b)
	return (math.max(first, second) + 0.05) / (math.min(first, second) + 0.05)
end

local function legible(color, backs, target, goal)
	local function clear(candidate)
		for _, back in backs do
			if contrast(candidate, back) < target then return false end
		end
		return true
	end

	if clear(color) then return color end
	local low, high = 0, 1
	for _ = 1, 7 do
		local middle = (low + high) / 2
		if clear(color:Lerp(goal, middle)) then
			high = middle
		else
			low = middle
		end
	end

	return color:Lerp(goal, high)
end

local function ink(color)
	return contrast(WHITE, color) >= 3.2 and WHITE or color:Lerp(BLACK, 0.8)
end

local function palette(seed)
	local background = seed.background
	local dark = contrast(WHITE, background) > contrast(BLACK, background)
	local goal = dark and WHITE or BLACK
	local hue, tint = background:ToHSV()
	local glow = Color3.fromHSV(hue, math.min(tint, 0.4), 1)
	local depth = Color3.fromHSV(hue, tint > 0.01 and 0.45 or 0, 0.24)

	local function shift(light, deep)
		return background:Lerp(dark and glow or depth, dark and light or deep)
	end

	local surface = dark and shift(0.05, 0) or background:Lerp(WHITE, 0.8)
	local raised = shift(0.12, 0.1)
	if contrast(goal, raised) < 4.5 then
		raised = background:Lerp(dark and BLACK or WHITE, 0.14)
	end
	local backs = { surface, raised, background }
	local text = legible(seed.text, backs, 7, goal)
	local accent = legible(seed.accent, { surface }, 3, goal)
	local danger = legible(dark and Color3.fromRGB(242, 116, 108) or Color3.fromRGB(196, 46, 54), backs, 4.5, goal)
	local warning = legible(dark and Color3.fromRGB(238, 196, 98) or Color3.fromRGB(150, 98, 12), backs, 4.5, goal)
	local success = legible(dark and Color3.fromRGB(108, 208, 152) or Color3.fromRGB(24, 128, 82), backs, 4.5, goal)
	local colors = {
		bg = background,
		side = dark and background:Lerp(BLACK, 0.16) or shift(0, 0.035),
		surface = surface,
		raised = raised,
		line = shift(0.105, 0.09),
		track = shift(0.21, 0.215),
		edge = legible(shift(0.365, 0.43), { surface }, 3, goal),
		text = text,
		muted = legible(text:Lerp(surface, 0.42), backs, 4.5, goal),
		accent = accent,
		onAccent = ink(accent),
		link = legible(accent, backs, 4.5, goal),
		success = success,
		warning = warning,
		danger = danger,
		onDanger = ink(danger),
	}

	for key in colors do
		if typeof(seed[key]) == "Color3" and key ~= "accent" and key ~= "text" then
			colors[key] = seed[key]
		end
	end

	return colors
end

local function encode(value)
	local kind = typeof(value)
	if value == nil then
		return { ["$"] = "none" }
	elseif kind == "string" or kind == "boolean" or kind == "number" and finite(value) then
		return value
	elseif kind == "Color3" then
		return { ["$"] = "color", at = hex(value) }
	elseif kind == "EnumItem" then
		return { ["$"] = "enum", of = tostring(value.EnumType), at = value.Name }
	elseif kind == "Vector2" then
		return { ["$"] = "vector2", at = { value.X, value.Y } }
	elseif kind == "Vector3" then
		return { ["$"] = "vector3", at = { value.X, value.Y, value.Z } }
	elseif kind == "UDim2" then
		return { ["$"] = "udim2", at = { value.X.Scale, value.X.Offset, value.Y.Scale, value.Y.Offset } }
	elseif kind == "table" then
		local list = #value > 0
		local result = {}
		for key, item in value do
			local packed = encode(item)
			if packed ~= nil and (list and type(key) == "number" or not list) then
				result[list and key or tostring(key)] = packed
			end
		end

		return result
	end

	return nil
end

local DECODERS = {
	color = function(data)
		return unhex(data.at)
	end,
	enum = function(data)
		return Enum[string.gsub(data.of, "^Enum%.", "")][data.at]
	end,
	vector2 = function(data)
		return vec(table.unpack(data.at))
	end,
	vector3 = function(data)
		return Vector3.new(table.unpack(data.at))
	end,
	udim2 = function(data)
		return dim(table.unpack(data.at))
	end,
}

local function decode(value)
	if type(value) ~= "table" then return value end
	local decoder = DECODERS[value["$"]]
	if decoder then
		local ok, result = pcall(decoder, value)
		return ok and result or nil
	elseif value["$"] then
		return nil
	end

	local result = {}
	for key, item in value do
		result[key] = decode(item)
	end
	return result
end

local function readJson(text)
	if type(text) ~= "string" or text == "" then return nil end
	local ok, data = pcall(HttpService.JSONDecode, HttpService, text)
	return ok and type(data) == "table" and data or nil
end

local function chord(value: any): string?
	if typeof(value) == "EnumItem" then
		return value ~= KEY.None and value.Name or nil
	elseif type(value) ~= "string" or value == "" then
		return nil
	end

	local parts = string.split(value :: string, "+")
	local name = trim(table.remove(parts))
	local known = pcall(function()
		return KEY[name]
	end) or name == "MouseButton2" or name == "MouseButton3"
	if not known or name == "None" then return nil end
	local result = ""
	for _, modifier in HELD do
		for _, piece in parts do
			if string.lower(trim(piece)) == string.lower(modifier[1]) then
				result ..= modifier[1] .. "+"
				break
			end
		end
	end

	return result .. name
end

local function unchord(value)
	if not value or string.find(value, "+", 1, true) then return value end
	return string.find(value, "MouseButton", 1, true) and INPUT[value] or KEY[value]
end

local function keyName(value)
	if not value then return nil end
	local prefix, name = string.match(value, "^(.-)([^+]+)$")
	local label = KEY_NAMES[name]
	if not label then
		local ok, typed = pcall(function()
			return UserInputService:GetStringForKeyCode(KEY[name])
		end)

		label = ok and typed ~= "" and string.upper(typed) or name
	end

	return string.gsub(prefix, "%+", " + ") .. label
end

local function crisp()
	local ok, level = pcall(function()
		return UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
	end)

	return not ok or level == 0 or level > 3
end

local Core = {}
Core.__index = Core

function Core.start(class, title, options, prefs)
	local theme = options.theme
	if type(theme) == "string" then
		if THEMES[theme] then
			prefs.theme = theme
		else
			complain(`Unknown theme "{theme}"`)
		end
	end

	if type(options.sound) == "boolean" then
		prefs.sound = options.sound
	end
	prefs.volume = math.clamp(finite(options.volume, prefs.volume), 0, 1)

	local cues = table.clone(CUES)
	for name, value in options.sounds or {} do
		local known = cues[name] or cue(0.3, 1)
		if value == false then
			cues[name] = nil
		elseif type(value) == "string" then
			cues[name] = { id = value, volume = known.volume, notes = { 1 } }
		elseif type(value) == "table" then
			cues[name] =
				{ id = value.id or known.id, volume = value.volume or known.volume, notes = value.notes or { 1 } }
		end
	end

	local family = options.font or FAMILY
	registry.order += 3
	local self = setmetatable({
		name = tostring(options.name or title),
		title = title,
		prefs = prefs,
		custom = type(theme) == "table" and theme or nil,
		cues = cues,
		words = options.strings or {},
		language = options.language,
		faces = {
			regular = Font.new(family),
			medium = Font.new(family, Enum.FontWeight.Medium),
			bold = Font.new(family, Enum.FontWeight.Bold),
			icon = Font.new(GLYPHS),
			solid = Font.new(GLYPHS, Enum.FontWeight.Bold),
		},
		allowMotion = options.animate ~= false,
		baseScale = finite(options.scale, GuiService.ViewportDisplaySize == Enum.DisplaySize.Large and 1.35 or 1),
		scale = 1,
		rtl = false,
		glyphs = true,
		raw = {},
		rows = {},
		painted = {},
		flows = {},
		running = {},
		lifted = {},
		shaking = {},
		voices = {},
		trash = {},
		queue = {},
		designs = {},
	}, class)
	self:sense()
	self:speak()
	self:retime()
	self.colors = palette(self:seed())
	self:follow(GuiService, "ReducedMotionEnabled", function()
		self:retime()
	end)

	self:connect(UserInputService.InputBegan, function(input)
		self.pressing = isPress(input) and input or self.pressing
	end)

	self:connect(UserInputService.InputEnded, function(input)
		if self.pressing and input.UserInputType == self.pressing.UserInputType then
			self.pressing = nil
		end
	end)

	self.screen = self:track(self:new("ScreenGui", nil, {
		Name = HttpService:GenerateGUID(false),
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = registry.order,
	}))
	self.selector = self:track(self:plain(nil, { Size = part(1, 1) }))
	self:corner(self.selector, 8)
	self:stroke(self.selector, { Color = "accent", Thickness = 2 })
	return self
end

function Core:sense()
	self.touch = UserInputService.TouchEnabled
	local room = TEXT_ROOM[GuiService.PreferredTextSize.Name] or 0
	self.row = (self.touch and 52 or 44) + room
	self.item = (self.touch and 44 or 36) + room
end

function Core:speak(content)
	local wanted = self.prefs.language ~= "auto" and self.prefs.language or self.language
	if not table.find(LANGUAGES, wanted) then
		local locale = string.sub(LocalizationService.RobloxLocaleId, 1, 2)
		local natural = if content then "ar" elseif locale == "ar" then "en" else locale
		wanted = if WORDS[locale] then locale elseif table.find(LANGUAGES, natural) then natural else "en"
	end

	local index, words = table.find(LANGUAGES, wanted) :: number, WORDS[wanted] or {}
	local strings: any = {}
	for key, row in STRINGS do
		strings[key] = self.words[key] or words[row[1]] or row[index] or row[1]
	end
	self.strings, self.dictionary = strings, words
	return LEFTWARD[wanted] == true
end

function Core:say(text: any): any
	return text ~= nil and self.dictionary[text] or text
end

function Core:duration(seconds)
	seconds = math.max(math.ceil(seconds), 0)
	local strings = self.strings
	local days, hours, minutes = seconds // 86400, seconds // 3600 % 24, seconds // 60 % 60
	if days > 0 then
		return string.format(strings.days, days, hours)
	elseif hours > 0 then
		return string.format(strings.hours, hours, minutes)
	elseif minutes > 0 then
		return string.format(strings.minutes, minutes, seconds % 60)
	end

	return string.format(strings.seconds, seconds)
end

function Core:design(name)
	for _, item in self.designs do
		if item.name == name then
			return { background = unhex(item.background), accent = unhex(item.accent), text = unhex(item.text) }
		end
	end

	return THEMES[name]
end

function Core:base()
	return merge(table.clone(THEMES.dark), self.custom or self:design(self.prefs.theme))
end

function Core:seed()
	local seed = self:base()
	for _, key in SEEDS do
		seed[key] = self.prefs[key] and unhex(self.prefs[key]) or seed[key]
	end
	return seed
end

function Core:absorb(saved)
	local prefs = self.prefs
	self.designs = {}
	for _, item in type(saved.themes) == "table" and saved.themes or {} do
		if
			type(item) == "table"
			and type(item.name) == "string"
			and unhex(item.background)
			and unhex(item.accent)
			and unhex(item.text)
		then
			table.insert(self.designs, item)
		end
	end

	if self:design(saved.theme) then
		prefs.theme, self.custom = saved.theme, nil
	end
	for _, key in SEEDS do
		prefs[key] = select(2, admit(key, saved[key]))
	end
	for key in DEFAULTS do
		local ok, value = admit(key, saved[key])
		if ok then
			prefs[key] = value
		end
	end
end

function Core:retime()
	self.animate = self.allowMotion and not GuiService.ReducedMotionEnabled
end

function Core:awake()
	return true
end

function Core:track(item)
	table.insert(self.trash, item)
	return item
end

function Core:connect(signal, callback)
	return self:track(signal:Connect(callback))
end

function Core:follow(object, property, callback)
	return self:connect(object:GetPropertyChangedSignal(property), callback)
end

function Core:followKeyboard(callback)
	self:follow(UserInputService, "OnScreenKeyboardVisible", callback)
	self:follow(UserInputService, "OnScreenKeyboardPosition", callback)
end

function Core:px(value)
	if self.scale == 1 or value % 1 ~= 0 then return math.round(value * self.scale) end
	return value + 2 * math.round((value * self.scale - value) / 2)
end

function Core:fit(object, property, value)
	if self.scale == 1 and not self.rtl or self.raw[object] then return value end
	local kind = typeof(value)
	if kind == "UDim2" then
		local x, y = value.X, value.Y
		local scale, offset = x.Scale, self:px(x.Offset)
		if self.rtl and property == "Position" then
			scale, offset = 1 - scale, -offset
		end
		return dim(scale, offset, y.Scale, self:px(y.Offset))
	elseif kind == "UDim" then
		return UDim.new(value.Scale, self:px(value.Offset))
	elseif property == "TextSize" then
		return math.round(value * self.scale)
	elseif property == "TextXAlignment" and self.rtl then
		return value == LEFT and RIGHT or value == RIGHT and LEFT or value
	end

	return value
end

function Core:new(class, parent, props)
	local object = Instance.new(class)
	local tokens
	props = props or {}
	if object:IsA("GuiObject") then
		object.BorderSizePixel = 0
		if props.Raw then
			self.raw[object] = true
		elseif self.rtl then
			local anchor = props.AnchorPoint or Vector2.zero
			object.AnchorPoint = vec(1 - anchor.X, anchor.Y)
			object.Position = part(1, 0)
		end
	end

	for property, value in props do
		if property == "Raw" or property == "Corner" or property == "AnchorPoint" and self.rtl and not props.Raw then
			continue
		elseif property == "Face" then
			object.FontFace = self.faces[value]
		elseif type(value) == "string" and self.colors[value] and string.find(property, "Color", 1, true) then
			tokens = tokens or {}
			tokens[property] = value
			object[property] = self.colors[value]
		elseif property == "LayoutOrder" and self.rows[parent] then
			object.LayoutOrder = -value
		else
			object[property] = self:fit(object, property, value)
		end
	end
	self.painted[object] = tokens
	if props.Corner then
		self:corner(object, props.Corner)
	end
	object.Parent = parent
	return object
end

function Core:halt(object, property)
	local flows = self.flows[object]
	local flow = flows and flows[property]
	if flow then
		flow.dead = true
		flows[property] = nil
		if next(flows) == nil then
			self.flows[object] = nil
		end
	end
end

function Core:set(object, goal)
	for property, value in goal do
		self:halt(object, property)
		object[property] = self:fit(object, property, value)
	end
end

function Core:tween(object, goal, motion, done)
	if not motion or not self:awake(object) then
		self:set(object, goal)
		fire(done)
		return
	end

	local spec = MOTION[motion]
	for property, value in goal do
		value = self:fit(object, property, value)
		self:halt(object, property)
		if object[property] == value then
			continue
		elseif not self.animate and not FADES[property] then
			object[property] = value
			continue
		end

		local flow = {
			object = object,
			property = property,
			from = object[property],
			goal = value,
			at = 0,
			time = self.animate and spec[1] or 0.12,
			ease = spec[2],
			done = done,
		}
		done = nil
		self.flows[object] = self.flows[object] or {}
		self.flows[object][property] = flow
		table.insert(self.running, flow)
	end
	fire(done)
	if not self.beat and #self.running > 0 then
		self.beat = RunService.PreRender:Connect(function(delta)
			self:advance(math.min(delta, 0.05))
		end)
	end
end

function Core:advance(delta)
	local running = self.running
	local finished = {}
	local count = #running
	for index = count, 1, -1 do
		local flow = running[index]
		if not flow.dead then
			flow.at += delta
			local alpha = math.min(flow.at / flow.time, 1)
			if alpha >= 1 then
				self:halt(flow.object, flow.property)
				flow.object[flow.property] = flow.goal
				if flow.done then
					table.insert(finished, flow.done)
				end
			else
				alpha = flow.ease(alpha)
				local from, goal = flow.from, flow.goal
				flow.object[flow.property] = type(from) == "number" and from + (goal - from) * alpha
					or from:Lerp(goal, alpha)
			end
		end

		if flow.dead then
			running[index] = running[#running]
			running[#running] = nil
		end
	end

	for _, done in finished do
		fire(done)
	end
	if #running == 0 and self.beat then
		self.beat:Disconnect()
		self.beat = nil
	end
end

function Core:paint(object, property, token, motion)
	local tokens = self.painted[object]
	if not tokens then
		tokens = {}
		self.painted[object] = tokens
	end

	if tokens[property] ~= token then
		tokens[property] = token
		self:tween(object, { [property] = self.colors[token] }, motion)
	end
end

function Core:near()
	return true
end

function Core:recolor(motion)
	local before = self.colors
	local colors = palette(self:seed())
	local changed, any = {}, false
	for key, color in colors do
		if before[key] ~= color then
			changed[key], any = true, true
		end
	end
	self.colors = colors
	if not any then return end
	local budget = 60
	for object, tokens in self.painted do
		local goal
		for property, token in tokens do
			if changed[token] then
				goal = goal or {}
				goal[property] = colors[token]
			end
		end

		if goal then
			local smooth = motion and budget > 0 and self:near(object)
			budget -= smooth and 1 or 0
			self:tween(object, goal, smooth and motion or nil)
		end
	end
end

function Core:forget(object)
	self.painted[object] = nil
	self.shaking[object] = nil
	self.raw[object] = nil
	self.rows[object] = nil
	for _, flow in self.flows[object] or {} do
		flow.dead = true
	end
	self.flows[object] = nil
end

function Core:discard(object)
	self:forget(object)
	for _, child in object:GetDescendants() do
		self:forget(child)
	end
	object:Destroy()
end

function Core:plain(parent, props)
	return self:new("Frame", parent, merge({ BackgroundTransparency = 1 }, props))
end

function Core:corner(object, radius)
	return self:new("UICorner", object, { CornerRadius = UDim.new(0, radius) })
end

function Core:stroke(object, props)
	return self:new("UIStroke", object, merge({ Color = "line", ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, props))
end

function Core:stack(object, gap, direction)
	if direction == HORIZONTAL and self.rtl then
		self.rows[object] = true
	end
	return self:new("UIListLayout", object, {
		Padding = UDim.new(0, gap),
		FillDirection = direction or Enum.FillDirection.Vertical,
		HorizontalAlignment = self.rtl and Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
end

function Core:pad(object, top, right, bottom, left)
	right = right or top
	left = left or right
	return self:new("UIPadding", object, {
		PaddingTop = UDim.new(0, top),
		PaddingRight = UDim.new(0, self.rtl and left or right),
		PaddingBottom = UDim.new(0, bottom or top),
		PaddingLeft = UDim.new(0, self.rtl and right or left),
	})
end

function Core:shadow(object, depth)
	for _, layer in { { depth * 1.6, depth * 0.45, 0.72 }, { depth * 0.3, depth * 0.08, 0.8 } } do
		self:new("UIShadow", object, {
			BlurRadius = UDim.new(0, layer[1]),
			Offset = px(0, layer[2]),
			Color = BLACK,
			Transparency = layer[3],
		})
	end
end

function Core:text(parent, text, props)
	local fixed = props and (props.AutoLocalize == false or props.Face == "icon" or props.Face == "solid")
	return self:new(
		"TextLabel",
		parent,
		merge({
			BackgroundTransparency = 1,
			Text = fixed and text or self:say(text),
			Face = "regular",
			TextSize = 15,
			TextColor3 = "text",
			TextXAlignment = LEFT,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Size = part(1, 1),
		}, props)
	)
end

function Core:prose(parent, text, props)
	return self:text(
		parent,
		text,
		merge({
			Size = part(1, 0),
			AutomaticSize = GROW,
			TextWrapped = true,
			TextTruncate = Enum.TextTruncate.None,
			TextYAlignment = TOP,
			TextColor3 = "muted",
		}, props)
	)
end

function Core:glyph(name)
	return self.glyphs and name or PLAIN[name] or ""
end

function Core:icon(parent, name, size, props)
	if self.rtl then
		name = name == "chevron-small-right" and "chevron-small-left" or name
	end
	local icon = self:text(
		parent,
		self:glyph(name),
		merge({
			AnchorPoint = MIDDLE,
			Position = part(0.5, 0.5),
			Size = px(size, size),
			Face = self.glyphs and "icon" or "medium",
			TextSize = size,
			TextColor3 = "muted",
			TextXAlignment = CENTER,
			TextTruncate = Enum.TextTruncate.None,
		}, props)
	)

	if self.glyphs and not self.proven and #name > 3 then
		self.proven = true
		self:track(task.delay(2, function()
			if icon.Parent and icon.TextBounds.X > icon.TextSize * 2.2 then
				self.glyphs = false
				self:rebuild()
			end
		end))
	end

	return icon
end

function Core:rebuild() end

function Core:emblem(parent, value, size, props)
	value = tostring(value)
	local picture = string.match(value, "^%a+://") and value
		or string.match(value, "^%d+$") and "rbxassetid://" .. value
	if not picture and HOST.asset and HOST.exists then
		local ok, found = pcall(function()
			return HOST.exists(value) and HOST.asset(value)
		end)

		picture = ok and found or nil
	end

	if not picture then
		return self:icon(parent, value, size, props), "TextColor3"
	end
	props = merge({ ImageColor3 = "muted" }, props)
	props.ImageColor3 = props.TextColor3 or props.ImageColor3
	props.TextColor3 = nil
	return self:new(
		"ImageLabel",
		parent,
		merge({
			AnchorPoint = MIDDLE,
			Position = part(0.5, 0.5),
			Size = px(size, size),
			BackgroundTransparency = 1,
			Image = picture,
		}, props)
	),
		"ImageColor3"
end

function Core:click(parent, props)
	return self:new(
		"TextButton",
		parent,
		merge({
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Face = "medium",
			TextSize = 15,
			TextColor3 = "text",
			TextTruncate = Enum.TextTruncate.AtEnd,
			SelectionImageObject = self.selector,
		}, props)
	)
end

function Core:tap(button, callback)
	button.Activated:Connect(function()
		if self.hushed == button then
			self.hushed = nil
			return
		end
		callback()
	end)
end

function Core:react(button, rest, over, down, allowed)
	local function level()
		return if type(rest) == "function" then rest() else rest
	end

	local shown = level()
	button.BackgroundTransparency = shown

	local function draw()
		local state = button.GuiState
		local wanted = level()
		if not allowed or allowed() then
			wanted = state == Enum.GuiState.Press and down
				or state == Enum.GuiState.Hover and not isTouch() and over
				or wanted
		end

		if wanted ~= shown then
			self:tween(button, { BackgroundTransparency = wanted }, wanted < shown and "quick" or "soft")
			shown = wanted
		end
	end

	watch(button, "GuiState", draw)
	return draw
end

function Core:button(parent, text, tone, props, callback)
	local solid = tone == "accent" or tone == "danger"
	local button = self:click(
		parent,
		merge({
			Text = self:say(text),
			BackgroundColor3 = solid and tone or "raised",
			BackgroundTransparency = 0,
			TextColor3 = tone == "accent" and "onAccent" or tone == "danger" and "onDanger" or "text",
		}, props)
	)
	self:corner(button, 8)
	self:pad(button, 0, 8)
	self:react(button, 0, 0.12, 0.26)
	self:tap(button, callback)
	return button
end

function Core:tool(parent, icon, tip, props, callback)
	local button = self:click(parent, merge({ Size = px(32, 32), BackgroundColor3 = "raised" }, props))
	self:corner(button, 8)
	local mark = self:icon(button, icon, 18)
	local draw = self:react(button, 1, 0.2, 0)
	self:tip(button, tip)
	self:tap(button, callback)
	return button, mark, draw
end

function Core:field(parent, props)
	local box = self:new(
		"TextBox",
		parent,
		merge({
			Text = "",
			ClearTextOnFocus = false,
			BackgroundColor3 = "raised",
			TextColor3 = "text",
			PlaceholderColor3 = "muted",
			Face = "regular",
			TextSize = 15,
			TextXAlignment = LEFT,
			ClipsDescendants = true,
			SelectionImageObject = self.selector,
		}, props)
	)
	self:corner(box, 8)
	self:pad(box, 0, 12)
	local ring = self:stroke(box, { Color = "accent", Thickness = 2, Transparency = 1 })
	box.Focused:Connect(function()
		self:tween(ring, { Transparency = 0 }, "quick")
	end)

	box.FocusLost:Connect(function()
		self:tween(ring, { Transparency = 1 }, "soft")
	end)

	return box, ring
end

function Core:scroller(parent, props, top, right, bottom, left)
	local across = props.ScrollingDirection == Enum.ScrollingDirection.X
	local scroll = self:new(
		"ScrollingFrame",
		parent,
		merge({
			BackgroundTransparency = 1,
			CanvasSize = dim(),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = "edge",
			ScrollBarImageTransparency = 1,
			VerticalScrollBarPosition = self.rtl and Enum.VerticalScrollBarPosition.Left
				or Enum.VerticalScrollBarPosition.Right,
		}, props)
	)

	local timer
	watch(scroll, "CanvasPosition", function()
		if timer then
			task.cancel(timer)
		else
			self:tween(scroll, { ScrollBarImageTransparency = 0 }, "quick")
		end
		timer = task.delay(1, function()
			timer = nil
			if scroll.Parent and not self.dead then
				self:tween(scroll, { ScrollBarImageTransparency = 1 }, "soft")
			end
		end)
	end)

	if not top then return scroll end

	local sheet = self:plain(scroll, {
		Position = px(left, top),
		Size = if across then dim(0, 0, 1, -top - bottom) else dim(1, -left - right, 0, 0),
		AutomaticSize = if across then WRAP else GROW,
	})

	local function stretch()
		local size = sheet.AbsoluteSize
		scroll.CanvasSize = if across
			then px(size.X + self:px(left + right), 0)
			else px(0, size.Y + self:px(top + bottom))
	end

	watch(sheet, "AbsoluteSize", stretch)
	stretch()
	return scroll, sheet
end

function Core:tip(object, text)
	local waiting

	local function stop()
		if waiting then
			task.cancel(waiting)
			waiting = nil
		end

		if self.tipped == object then
			self:hint(nil)
		end
	end

	local function start(finger)
		stop()
		local from = finger and flat(finger.Position)
		waiting = task.delay(0.5, function()
			waiting = nil
			local words = self:say(if type(text) == "function" then text() else text)
			local covered = self.asking and not object:IsDescendantOf(self.asking.shade)
			local moved = finger and (self.pressing ~= finger or (flat(finger.Position) - from).Magnitude > 8)
			if words and words ~= "" and object.Parent and not self.dead and not covered and not moved then
				self.hushed = finger and object or nil
				self:hint(object, words)
			end
		end)
	end

	object.MouseEnter:Connect(function()
		if not isTouch() then
			start()
		end
	end)

	object.MouseLeave:Connect(stop)
	object.InputBegan:Connect(function(input)
		if input.UserInputType == INPUT.Touch then
			start(input)
		elseif isPress(input) then
			stop()
		end
	end)

	object.InputEnded:Connect(function(input)
		if input.UserInputType == INPUT.Touch then
			if waiting then
				task.cancel(waiting)
				waiting = nil
			end
			task.delay(0.1, function()
				if self.hushed == object then
					self.hushed = nil
				end
			end)
		end
	end)

	object.Destroying:Connect(stop)
end

function Core:hint(object, text, seconds)
	if self.bubble then
		self:discard(self.bubble)
		self.bubble, self.tipped = nil, nil
	end

	if not object or not text then return end
	self.tipped = object
	local bubble = self:new("TextLabel", self.screen, {
		Raw = true,
		AutomaticSize = Enum.AutomaticSize.XY,
		Text = text,
		Face = "medium",
		TextSize = math.round(13 * self.scale),
		TextColor3 = "text",
		TextWrapped = true,
		BackgroundColor3 = "raised",
		TextTransparency = 1,
		BackgroundTransparency = 1,
		ZIndex = 60,
	})
	self.bubble = bubble
	self:new("UISizeConstraint", bubble, { MaxSize = vec(self:px(260), math.huge) })
	self:corner(bubble, 8)
	self:stroke(bubble)
	self:pad(bubble, 6, 10)

	local function place()
		local corner = object.AbsolutePosition - self.screen.AbsolutePosition
		local size, room = bubble.AbsoluteSize, self.screen.AbsoluteSize
		local above: number = corner.Y - size.Y - 6
		bubble.Position = px(
			math.floor(
				math.clamp(
					corner.X + (object.AbsoluteSize.X - size.X) / 2,
					MARGIN,
					math.max(room.X - size.X - MARGIN, MARGIN)
				)
			),
			math.floor(above > MARGIN and above or corner.Y + object.AbsoluteSize.Y + 6)
		)
	end

	watch(bubble, "AbsoluteSize", place)
	place()
	self:tween(bubble, { TextTransparency = 0, BackgroundTransparency = 0 }, "quick")
	task.delay(seconds or 4, function()
		if self.bubble == bubble and not self.dead then
			self:hint(nil)
		end
	end)
end

function Core:voice(id)
	local voices = self.voices[id]
	if not voices then
		voices = { turn = 0 }
		self.voices[id] = voices
	end
	voices.turn = voices.turn % 3 + 1
	local sound = voices[voices.turn]
	if not sound then
		sound = Instance.new("Sound")
		sound.SoundId = id
		sound.Parent = self.screen
		voices[voices.turn] = sound
	end

	return sound
end

function Core:buzz(kind)
	if not self.haptic then
		self.haptic = self:track(Instance.new("HapticEffect"))
		self.haptic.Parent = workspace
	end
	self.haptic.Type = Enum.HapticEffectType[kind]
	self.haptic:Play()
end

function Core:sfx(name, pitch)
	if self.dead then return end
	local now = os.clock()
	if now - (self.sung or 0) < 0.04 and not LOUD[name] then return end
	self.sung = now
	if self.prefs.haptics and FEEL[name] then
		self:buzz(FEEL[name])
	end
	local spec = self.cues[name]
	if not spec or not self.prefs.sound then return end
	for index, note in spec.notes do
		task.delay((index - 1) * 0.06, function()
			if not self.dead then
				local sound = self:voice(spec.id)
				sound.PlaybackSpeed = note * (pitch or 1)
				sound.Volume = spec.volume * self.prefs.volume
				sound:Play()
			end
		end)
	end
end

function Core:shake(object)
	if not object or not self.animate or self.shaking[object] then return end
	self.shaking[object] = true
	local rest = object.Position
	task.spawn(function()
		for _, offset in { -5, 4, -2, 0 } do
			if self.dead or not object.Parent then return end
			self:halt(object, "Position")
			object.Position =
				dim(rest.X.Scale, rest.X.Offset + offset, object.Position.Y.Scale, object.Position.Y.Offset)
			task.wait(0.05)
		end
		self.shaking[object] = nil
	end)
end

function Core:lift(object, veiled)
	local anchor, rest, home = object.AnchorPoint, object.Position, object.Parent
	local shift = px(HALO * (2 * anchor.X - 1), HALO * (2 * anchor.Y - 1))
	local stage = self:new("CanvasGroup", home, {
		Raw = true,
		AnchorPoint = anchor,
		Position = rest + shift,
		BackgroundTransparency = 1,
		ZIndex = object.ZIndex,
	})

	local veil = veiled
		and self:new("UIGradient", stage, { Rotation = 90, Transparency = UNVEIL, Offset = vec(0, 0.7) })
	local function fit()
		stage.Size = px(object.AbsoluteSize.X + HALO * 2, object.AbsoluteSize.Y + HALO * 2)
	end

	fit()
	object.Parent = stage
	object.Position = dim(anchor.X, -shift.X.Offset, anchor.Y, -shift.Y.Offset)
	local lifted = {
		stage = stage,
		veil = veil,
		rest = rest,
		base = rest + shift,
		home = home,
		follow = watch(object, "AbsoluteSize", fit),
	}
	self.lifted[object] = lifted
	return lifted
end

function Core:settle(object)
	local lifted = self.lifted[object]
	if not lifted then return end
	self.lifted[object] = nil
	lifted.follow:Disconnect()
	if self.dead then return end
	object.Visible = lifted.visible
	object.Position = lifted.rest
	object.Parent = lifted.home
	self:discard(lifted.stage)
	if lifted.finished then
		lifted.finished()
	end
end

function Core:present(object, visible, finished, veiled)
	local lifted = self.lifted[object]
	if not lifted and (object.Visible == visible or not crisp()) then
		object.Visible = visible
		if finished then
			finished()
		end
		return
	end

	if not lifted then
		lifted = self:lift(object, visible and veiled and self.animate)
		if visible then
			lifted.stage.GroupTransparency = 1
			if self.animate then
				lifted.stage.Position += px(0, 14)
			end
			if lifted.veil then
				lifted.veil.Offset = vec(0, -0.7)
			end
		end
	end
	lifted.visible, lifted.finished = visible, finished
	object.Visible = true
	local motion = visible and "open" or "leave"
	if lifted.veil and visible then
		self:tween(lifted.veil, { Offset = vec(0, 0.7) }, motion)
	end
	self:tween(lifted.stage, { Position = visible and lifted.base or lifted.base + px(0, 8) }, motion)
	self:tween(lifted.stage, { GroupTransparency = visible and 0 or 1 }, motion, function()
		while visible and self.pressing and not self.dead do
			task.wait()
		end
		if self.lifted[object] == lifted and lifted.visible == visible then
			self:settle(object)
		end
	end)
end

function Core:grab(object, begin)
	object.InputBegan:Connect(function(input)
		if self.held or not isPress(input) then return end
		local move, finish = begin(input)
		if not move then return end
		local mouse = input.UserInputType == INPUT.MouseButton1
		self.held = {
			finish = finish,
			changed = UserInputService.InputChanged:Connect(function(other)
				if other == input or mouse and other.UserInputType == INPUT.MouseMovement then
					move(other.Position)
				end
			end),
			ended = UserInputService.InputEnded:Connect(function(other)
				if other == input or mouse and other.UserInputType == INPUT.MouseButton1 then
					self:release()
				end
			end),
		}
	end)
end

function Core:release()
	local held = self.held
	self.held = nil
	if held then
		held.changed:Disconnect()
		held.ended:Disconnect()
		if held.finish then
			held.finish()
		end
	end
end

function Core:ratio(position, object)
	local offset = flat(position) - object.AbsolutePosition
	local size = object.AbsoluteSize
	local x = math.clamp(offset.X / math.max(size.X, 1), 0, 1)
	return self.rtl and 1 - x or x, math.clamp(offset.Y / math.max(size.Y, 1), 0, 1)
end

function Core:shift()
	return -GuiService:GetInsetArea(Enum.ScreenInsets.None).Min
end

function Core:land()
	if not self.dead and not self.screen.Parent then
		self.screen.Parent = playerGui
	end
	while not self.dead and (self.deck or self.screen).AbsoluteSize.X <= 0 do
		task.wait()
	end
end

function Core:fraction(spot, size, fallback, area)
	local room = area - size - vec(MARGIN, MARGIN) * 2
	return vec(
		if room.X > 0 then math.clamp((spot.X - MARGIN) / room.X, 0, 1) else fallback.X,
		if room.Y > 0 then math.clamp((spot.Y - MARGIN) / room.Y, 0, 1) else fallback.Y
	)
end

function Core:ceiling()
	local height = self.screen.AbsoluteSize.Y
	if UserInputService.OnScreenKeyboardVisible then
		height = math.min(height, UserInputService.OnScreenKeyboardPosition.Y - GuiService:GetGuiInset().Y)
	end
	return math.max(height, 120)
end

function Core:restack() end

function Core:pick(object)
	if usingGamepad() then
		GuiService.SelectedObject = object
	end
end

function Core:dialog(title, message, buttons, answered, extra)
	local request = {
		title = tostring(title or ""),
		message = message ~= nil and tostring(message) or "",
		buttons = buttons or { { text = self.strings.yes, kind = "accent", value = true } },
		answered = answered,
		extra = extra or {},
	}

	if self.dead or self.leaving then
		fire(answered, nil)
		return function() end
	end

	request.close = function()
		if drop(self.queue, request) then
			fire(answered, nil)
		end
	end

	if self.asking then
		table.insert(self.queue, request)
	else
		self:ask(request)
	end

	return function()
		request.close()
	end
end

function Core:ask(request)
	local extra = request.extra
	local shade = self:click(self.screen, {
		Raw = true,
		Position = px(-200, -200),
		Size = dim(1, 400, 1, 400),
		BackgroundColor3 = BLACK,
		Modal = true,
		Selectable = false,
		ZIndex = 40,
	})

	local stage = self:plain(shade, {
		Raw = true,
		Position = px(200, 200),
		Size = dim(1, -400, 1, -400),
		SelectionGroup = true,
		SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
		SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
		SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
		SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
	})

	local card = self:click(stage, {
		Raw = true,
		AnchorPoint = MIDDLE,
		BackgroundColor3 = "surface",
		BackgroundTransparency = 0,
		Selectable = false,
		Visible = false,
		Corner = 16,
	})
	self:shadow(card, 24)
	self:stroke(card)
	local bar = self:plain(card, {
		AnchorPoint = vec(0, 1),
		Position = dim(0, 16, 1, -16),
		Size = dim(1, -32, 0, self.item + 4),
	})
	self:stack(bar, 8, HORIZONTAL).HorizontalFlex = FILL
	local view, body = self:scroller(card, { Position = px(16, 16), Size = dim(1, -32, 0, 0) }, 0, 0, 0, 0)
	local list = self:stack(body, 8)
	self:prose(body, request.title, { Face = "bold", TextSize = 17, TextColor3 = "text", LayoutOrder = 1 })
	if request.message ~= "" then
		self:prose(body, request.message, { LayoutOrder = 2 })
	end
	local box, ring, fault
	if extra.field then
		local tall = extra.field.MultiLine and 96 or self.item + 4
		local holder = self:plain(body, {
			Size = dim(1, 0, 0, tall + 4),
			LayoutOrder = 3,
		})
		box, ring = self:field(holder, merge({ Position = px(2, 2), Size = dim(1, -4, 0, tall) }, extra.field))
		fault = self:prose(body, "", { TextSize = 13, TextColor3 = "danger", LayoutOrder = 4, Visible = false })
	end

	local function fit(whole)
		local screen, high = self.screen.AbsoluteSize, self:ceiling()
		local width = math.min(self:px(360), screen.X - 24)
		local foot = self:px(self.item + 4 + 48)
		local tall = math.min(list.AbsoluteContentSize.Y, high - foot - 24)
		view.Size = dim(1, -self:px(32), 0, math.max(tall, 0))
		card.Size = px(width, math.max(tall, 0) + foot)
		if whole then
			self:settle(card)
			card.Position = dim(0.5, 0, 0, math.floor(high / 2))
		end
	end

	request.fit = function()
		fit(true)
	end

	watch(list, "AbsoluteContentSize", function()
		fit(false)
	end)

	fit(true)

	local previous = GuiService.SelectedObject

	local function close(choice)
		if request.closed then return end
		local typed = box and box.Text
		if choice and choice.kind == "accent" and extra.check then
			local ok, reason = extra.check(typed)
			if not ok then
				self:sfx("error")
				self:shake(box)
				self:paint(ring, "Color", "danger")
				ring.Transparency = 0
				fault.Text = reason or self.strings.invalid
				fault.Visible = true
				return
			end
		end
		request.closed = true
		self.asking = nil
		self:restack()
		if box and not self.dead then
			box:ReleaseFocus(false)
		end
		if self.dead then
			fire(request.answered, nil)
			return
		end
		self:sfx(choice and "press" or "collapse")
		self:tween(shade, { BackgroundTransparency = 1 }, "leave")
		if card.Visible and shade.Visible then
			self:present(card, false, function()
				self:discard(shade)
			end)
		else
			self:discard(shade)
		end
		GuiService.SelectedObject = previous and previous.Parent and previous or nil
		if choice then
			fire(choice.callback, typed)
		end
		fire(request.answered, choice and choice.value, typed)
		local following = table.remove(self.queue, 1)
		if following then
			self:ask(following)
		end
	end

	request.close = function()
		close(nil)
	end

	request.shade = shade
	self.asking = request
	self:restack()

	local first
	for index, choice in request.buttons do
		local button = self:button(bar, tostring(choice.text or self.strings.yes), choice.kind, {
			Size = part(0, 1),
			LayoutOrder = index,
		}, function()
			close(choice)
		end)

		first = first or button
		if box and choice.kind == "accent" then
			box.FocusLost:Connect(function(enter)
				if enter and box.TextEditable then
					close(choice)
				end
			end)
		end
	end

	for index, item in extra.items or {} do
		local text = type(item) == "table" and (item.text or item.value) or item
		local value = type(item) == "table" and item.value ~= nil and item.value or item
		self:button(body, tostring(text), nil, { Size = dim(1, 0, 0, self.item), LayoutOrder = 10 + index }, function()
			close({ value = value })
		end)
	end
	self:tap(shade, function()
		if not box or box.Text == (extra.field.Text or "") or not box.TextEditable then
			request.close()
		end
	end)

	self:sfx("notify")
	self:tween(shade, { BackgroundTransparency = 0.5 }, "soft")
	self:present(card, true, function()
		if request.closed then return end
		fit(true)
		if box then
			box:CaptureFocus()
			box.SelectionStart, box.CursorPosition = 1, #box.Text + 1
		else
			self:pick(first)
		end
	end)
end

function Core:refit()
	if self.asking and self.asking.fit then
		self.asking.fit()
	end
end

function Core:finish()
	self:release()
	self.dead = true
	if self.beat then
		self.beat:Disconnect()
		self.beat = nil
	end

	if self.asking then
		self.asking.close()
	end
	for _, request in table.clone(self.queue) do
		fire(request.answered, nil)
	end
	for index = #self.trash, 1, -1 do
		local item = self.trash[index]
		local kind = typeof(item)
		if kind == "RBXScriptConnection" then
			item:Disconnect()
		elseif kind == "Instance" then
			item:Destroy()
		elseif kind == "thread" then
			if item ~= coroutine.running() then
				pcall(task.cancel, item)
			end
		elseif kind == "function" then
			fire(item)
		end
	end

	for _, list in { self.queue, self.trash, self.painted, self.flows, self.running, self.raw, self.rows, self.lifted } do
		table.clear(list)
	end
end

function Core:lever(parent, position)
	local track = self:new("Frame", parent, {
		AnchorPoint = EAST,
		Position = position,
		Size = px(40, 24),
		BackgroundColor3 = "raised",
		Corner = 12,
	})

	local ring = self:stroke(track, { Color = "edge" })
	local knob = self:new("Frame", track, {
		AnchorPoint = WEST,
		Position = dim(0, 4, 0.5, 0),
		Size = px(16, 16),
		BackgroundColor3 = "muted",
		Corner = 8,
	})

	return track,
		function(on, motion, held)
			self:paint(track, "BackgroundColor3", on and "accent" or "raised", motion)
			self:paint(ring, "Color", on and "accent" or "edge", motion)
			self:paint(knob, "BackgroundColor3", on and "onAccent" or "muted", motion)
			self:tween(knob, {
				Position = dim(0, on and (held and 16 or 20) or 4, 0.5, 0),
				Size = px(held and 20 or 16, 16),
			}, motion)
		end
end

local Store = {}
Store.__index = Store

local function memory()
	return {
		read = function(name)
			return sessions[name]
		end,
		write = function(name, text)
			sessions[name] = text
			return true
		end,
	}
end

local function disk(scope)
	if not HOST.read or not HOST.write then return nil end
	local root = `UI/{scope}/`
	for _, folder in { "UI", "UI/" .. scope } do
		pcall(HOST.folder, folder)
	end

	local function path(name)
		return root
			.. string.gsub(name, "[^%w_%-]", function(byte)
				return string.format("x%02x", string.byte(byte))
			end)
			.. ".json"
	end

	local storage = {
		lasting = true,
		read = function(name)
			if HOST.exists then
				local ok, exists = pcall(HOST.exists, path(name))
				if ok and not exists then return nil end
			end

			local ok, text = pcall(HOST.read, path(name))
			return ok and type(text) == "string" and text or nil
		end,
		write = function(name, text)
			return (pcall(HOST.write, path(name), text))
		end,
	}

	local function usable()
		return storage.read("check") == "ok" or storage.write("check", "ok") and storage.read("check") == "ok"
	end

	if usable() then return storage end
	root = "UI_"
	return usable() and storage or nil
end

local function storage(shared)
	return disk(shared and "shared" or tostring(game.GameId)) or memory()
end

local function profileName(value)
	return clip(trim(value), 32)
end

function Store.open(window, options)
	local shown = options ~= nil and options ~= false
	options = type(options) == "table" and options or {}
	local self = setmetatable({
		window = window,
		storage = shown and storage(options.shared) or memory(),
		shown = shown,
		slot = `{options.key or window.name}-{player.UserId}`,
		version = finite(options.version, 1),
		migrate = options.migrate,
		state = "saved",
		listeners = {},
	}, Store)
	local text = self.storage.read(self.slot)
	local doc = readJson(text)
	self.source = doc and text or nil
	if not doc and text then
		self.storage.write(self.slot .. "-broken", text)
		doc = readJson(self.storage.read(self.slot .. "-last"))
	end
	self:adopt(doc or {}, options.auto ~= false)
	return self
end

function Store:adopt(doc, auto)
	local profiles = {}
	for name, values in type(doc.profiles) == "table" and doc.profiles or {} do
		if type(name) == "string" and type(values) == "table" then
			profiles[name] = self:upgrade(values, doc.version)
		end
	end

	if next(profiles) == nil then
		profiles.Default = {}
	end
	self.doc = {
		version = self.version,
		active = doc.active,
		auto = auto,
		preferences = type(doc.preferences) == "table" and doc.preferences or {},
		profiles = profiles,
	}

	if type(doc.auto) == "boolean" then
		self.doc.auto = doc.auto
	end
	if not profiles[doc.active] then
		self.doc.active = self:list()[1]
	end
	self:keep()
	self.written = self.source
	if self.source and finite(doc.version, self.version) < self.version then
		self:touch()
	end
end

function Store:upgrade(values, from)
	from = finite(from, self.version)
	if type(self.migrate) ~= "function" or from >= self.version then return values end
	local ok, result = pcall(self.migrate, table.clone(values), from)
	if ok and type(result) == "table" then return result end
	warn(`UI: Could not migrate saved settings: {result}`)
	return values
end

function Store:listen(callback)
	table.insert(self.listeners, callback)
end

function Store:announce()
	for _, callback in self.listeners do
		fire(callback)
	end
end

function Store:status(state)
	if self.state ~= state then
		self.state = state
		self:announce()
	end
end

function Store:keep()
	self.kept = table.clone(self.doc.profiles[self.doc.active])
	self.loose = false
end

function Store:values()
	return self.doc.profiles[self.doc.active]
end

function Store:capture(element)
	if self.applying then return end
	local values = self:values()
	local saved = nil
	if not element:pristine() then
		saved = element.encode()
	end
	if not same(values[element.id], saved) then
		values[element.id] = saved
		if not self.doc.auto then
			self.loose = true
			self:status("unsaved")
			return
		end
		self:touch()
	end
end

function Store:prefer(key, value)
	if not same(self.doc.preferences[key], value) then
		self.doc.preferences[key] = value
		self:touch()
	end
end

function Store:recall(key): any
	local kept = self.doc.preferences[key]
	return type(kept) == "table" and kept or {}
end

function Store:mark(key, id, value)
	local kept: any = table.clone(self:recall(key) :: any)
	kept[id] = value
	self:prefer(key, kept)
end

function Store:touch()
	if not self.timer and not self.window.dead then
		self.timer = task.delay(0.6, function()
			self.timer = nil
			self:flush()
		end)
	end
end

function Store:flush()
	local doc = self.doc
	if self.loose then
		doc = table.clone(doc)
		doc.profiles = table.clone(doc.profiles)
		doc.profiles[doc.active] = self.kept
	end

	local text = HttpService:JSONEncode(doc)
	if text ~= self.written then
		if self.storage.lasting and self.written then
			self.storage.write(self.slot .. "-last", self.written)
		end
		if not self.storage.write(self.slot, text) then
			self:status("failed")
			return false
		end
		self.written = text
	end
	self:status(self.loose and "unsaved" or "saved")
	return true
end

function Store:commit()
	self:keep()
	return self:flush()
end

function Store:revert()
	if self.loose then
		self.doc.profiles[self.doc.active] = self.kept
		self.loose = false
	end
end

function Store:list()
	local names = {}
	for name in self.doc.profiles do
		table.insert(names, name)
	end
	table.sort(names, function(a, b)
		return fold(a) < fold(b)
	end)

	return names
end

function Store:active()
	return self.doc.active
end

function Store:apply()
	local values = self:values()
	self.applying = true
	for _, element in table.clone(self.window.elements) do
		if element.persist and element.id then
			element:restore(values[element.id])
		end
	end
	self.applying = false
	self:keep()
	self:touch()
	self:announce()
end

function Store:select(name)
	if not self.doc.profiles[name] then return false, "invalid" end
	if self.doc.active ~= name then
		self:revert()
		self.doc.active = name
		self:apply()
	end

	return true
end

function Store:vacant(name)
	if name == "" then
		return false, "nameless"
	elseif self.doc.profiles[name] then
		return false, "taken"
	end

	return true
end

function Store:create(name, values)
	name = profileName(name)
	local ok, reason = self:vacant(name)
	if not ok then
		return false, reason
	elseif #self:list() >= KEPT then
		return false, "full"
	end

	local fresh = table.clone(values or self:values())
	self:revert()
	self.doc.profiles[name] = fresh
	self.doc.active = name
	self:apply()
	return true
end

function Store:rename(old, new)
	new = profileName(new)
	local profiles = self.doc.profiles
	if not profiles[old] then
		return false, "invalid"
	elseif old == new then
		return true
	end

	local ok, reason = self:vacant(new)
	if not ok then return false, reason end
	profiles[new], profiles[old] = profiles[old], nil
	if self.doc.active == old then
		self.doc.active = new
	end
	self:touch()
	self:announce()
	return true
end

function Store:delete(name)
	local profiles = self.doc.profiles
	if not profiles[name] or #self:list() == 1 then return false, "invalid" end
	profiles[name] = nil
	if self.doc.active == name then
		self.doc.active = self:list()[1]
		self:apply()
	else
		self:touch()
		self:announce()
	end

	return true
end

function Store:snapshot()
	local doc, loose, kept = HttpService:JSONEncode(self.doc), self.loose, self.kept
	return function()
		self.doc = HttpService:JSONDecode(doc)
		self:apply()
		self.loose, self.kept = loose, loose and kept or self.kept
	end
end

function Store:auto(state)
	if state ~= nil and self.doc.auto ~= (state == true) then
		self.doc.auto = state == true
		self:keep()
		self:touch()
		self:announce()
	end

	return self.doc.auto
end

function Store:export()
	return HttpService:JSONEncode({ ui = self.window.name, version = self.version, values = self:values() })
end

function Store:import(text)
	if type(text) ~= "string" or #text > LONGEST then return false, "invalid" end
	local data = readJson(text)
	if not data or type(data.values) ~= "table" then
		return false, "invalid"
	elseif data.ui ~= self.window.name then
		return false, "foreign"
	end
	self.doc.profiles[self.doc.active] = self:upgrade(data.values, data.version)
	self:apply()
	return true
end

local Window = setmetatable({}, { __index = Core })
Window.__index = Window
local Container = {}
Container.__index = function(_, name)
	return Container[name] or customs[name]
end
local Element = {}
Element.__index = Element

function Window:awake(object)
	return self.visible or not self.main or not object:IsDescendantOf(self.main)
end

function Window:near(object)
	local shown = object:IsA("GuiObject") and object or object.Parent
	if not shown or not shown:IsA("GuiObject") then return false end
	if self.body and shown:IsDescendantOf(self.body) then
		local page = self.searching and self.finder or self.active and self.active.page
		if not page or shown ~= page and not shown:IsDescendantOf(page) then
			return false
		end
		local top, area = shown.AbsolutePosition.Y, self.body.AbsolutePosition.Y
		return top + shown.AbsoluteSize.Y > area and top < area + self.body.AbsoluteSize.Y
	end

	return true
end

function Window:tongue()
	local foreign, total = 0, 0

	local function count(text)
		if text then
			total += 1
			foreign += arabic(text) and 1 or 0
		end
	end

	for _, element in self.elements do
		if not element.system then
			count(element.label)
		end
	end

	for _, tab in self.tabs do
		count(tab ~= self.config and tab.name or nil)
	end
	local natural = self:speak(foreign > 0 and foreign * 2 >= total)
	local rtl = self.direction == "rtl" or self.direction ~= "ltr" and natural
	local changed = rtl ~= self.rtl
	self.rtl = rtl
	return changed
end

function Window:zoom()
	local screen = self.screen.AbsoluteSize
	local wanted = self.baseScale * SIZES[self.prefs.size]
	if screen.X <= 0 then return wanted end
	local fitting = math.min(screen.X / 320, screen.Y / 270)
	return fitting < wanted and math.max(math.floor(fitting * 20) / 20, 0.5) or math.min(wanted, 2)
end

function Window:room()
	local columns = self.wide and 2 or 1
	return (self.width - self.left - EDGE * (columns + 1)) / columns - 32
end

function Window:arrange()
	local screen = self.screen.AbsoluteSize
	if self.dead or not self.launched or screen.X <= 0 or screen.Y <= 0 then return end
	local scale = self:zoom()
	local room = (screen.X - MARGIN * 2) / scale
	if not self.sized then
		self.size = screen.Y < 500 and vec(580, 340) or vec(660, 460)
	end
	local width = math.min(self.size.X, room)
	local mode = width < (self.touch and COMPACT or NARROW) and "compact" or width < SLIM and "rail" or "full"
	local side = SIDE
	for _, tab in self.tabs do
		side = math.max(side, tab ~= self.config and roomy(self:say(tab.name)) + (tab.count and 108 or 80) or 0)
	end
	side = math.min(side, 220)
	local wide = mode == "full" and width - side - EDGE * 2 >= WIDE
	if not self.main or scale ~= self.scale or mode ~= self.mode or wide ~= self.wide or side ~= self.side then
		self.scale, self.mode, self.wide, self.side = scale, mode, wide, side
		self:rebuild()
	else
		self:layout()
	end
end

function Window:rebuild()
	if self.dead or not self.launched then return end
	local shown, query = self.visible, self.search and self.search.Text or ""
	local unfolded, focused = self.unfolded, UserInputService:GetFocusedTextBox()
	local typing, typed
	for _, element in self.elements do
		if focused and element.ui and element.ui.box == focused then
			typing, typed = element, focused.Text
		end
	end
	self:cancel()
	self:hint(nil)
	for _, tab in self.tabs do
		tab:clear()
	end
	for _, object in { self.main or false, self.dock or false, self.rim or false } do
		if object then
			if self.lifted[object] then
				self.lifted[object].finished = nil
				self:settle(object)
			end
			self:discard(object)
		end
	end
	self.unfolded, self.shaded = nil, nil
	self.searching, self.picked = false, nil
	self:build()
	self:layout()
	if self.active then
		self:open(self.active)
	end
	self:point()
	self.main.Visible = shown
	self.rim.Visible = shown
	self.dock.Visible = self.opened and not shown and self:docked()
	self:refloat()
	if query ~= "" then
		self.unfurl()
		self.search.Text = query
		self:seek()
	end

	for _, element in { unfolded or false, typing or false } do
		if element and not element.dead and element.root == self.active then
			element.root:pour(math.huge)
			if element == unfolded then
				element:expand(true, true)
			else
				element.ui.box:CaptureFocus()
				element.ui.box.Text = typed
			end
		end
	end
end

function Window:build()
	local compact, rail = self.mode == "compact", self.mode == "rail"
	local left = compact and 0 or rail and RAIL or self.side
	local strip = self.item + 8
	local top = compact and HEADER + strip or HEADER
	self.left, self.top = left, top
	self.margin = if compact and self.showUser then 54 else 48

	self.rim = self:click(self.screen, { Raw = true, Selectable = false, Visible = false })
	self:edges(self.rim)
	self.main = self:new("Frame", self.screen, {
		Raw = true,
		BackgroundColor3 = "bg",
		ClipsDescendants = true,
		Active = true,
		Visible = false,
		ZIndex = 2,
		Corner = 16,
	})
	self:shadow(self.main, 32)
	self:stroke(self.main)
	if self.modal then
		self:click(self.main, { Modal = true, Selectable = false })
	end

	if not compact then
		local side = self:new("Frame", self.main, { Size = dim(0, left, 1, 0), BackgroundColor3 = "side", Corner = 16 })
		self:new("Frame", side, {
			AnchorPoint = vec(1, 0),
			Position = part(1, 0),
			Size = dim(0, 16, 1, 0),
			BackgroundColor3 = "side",
		})
	end

	local wash = self:new("Frame", self.main, { Size = dim(1, 0, 0, HEADER), BackgroundColor3 = "accent", Corner = 16 })
	self:new("UIGradient", wash, { Rotation = 90, Transparency = NumberSequence.new(0.92, 1) })

	self.header = self:plain(self.main, {
		Size = dim(1, 0, 0, HEADER),
		Active = true,
	})

	if not compact or not self.showUser then
		self:new("Frame", self.header, {
			AnchorPoint = MIDDLE,
			Position = dim(0, 30, 0.5, 0),
			Size = px(8, 8),
			BackgroundColor3 = "accent",
			Corner = 4,
		})
	end
	self.brand = self:text(self.header, self.title, {
		Position = px(self.margin, 0),
		Face = "bold",
		TextSize = 17,
		Visible = not rail,
	})
	self.heading = self:text(self.header, self.active and self.active.name or "", {
		Position = px(left + EDGE * 2, 0),
		Face = "bold",
		TextSize = 17,
		Visible = not compact,
	})

	self.actions = 0
	if self.closable then
		self:action("x", "close", function()
			self:quit()
		end)
	end
	self:action("minus", "hide", function()
		self:show(false)
	end)

	if self.configurable then
		self.gear, self.gearMark = self:action("gear", "settings", function()
			self:configure()
		end)
	end
	self:buildSearch(compact)

	self.nav, self.rail = self:scroller(self.main, {
		Position = px(0, HEADER),
		Size = if compact then dim(1, 0, 0, strip) else dim(0, left, 1, -HEADER - 12),
		ScrollBarThickness = 0,
		ScrollingDirection = if compact then Enum.ScrollingDirection.X else Enum.ScrollingDirection.Y,
	}, compact and 4 or 0, 12, compact and 4 or 0, 12)
	self:stack(self.rail, compact and 4 or 2, compact and HORIZONTAL or nil)
	for index, entry in self.entries do
		self:buildEntry(entry, index)
	end

	self.body = self:plain(self.main, {
		Position = px(left, top),
		Size = dim(1, -left, 1, -top),
		ClipsDescendants = true,
	})

	local fog = self:new("Frame", self.body, {
		AnchorPoint = vec(0, 1),
		Position = part(0, 1),
		Size = dim(1, 0, 0, 36),
		BackgroundColor3 = "bg",
		ZIndex = 4,
		Corner = 16,
	})
	self:new("UIGradient", fog, { Rotation = 90, Transparency = FOG })
	self.brow = self:new("Frame", self.body, {
		Size = dim(1, 0, 0, 14),
		BackgroundColor3 = "bg",
		BackgroundTransparency = 1,
		ZIndex = 4,
	})
	self:new("UIGradient", self.brow, { Rotation = 90, Transparency = NumberSequence.new(0, 1) })
	self.curtain = self:new("Frame", self.body, {
		Size = part(1, 1),
		BackgroundColor3 = "bg",
		ZIndex = 5,
		Visible = false,
	})
	self.finder = nil

	self.user = nil
	if self.showUser then
		self:buildUser()
	end
	self:buildGrip()
	self:buildDock()
	self:movable(self.header, "spot", function()
		return self.main
	end)

	self:movable(self.dock, "berth", function()
		return self.dock
	end)
end

function Window:action(icon, word, callback)
	local wide, tall = self.touch and 40 or 32, self.touch and 44 or 32
	local button, mark, draw = self:tool(self.main, icon, self.strings[word], {
		AnchorPoint = vec(1, 0),
		Position = dim(1, -12 - self.actions * (wide + 4), 0, (HEADER - tall) / 2),
		Size = px(wide, tall),
	}, function()
		self:sfx("press")
		callback()
	end)

	self.actions += 1
	return button, mark, draw
end

function Window:buildSearch(compact)
	local wide, tall = self.touch and 40 or 32, self.touch and 40 or 32
	local tools = 12 + self.actions * (wide + 4)
	self.tools = tools
	local opener

	self.unfurl = function()
		if opener then
			opener.Visible, self.brand.Visible = false, false
			self.search.Visible = true
		end
	end

	if compact then
		opener = self:action("magnifying-glass", "search", function()
			self.unfurl()
			self.search:CaptureFocus()
		end)
	end
	self.search = self:field(self.main, {
		AnchorPoint = vec(1, 0),
		Position = dim(1, -tools - (compact and 0 or 4), 0, (HEADER - tall) / 2),
		Size = compact and dim(1, -tools - EDGE, 0, tall) or px(184, tall),
		PlaceholderText = self.strings.search,
		TextSize = 15,
		Visible = not compact,
	})

	local inset = self.search:FindFirstChildOfClass("UIPadding")
	inset.PaddingLeft = UDim.new(0, self:px(32))
	inset.PaddingRight = UDim.new(0, self:px(32))
	self:icon(self.search, "magnifying-glass", 16, { Position = dim(0, -16, 0.5, 0) })
	self.wipe = self:click(self.search, {
		AnchorPoint = MIDDLE,
		Position = dim(1, 16, 0.5, 0),
		Size = px(32, tall),
		Visible = false,
	})
	self:icon(self.wipe, "x", 14)
	self:tap(self.wipe, function()
		self:sfx("press")
		self.search.Text = ""
		self.search:CaptureFocus()
	end)

	self.search.FocusLost:Connect(function(enter, input)
		if input and input.KeyCode == KEY.Escape then
			self.search.Text = ""
		elseif enter and self.picked then
			self:visit(self.picked)
			return
		end

		if compact and self.search.Text == "" then
			self.search.Visible = false
			opener.Visible, self.brand.Visible = true, true
		end
	end)

	watch(self.search, "Text", function()
		self:seek()
	end)
end

function Window:populated(index)
	for position = index + 1, #self.entries do
		local entry = self.entries[position]
		if entry.kind == "group" then
			return false
		elseif entry ~= self.config and entry.visible then
			return true
		end
	end

	return false
end

function Window:buildEntry(entry, index)
	local compact, rail = self.mode == "compact", self.mode == "rail"
	if entry.kind == "group" then
		if not compact and not rail then
			entry.label = self:text(self.rail, entry.name, {
				Size = dim(1, 0, 0, 32),
				TextSize = 12,
				Face = "medium",
				TextColor3 = "muted",
				LayoutOrder = index,
				Visible = self:populated(index),
			})
			self:pad(entry.label, 4, 12, 0, 9)
		end

		return
	end

	local tab = entry
	if tab == self.config then return end
	local iconic = tab.emblem ~= nil
	local button = self:click(self.rail, {
		Text = if not rail then self:say(tab.name) elseif iconic then "" else initial(self:say(tab.name)),
		TextXAlignment = rail and CENTER or LEFT,
		TextColor3 = "muted",
		TextTruncate = compact and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd,
		BackgroundColor3 = "raised",
		AutomaticSize = compact and WRAP or Enum.AutomaticSize.None,
		Size = compact and part(0, 1) or dim(1, 0, 0, self.item),
		LayoutOrder = index,
		Visible = tab.visible,
		Corner = 8,
	})
	tab.plate = button
	tab.padding = self:pad(button, 0, rail and 0 or 12, 0, rail and 0 or iconic and 36 or 14)
	tab.drawButton = self:react(button, function()
		return self.active == tab and not self.searching and 0 or 1
	end, 0.5, 0.2)
	if iconic then
		tab.mark, tab.markColor = self:emblem(button, tab.emblem, 18, {
			Position = rail and part(0.5, 0.5) or dim(0, -18, 0.5, 0),
		})
	end
	self:tip(button, function()
		if rail then
			return tab.count and `{self:say(tab.name)}  ({trim(tab.count)})` or tab.name
		end
		return not button.TextFits and tab.name or nil
	end)

	self:tap(button, function()
		if self.active ~= tab or self.searching then
			self:sfx("tab")
			self:select(tab)
		end
	end)

	tab:drawBadge()
end

function Window:buildUser()
	local compact, small = self.mode == "compact", self.mode ~= "full"
	local props = {
		AnchorPoint = if compact then MIDDLE else vec(0, 1),
		Position = if compact then dim(0, 30, 0, HEADER / 2) else dim(0, small and 8 or 12, 1, -12),
		Size = if small then px(44, 44) else px(self.side - 24, 44),
		BackgroundColor3 = "raised",
		BackgroundTransparency = 1,
		Corner = 8,
	}

	local user = self.configurable and self:click(self.main, props) or self:new("Frame", self.main, props)
	self.user, self.userLine = user, nil
	self:new("ImageLabel", user, {
		AnchorPoint = MIDDLE,
		Position = if small then part(0.5, 0.5) else dim(0, 18, 0.5, 0),
		Size = if small then px(28, 28) else px(24, 24),
		BackgroundColor3 = "raised",
		Image = `rbxthumb://type=AvatarHeadShot&id={player.UserId}&w=48&h=48`,
		Corner = 14,
	})

	if small then
		self:tip(user, player.DisplayName)
	else
		self:text(user, player.DisplayName, {
			Position = px(40, 5),
			Size = dim(1, -44, 0, 18),
			TextSize = 13,
			Face = "medium",
			AutoLocalize = false,
		})
		self.userLine = self:text(user, "", {
			Position = px(40, 22),
			Size = dim(1, -44, 0, 16),
			TextSize = 12,
			TextColor3 = "muted",
			AutoLocalize = false,
		})
		self:drawUser()
	end

	if self.configurable then
		self:react(user, 1, 0.5, 0.2)
		self:tap(user, function()
			self:sfx("press")
			self:configure()
		end)
	end
end

function Window:drawUser()
	if self.userLine then
		local left = self.pass and self.pass.expires and self:duration(self.pass:left())
		self.userLine.Text = left or self.store.shown and self.store:active() or "@" .. player.Name
	end
end

function Window:buildGrip()
	self.grip = self:click(self.main, {
		AnchorPoint = vec(1, 1),
		Position = part(1, 1),
		Size = px(EDGE, EDGE),
		Selectable = false,
		ZIndex = 6,
	})

	for _, point in { vec(-7, -7), vec(-12, -7), vec(-7, -12) } do
		self:corner(
			self:new("Frame", self.grip, {
				Position = dim(1, point.X, 1, point.Y),
				Size = px(3, 3),
				BackgroundColor3 = "edge",
			}),
			2
		)
	end
	self:grab(self.grip, function(input)
		return self:stretch(input, self.rtl and -1 or 1, 1)
	end)
end

function Window:edges(rim)
	self:grab(rim, function(input)
		local point = flat(input.Position)
		local low, high = self.main.AbsolutePosition, self.main.AbsolutePosition + self.main.AbsoluteSize
		local reach = self.touch and 24 or 12
		local x = point.X < low.X + reach and -1 or point.X > high.X - reach and 1 or 0
		local y = point.Y < low.Y + reach and -1 or point.Y > high.Y - reach and 1 or 0
		if self.touch and (x == 0 or y < 1) then return nil end
		return self:stretch(input, x, y)
	end)
end

function Window:stretch(input, x, y)
	self:settle(self.main)
	self.filled = nil
	local start = flat(input.Position)
	local before = self.main.AbsoluteSize
	local corner = vec(self.main.Position.X.Offset, self.main.Position.Y.Offset)
	local far = corner + before
	local low = vec(math.min(corner.X, MARGIN), math.min(corner.Y, MARGIN))
	return function(position)
		local delta = flat(position) - start
		local screen, scale = self.screen.AbsoluteSize, self.scale
		local roomX = if x < 0 then far.X - low.X else screen.X - corner.X - MARGIN
		local roomY = if y < 0 then far.Y - low.Y else screen.Y - corner.Y - MARGIN
		local width = math.max(math.min(before.X + delta.X * x, roomX), NARROW * scale)
		local height = math.max(math.min(before.Y + delta.Y * y, roomY), SHORT * scale)
		self.size = vec(math.floor(width / scale), math.floor(height / scale))
		self.sized = true
		local size = self.size * scale
		local spot = vec(if x < 0 then far.X - size.X else corner.X, if y < 0 then far.Y - size.Y else corner.Y)
		self.spot = self:fraction(spot + self:shift(), size, self.spot, self.deck.AbsoluteSize)
		self:arrange()
	end, function()
		self:remember()
	end
end

function Window:movable(handle, field, target)
	local last = 0
	self:grab(handle, function(input)
		local object = target()
		local window = object == self.main
		self:settle(object)
		self.moved = false
		if window then
			local now = os.clock()
			if now - last < 0.35 then
				last = 0
				self:fill()
				return nil
			end
			last = now
		end

		local start = flat(input.Position)
		local shift = if window then self:shift() else Vector2.zero
		local corner = vec(object.Position.X.Offset, object.Position.Y.Offset) + shift
		local sunk = false
		return function(position)
			local delta = flat(position) - start
			self.moved = self.moved or delta.Magnitude > 6
			if not self.moved then return end
			last = 0
			local size, area = object.AbsoluteSize, self.deck.AbsoluteSize
			local spot = self:fence(corner + delta, size)
			object.Position = px(spot.X - shift.X, spot.Y - shift.Y)
			self[field] = self:fraction(spot, size, self[field], area)
			if window then
				self.filled = nil
				sunk = self.touch and corner.Y + delta.Y + size.Y > area.Y + 90
				self:trail()
			else
				self.mooring = spot
			end
		end, function()
			if self.moved then
				self:remember()
				task.delay(0.1, function()
					self.moved = false
				end)

				if sunk then
					self:show(false)
				end
			end
		end
	end)
end

function Window:fill()
	local filled = self.filled
	if filled then
		self.filled = nil
		self.size, self.spot, self.sized = filled.size, filled.spot, filled.sized
	else
		self.filled = { size = self.size, spot = self.spot, sized = self.sized }
		self.size, self.spot, self.sized = self.screen.AbsoluteSize / self.scale, MIDDLE, true
	end
	self:sfx(filled and "collapse" or "expand")
	self:arrange()
end

function Window:remember()
	local function pack(point)
		return { math.round(point.X * 1000) / 1000, math.round(point.Y * 1000) / 1000 }
	end

	self.store:prefer("place", {
		spot = pack(self.spot),
		berth = pack(self.berth),
		size = self.sized and pack(self.size) or nil,
	})
end

function Window:trail()
	local spot, size, wide = self.main.Position, self.main.Size, self.touch and 14 or 6
	self.rim.Position = px(spot.X.Offset - wide, spot.Y.Offset - wide)
	self.rim.Size = px(size.X.Offset + wide * 2, size.Y.Offset + wide * 2)
	self:placeToasts()
end

function Window:layout()
	self:settle(self.main)
	self:settle(self.dock)
	if self.dead then return end
	local scale, compact = self.scale, self.mode == "compact"
	local screen = self.screen.AbsoluteSize
	local room = (screen - vec(MARGIN, MARGIN) * 2) / scale
	local width = math.floor(math.min(self.size.X, room.X))
	local height = math.floor(math.min(compact and not self.sized and 540 or self.size.Y, room.Y))
	local size = vec(self:px(width), self:px(height))
	self.width, self.height = width, height
	self.main.Size = px(size.X, size.Y)
	self:perch(size)
	self:moor()
	self:trail()

	if compact then
		local free = width - self.margin - 12 - self.actions * ((self.touch and 40 or 32) + 4)
		self.brand.Size = dim(0, self:px(free), 1, 0)
		self.brand.TextSize = math.floor(math.clamp(15 * free / roomy(self.title), 13, 17) * scale)
	else
		local free = width - self.left - EDGE * 2 - self.tools - 12
		local widest = roomy(self.strings.settings) + 24
		for _, tab in self.tabs do
			widest = math.max(widest, roomy(self:say(tab.name)) + 24)
		end
		local search = math.clamp(free - widest, 96, 200)
		self.search.Size = dim(0, self:px(search), self.search.Size.Y.Scale, self.search.Size.Y.Offset)
		self.heading.Size = dim(0, self:px(math.max(free - search - 8, 0)), 1, 0)
		self.heading.TextSize = math.round((free - search < widest and 15 or 17) * scale)
		self.brand.Size = dim(0, self:px(self.side - 48 - 8), 1, 0)
	end

	if self.user and not compact then
		self.nav.Size = dim(0, self:px(self.left), 1, -self:px(HEADER + 64))
	end
end

function Window:point(motion)
	if not self.main then return end
	local active = not self.searching and self.active or nil
	for _, tab in self.tabs do
		if tab.plate and tab.plate.Parent then
			local on = tab == active
			self:paint(tab.plate, "TextColor3", on and "text" or "muted", motion)
			if tab.mark then
				self:paint(tab.mark, tab.markColor, on and "link" or "muted", motion)
				if tab.markColor == "TextColor3" and self.glyphs then
					tab.mark.FontFace = self.faces[on and "solid" or "icon"]
				end
			end
			tab.drawButton()
		end
	end

	if self.gearMark then
		local on = active ~= nil and active == self.config
		self:paint(self.gearMark, "TextColor3", on and "link" or "muted", motion)
		if self.glyphs then
			self.gearMark.FontFace = self.faces[on and "solid" or "icon"]
		end
	end

	if active and active.plate then
		self:bring(active.plate, motion)
	end
end

function Window:bring(button, motion)
	local nav, compact = self.nav, self.mode == "compact"
	local low = button.AbsolutePosition - nav.AbsolutePosition
	local high = low + button.AbsoluteSize - nav.AbsoluteSize
	local shift = compact and (low.X < 8 and low.X - 32 or high.X > -8 and high.X + 32 or 0)
		or low.Y < 0 and low.Y - 8
		or high.Y > 0 and high.Y + 8
		or 0
	if shift ~= 0 then
		local at = nav.CanvasPosition
		self:tween(nav, {
			CanvasPosition = compact and vec(math.max(at.X + shift, 0), 0) or vec(0, math.max(at.Y + shift, 0)),
		}, motion)
	end
end

function Window:open(tab)
	for _, other in self.tabs do
		if other.page then
			other.page.Visible = other == tab and not self.searching
		end
	end

	if self.finder then
		self.finder.Visible = self.searching
	end
	if self.heading then
		self.heading.Text = self.searching and self.strings.search or self:say(tab.name)
	end
	if not self.searching then
		tab:mount()
		self:rouse()
	end
	self:shade()
end

function Window:rouse()
	for _, element in self.elements do
		if element.ui and element.ui.wake and element.root == self.active then
			element.ui.wake()
		end
	end
end

function Window:scrollable(state)
	local page = self.active and self.active.page
	if page then
		page.ScrollingEnabled = state
	end
end

function Window:shade()
	local page = self.searching and self.finder or self.active and self.active.page
	local away = page ~= nil and page.CanvasPosition.Y > 4
	if away ~= self.shaded then
		self.shaded = away
		self:tween(self.brow, { BackgroundTransparency = away and 0 or 1 }, "quick")
	end
end

function Window:select(tab)
	local previous = self.active
	if tab == nil or tab.removed then return end
	self.active = tab
	if not self.main then return end
	self:hint(nil)
	if self.searching then
		self.search.Text = ""
		self:seek(true)
	end

	if self.unfolded and self.unfolded.root ~= tab then
		self.unfolded:expand(false)
	end
	self:open(tab)
	if previous and previous ~= tab then
		local forward = (table.find(self.tabs, tab) or 0) > (table.find(self.tabs, previous) or 0)
		self:slide(tab.page, forward and 8 or -8)
		self:emit("tab", tab.name)
	end
	self:point("glide")
end

function Window:slide(page, offset)
	if not self.visible then return end
	local vertical = self.mode ~= "compact"
	self.curtain.Visible = true
	self:set(self.curtain, { BackgroundTransparency = 0 })
	self:tween(self.curtain, { BackgroundTransparency = 1 }, "soft", function()
		self.curtain.Visible = false
	end)

	if self.animate then
		self:set(page, { Position = vertical and px(0, offset) or px(offset, 0) })
		self:tween(page, { Position = dim() }, "soft")
	end
end

function Window:cycle(step)
	local open = {}
	for _, tab in self.tabs do
		if tab ~= self.config and tab.visible then
			table.insert(open, tab)
		end
	end

	if #open > 0 then
		local tab = open[((table.find(open, self.active) or 1) - 1 + step) % #open + 1]
		self:sfx("tab")
		self:select(tab)
		GuiService.SelectedObject = tab.plate
	end
end

function Window:reveal(object)
	local page = self.active and self.active.page
	if not page or not object:IsDescendantOf(page) then return end
	local top = object.AbsolutePosition.Y - page.AbsolutePosition.Y
	local below = math.min(top + object.AbsoluteSize.Y + 16 - page.AbsoluteSize.Y, top - 8)
	local shift = top < 0 and top - 8 or math.max(below, 0)
	if shift ~= 0 then
		self:tween(page, { CanvasPosition = vec(0, math.max(page.CanvasPosition.Y + shift, 0)) }, "glide")
	end
end

function Window:anchor(object, seconds)
	local page = self.active and self.active.page
	if not page or not self.animate then return end
	local home, left = object.AbsolutePosition.Y, seconds
	if self.anchored then
		self.anchored:Disconnect()
	end
	local connection
	connection = RunService.PreRender:Connect(function(delta)
		left -= delta
		if self.dead or left <= 0 or not object:IsDescendantOf(page) or self.held then
			connection:Disconnect()
			return
		end

		local drift = object.AbsolutePosition.Y - home
		if math.abs(drift) >= 1 then
			page.CanvasPosition = vec(0, math.max(page.CanvasPosition.Y + drift, 0))
		end
	end)

	self.anchored = connection
end

function Window:seek(quiet)
	local query = fold(trim(self.search.Text))
	local searching = query ~= ""
	self.wipe.Visible = self.search.Text ~= ""
	if searching ~= (self.searching == true) then
		self.searching = searching
		if searching and not self.finder then
			self:buildFinder()
		end
		if not quiet and self.active then
			self:open(self.active)
			self:point("soft")
		end
	end

	if searching then
		self:match(query)
	end
end

function Window:buildFinder()
	self.finder, self.results = self:scroller(self.body, { Size = dim(1, -8, 1, 0) }, 4, EDGE - 8, 36, EDGE)
	self:stack(self.results, 2)
	watch(self.finder, "CanvasPosition", function()
		self:shade()
	end)

	self.lines = {}
	self.nothing = self:text(self.results, self.strings.empty, {
		Size = dim(1, 0, 0, 96),
		TextColor3 = "muted",
		TextXAlignment = CENTER,
		LayoutOrder = 1000,
		Visible = false,
	})
end

function Window:buildLine(index)
	local button = self:click(self.results, {
		Size = dim(1, 0, 0, self.row + 4),
		BackgroundColor3 = "raised",
		LayoutOrder = index,
		Corner = 8,
	})

	local line = { button = button }
	line.draw = self:react(button, function()
		return self.picked == line.element and 0 or 1
	end, 0.5, 0.2)
	line.title = self:text(button, "", {
		Position = dim(0, 12, 0.5, -18),
		Size = dim(1, -148, 0, 20),
		Face = "medium",
		RichText = true,
	})
	line.path = self:text(button, "", {
		Position = dim(0, 12, 0.5, 2),
		Size = dim(1, -148, 0, 16),
		TextSize = 13,
		TextColor3 = "muted",
	})
	line.value = self:text(button, "", {
		AnchorPoint = EAST,
		Position = dim(1, -12, 0.5, 0),
		Size = dim(0, 120, 1, 0),
		TextSize = 13,
		TextColor3 = "muted",
		TextXAlignment = RIGHT,
	})
	line.switch, line.drawSwitch = self:lever(button, dim(1, -13, 0.5, 0))
	line.seal = self:icon(button, "lock-closed", 14, { AnchorPoint = EAST, Position = dim(1, -62, 0.5, 0) })
	local cover = self:click(line.switch, {
		AnchorPoint = MIDDLE,
		Position = part(0.5, 0.5),
		Size = px(64, self.row),
		Selectable = false,
	})
	self:tap(cover, function()
		local element = line.element
		if element and not element.dead then
			element.activate()
			line.drawSwitch(element.value, "soft")
		end
	end)

	self:tap(button, function()
		self:visit(line.element)
	end)

	line.fill = function()
		local element = line.element
		line.title.TextTransparency = element.locked and 0.5 or 0
		line.seal.Visible = element.locked
		if element.kind == "toggle" then
			line.drawSwitch(element.value)
		else
			line.value.Text = element.describe and element.describe() or ""
		end
	end

	self.lines[index] = line
	return line
end

function Window:match(query)
	local words = string.split(query, " ")
	local found = {}

	local function sift(tolerant)
		for order, element in self.elements do
			if element.label and element:exposed() then
				local name, rest = element:index()
				local score = 0
				for _, word in words do
					if word ~= "" then
						local at = string.find(name, word, 1, true)
						local gain = at == 1 and 6
							or at and string.sub(name, at - 1, at - 1) == " " and 4
							or at and 3
							or string.find(rest, word, 1, true) and 1
							or tolerant and #word >= 4 and closest(word, string.split(name, " ")) and 1
							or nil
						if not gain then
							score = 0
							break
						end
						score += gain
					end
				end

				if score > 0 then
					table.insert(found, { element = element, score = score, order = order })
				end
			end
		end
	end

	sift(false)
	if #found == 0 then
		sift(true)
	end
	table.sort(found, function(a, b)
		if a.score ~= b.score then return a.score > b.score end
		return a.order < b.order
	end)

	self.found = found
	self.picked = found[1] and found[1].element or nil
	for index = 1, math.max(math.min(#found, RESULTS), #self.lines) do
		local hit = index <= RESULTS and found[index]
		local line = self.lines[index] or self:buildLine(index)
		line.button.Visible = hit ~= nil and hit ~= false
		line.element = hit and hit.element or nil
		if hit then
			local element = hit.element
			line.title.Text = self:highlight(self:say(element.label), words)
			line.path.Text = element.container:trace()
			local lever = element.kind == "toggle"
			line.switch.Visible = lever
			line.value.Visible = not lever
			line.fill()
			line.draw()
		end
	end
	self.nothing.Visible = #found == 0
	self:set(self.finder, { CanvasPosition = Vector2.zero })
end

function Window:highlight(label, words)
	local low = fold(label)

	local function escape(text)
		return (
			string.gsub(text, "[&<>\"']", {
				["&"] = "&amp;",
				["<"] = "&lt;",
				[">"] = "&gt;",
				['"'] = "&quot;",
				["'"] = "&apos;",
			})
		)
	end

	local from, to
	for _, word in words do
		if word ~= "" and not from then
			from, to = string.find(low, word, 1, true)
		end
	end

	if not from or #low ~= #label then return escape(label) end
	local color = "#" .. self.colors.link:ToHex()
	return escape(string.sub(label, 1, from - 1))
		.. `<font color="{color}">`
		.. escape(string.sub(label, from, to))
		.. "</font>"
		.. escape(string.sub(label, to + 1))
end

function Window:browse(step)
	local index = 0
	for position, line in self.lines do
		if line.element and line.element == self.picked then
			index = position
		end
	end

	local line = self.lines[index + step]
	if line and line.element then
		self.picked = line.element
		for _, other in self.lines do
			if other.element then
				other.draw()
			end
		end
		self:sfx("tick")
		local top = line.button.AbsolutePosition.Y - self.finder.AbsolutePosition.Y
		local under = top + line.button.AbsoluteSize.Y - self.finder.AbsoluteSize.Y
		local shift = top < 0 and top - 8 or under > 0 and under + 8 or 0
		if shift ~= 0 then
			self:tween(self.finder, { CanvasPosition = self.finder.CanvasPosition + vec(0, shift) }, "quick")
		end
	end
end

function Window:visit(element)
	if element and not element.dead then
		self:sfx("press")
		element:focus()
	end
end

function Window:cancel()
	local capture = self.capture
	self.capture = nil
	if capture and capture.ui then
		capture.ui.drawKey()
	end
end

function Window:chip(parent, back)
	local chip = self:click(parent, {
		AnchorPoint = EAST,
		Size = px(28, 28),
		AutomaticSize = WRAP,
		BackgroundColor3 = back,
		BackgroundTransparency = 0,
		TextColor3 = "muted",
		TextTruncate = Enum.TextTruncate.None,
		TextSize = 13,
		ZIndex = 3,
		Corner = 6,
	})
	self:pad(chip, 0, 9)
	return chip
end

function Window:listenKey(element)
	local previous = self.capture
	self.capture = previous ~= element and element or nil
	if previous and previous.ui then
		previous.ui.drawKey("quick")
	end
	element.ui.drawKey("quick")
end

function Window:relay(element)
	if self.searching then
		for _, line in self.lines do
			if line.element == element then
				line.fill()
			end
		end
	end
end

function Window:letgo()
	for element, code in table.clone(self.holds) do
		self.holds[element] = nil
		element.letgo(code)
	end
end

function Window:silent()
	return self.prefs.stealth
		and not self.visible
		and self.key ~= nil
		and (UserInputService.KeyboardEnabled or UserInputService.GamepadEnabled)
end

function Window:docked()
	return self.useDock and not self:silent()
end

function Window:show(state)
	if state == nil then
		state = not self.visible
	end
	if self.dead or self.leaving or self.blocked and state then return self end
	if not self.launched then
		self.startHidden = not state
		return self
	end

	if self.opened and state == self.visible then return self end
	local first = not self.opened
	self.opened = true
	self:release()
	self:cancel()
	self:hint(nil)
	self:sfx(state and "open" or "close")
	if state then
		self.visible = true
		self.unread = 0
		self.alerts.Visible = false
		self:point()
		self:rouse()
	else
		local selected = GuiService.SelectedObject
		if selected and selected:IsDescendantOf(self.screen) then
			GuiService.SelectedObject = nil
		end
		local box = UserInputService:GetFocusedTextBox()
		if box and box:IsDescendantOf(self.main) then
			box:ReleaseFocus()
		end
		self.visible = false
	end

	if self.asking then
		self.asking.shade.Visible = state
	end
	self:restack()
	self:placeToasts()
	self.rim.Visible = false
	self:present(self.main, state, function()
		self.rim.Visible = state and not self.touch
		if state and self.active then
			self:pick(self.active.plate)
		end
	end, true)
	if state then
		self:present(self.dock, false)
	else
		task.delay(self.animate and 0.06 or 0, function()
			if not self.dead and not self.visible and self:docked() then
				self:present(self.dock, true)
			end
		end)
	end
	self:refloat()
	if self.listing then
		self:binds(true)
	end
	self:emit(state and "opened" or "hidden")
	if not state and not first and not self.touch and self.key and not self.store.doc.preferences.greeted then
		self.store:prefer("greeted", true)
		if not self:silent() then
			self:notify(string.format(self.strings.hint, keyName(self.key)), nil, 5)
			self.unread, self.alerts.Visible = 0, false
		end
	end

	return self
end

function Window:quit()
	local strings, loose = self.strings, self.store.loose

	local function leave()
		self:close()
	end

	if not loose and not self.confirmClose then
		leave()
		return
	end

	local buttons = {
		{ text = strings.cancel },
		{ text = strings.close, kind = not loose and "danger" or nil, callback = leave },
	}

	if loose then
		table.insert(buttons, {
			text = strings.saveClose,
			kind = "accent",
			callback = function()
				self.store:commit()
				leave()
			end,
		})
	end
	self:dialog(strings.closeTitle, loose and strings.unsavedText or strings.closeText, buttons)
end

function Window:close()
	if self.leaving or self.dead then return end
	self.leaving = true
	if not self.launched then
		self:destroy()
		return
	end
	self:release()
	self:cancel()
	self:sfx("close")
	self.rim.Visible = false
	self:refloat()
	self:present(self.visible and self.main or self.dock, false, function()
		self:destroy()
	end)
end

function Window:avoid()
	self:refit()
	if not self.main then return end
	local box = UserInputService:GetFocusedTextBox()
	local raised = 0
	if UserInputService.OnScreenKeyboardVisible and box and box:IsDescendantOf(self.main) then
		local bottom = box.AbsolutePosition.Y - self.screen.AbsolutePosition.Y + box.AbsoluteSize.Y + self.raised + 12
		raised = math.max(bottom - self:ceiling(), 0)
	end

	if raised ~= self.raised then
		self.raised = raised
		self:arrange()
	end
end

function Window:on(event, callback)
	local list = self.events[event]
	if not list then
		complain(`Unknown event "{event}". Use opened, hidden, tab or closed.`)
		return function() end
	end
	table.insert(list, callback)
	return function()
		drop(list, callback)
	end
end

function Window:emit(event, ...)
	for _, callback in table.clone(self.events[event]) do
		fire(callback, ...)
	end
end

function Window:ready(callback)
	if self.launched then
		fire(callback)
	else
		table.insert(self.eager, callback)
	end

	return self
end

function Window:restack(lift)
	local above = lift or not self.visible and not (self.asking and self.asking.shade.Visible)
	self.deck.DisplayOrder = self.screen.DisplayOrder + (above and 1 or -1)
end

function Window:zones()
	local whole = GuiService:GetInsetArea(Enum.ScreenInsets.None)
	local device = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
	local bar = GuiService:GetInsetArea(Enum.ScreenInsets.TopbarSafeInsets)
	return device.Min - whole.Min, device.Max - whole.Min, bar.Min - whole.Min, bar.Max - whole.Min
end

function Window:fence(at, size)
	local full = self.deck.AbsoluteSize
	local low, high, first, last = self:zones()
	local x, y = at.X, at.Y

	local function keep(value, from, to)
		return math.clamp(value, from, math.max(to, from))
	end

	x = keep(x, MARGIN, full.X - size.X - MARGIN)
	y = keep(y, MARGIN, full.Y - size.Y - MARGIN)
	if y + size.Y > full.Y * 0.2 and y < full.Y * 0.8 then
		x = keep(x, math.max(low.X, MARGIN), math.min(high.X, full.X - MARGIN) - size.X)
	end
	if x + size.X > full.X * 0.2 and x < full.X * 0.8 then
		y = keep(y, math.max(low.Y, MARGIN), math.min(high.Y, full.Y - MARGIN) - size.Y)
	end
	local down = last.Y + MARGIN - y
	if down > MARGIN then
		local right, left = first.X + MARGIN - x, last.X - MARGIN - size.X - x
		if right > MARGIN then
			if right < down and last.X - first.X > size.X + MARGIN * 2 then
				x += right
			else
				y += down
			end
		elseif last.X < high.X - 1 and left < 0 then
			if -left < down then
				x += left
			else
				y += down
			end
		end
	end

	return vec(math.round(x), math.round(y))
end

function Window:stow(size, fraction)
	local room = self.deck.AbsoluteSize - size - vec(MARGIN, MARGIN) * 2
	return self:fence(vec(MARGIN, MARGIN) + room * fraction, size)
end

function Window:perch(size)
	local spot = self:stow(size, self.spot) - self:shift()
	self.main.Position = px(math.round(spot.X), math.round(spot.Y - self.raised))
end

function Window:moor()
	self.mooring = self:stow(self.dock.AbsoluteSize, self.berth)
	local spot = px(self.mooring.X, self.mooring.Y)
	local lifted = self.lifted[self.dock]
	if lifted then
		lifted.base += spot - lifted.rest
		lifted.rest = spot
		self:halt(lifted.stage, "Position")
		lifted.stage.Position = lifted.base
	else
		self.dock.Position = spot
	end
end

function Window:buildDock()
	self.dock = self:click(self.deck, {
		Raw = true,
		Size = px(0, self:px(self.touch and 44 or 40)),
		AutomaticSize = WRAP,
		Text = self.title,
		TextSize = math.round(15 * self.scale),
		BackgroundColor3 = "surface",
		BackgroundTransparency = 0,
		Visible = false,
		ZIndex = 5,
	})
	self:new("UISizeConstraint", self.dock, { MaxSize = vec(self:px(260), math.huge) })
	self:corner(self.dock, 22)
	self:shadow(self.dock, 14)
	self:pad(self.dock, 0, 18, 0, 34)
	self:stroke(self.dock)
	self:new("Frame", self.dock, {
		AnchorPoint = MIDDLE,
		Position = dim(0, -14, 0.5, 0),
		Size = px(8, 8),
		BackgroundColor3 = "accent",
		Corner = 4,
	})
	self.alerts = self:text(self.dock, tostring(self.unread), {
		AnchorPoint = MIDDLE,
		Position = dim(1, 10, 0, 4),
		Size = px(18, 18),
		BackgroundColor3 = "danger",
		BackgroundTransparency = 0,
		TextColor3 = "onDanger",
		TextXAlignment = CENTER,
		TextTruncate = Enum.TextTruncate.None,
		Face = "bold",
		TextSize = 12,
		Visible = self.unread > 0,
		Corner = 9,
	})
	watch(self.dock, "AbsoluteSize", function()
		self:moor()
	end)

	self:tap(self.dock, function()
		if not self.moved then
			self:show(true)
		end
	end)
end

function Window:floatable()
	return UserInputService.TouchEnabled and self.prefs.floating
end

function Window:floating(element)
	return element.id ~= nil and type(self.store:recall("floats")[element.id]) == "table"
end

function Window:float(element, state, spot)
	local id = element.id
	if not id or not element.floats or self:floating(element) == state then return end
	if state then
		self.store:mark("floats", id, spot or { 1, 0.3 })
	else
		self.store:mark("floats", id, if element.pinned then false else nil)
	end
	self:refloat(state and not spot and element or nil)
	if element.ui and element.ui.drawFloat then
		element.ui.drawFloat()
	end
end

function Window:refloat(fresh)
	for _, tile in self.tiles do
		self:discard(tile.button)
		tile.element.tile = nil
	end
	table.clear(self.tiles)
	if self.dead or not self.main or self.leaving or not self:floatable() or self:silent() then
		return
	end
	for _, element in self.elements do
		if self:floating(element) and element:exposed() then
			self:buildTile(element, element == fresh)
		end
	end
end

function Window:free(at, size, skip, clear)
	local function apart(from, area, gap)
		local before, after = from - size - at, at - from - area
		return before.X >= gap or before.Y >= gap or after.X >= gap or after.Y >= gap
	end

	for _, tile in self.tiles do
		if tile ~= skip and not apart(tile.spot, tile.area, 6) then return false end
	end
	if self.useDock and not apart(self.mooring, self.dock.AbsoluteSize, 6) then
		return false
	end
	if clear then
		local main, area, shift =
			self.main.Position, self.main.Size, GuiService:GetInsetArea(Enum.ScreenInsets.None).Min
		return at.Y > -shift.Y
			and at.Y + size.Y < self.deck.AbsoluteSize.Y * 0.72
			and (
				not self.visible
				or apart(vec(main.X.Offset, main.Y.Offset) - shift, vec(area.X.Offset, area.Y.Offset), 4)
			)
	end

	return true
end

function Window:nearest(at, size, skip, clear)
	local gap, full = size.X + MARGIN, self.deck.AbsoluteSize
	local across, down = { at.X }, { at.Y, self:shift().Y + MARGIN }
	for _, tile in self.tiles do
		if tile ~= skip then
			for _, shift in { -gap, gap } do
				table.insert(across, tile.spot.X + shift)
				table.insert(down, tile.spot.Y + shift)
			end
		end
	end

	for x = full.X - gap, 0, -gap do
		table.insert(across, x)
	end
	for y = MARGIN, full.Y, gap do
		table.insert(down, y)
	end
	local best, closest = nil, math.huge
	for _, x in across do
		for _, y in down do
			local spot = self:fence(vec(x, y), size)
			local far = (spot - at).Magnitude
			if far < closest and self:free(spot, size, skip, clear) then
				best, closest = spot, far
			end
		end
	end

	return best
end

function Window:placeTile(tile, at, motion, keep)
	local spot = self:free(at, tile.area, tile) and at or self:nearest(at, tile.area, tile) or at
	tile.spot = spot
	self:tween(tile.button, { Position = px(spot.X, spot.Y) }, motion)
	if keep then
		local share = self:fraction(spot, tile.area, vec(1, 0.3), self.deck.AbsoluteSize) * 1000
		self.store:mark("floats", tile.element.id, { math.round(share.X) / 1000, math.round(share.Y) / 1000 })
	end
end

function Window:shelf(tile)
	local at = self.deck.AbsoluteSize * vec(1, 0.3)
	local clear = self:nearest(at, tile.area, tile, true)
	return clear or self:fence(at, tile.area), clear ~= nil
end

function Window:arrangeTiles()
	local tiles = table.clone(self.tiles)
	table.clear(self.tiles)
	for _, tile in tiles do
		self:placeTile(tile, self:shelf(tile), "glide", true)
		table.insert(self.tiles, tile)
	end
end

function Window:buildTile(element, fresh)
	local size = self:px(TILES[self.prefs.tile])
	local button = self:click(self.deck, {
		Raw = true,
		Size = px(size, size),
		BackgroundColor3 = "surface",
		BackgroundTransparency = 0.06,
		Corner = 16,
	})
	self:shadow(button, 8)
	local ring = self:stroke(button, { Color = "line" })
	local mark, markColor
	if element.emblem then
		mark, markColor = self:emblem(button, element.emblem, 24, { TextColor3 = "text" })
	else
		mark = self:text(button, "", {
			AnchorPoint = MIDDLE,
			Position = part(0.5, 0.5),
			Size = dim(1, -6, 1, -8),
			Face = "medium",
			TextXAlignment = CENTER,
			TextTruncate = Enum.TextTruncate.SplitWord,
			TextWrapped = true,
			TextSize = self.prefs.tile == "Large" and 13 or self.prefs.tile == "Compact" and 10 or 11,
		})
		markColor = "TextColor3"
	end

	local seal
	local tile = { button = button, element = element, area = vec(size, size) }

	tile.draw = function(motion)
		local on, armed = element.lit(), element.armed ~= nil
		self:paint(button, "BackgroundColor3", armed and "danger" or on and "accent" or "surface", motion)
		self:paint(ring, "Color", armed and "danger" or on and "accent" or "edge", motion)
		self:paint(mark, markColor, armed and "onDanger" or on and "onAccent" or "text", motion)
		if not element.emblem then
			mark.Text = armed and self.strings.yes or self:say(element.label)
		end
		if element.locked and not seal then
			seal = self:icon(button, "lock-closed", 12, { Position = dim(1, -10, 0, 10), TextColor3 = "text" })
		end
		if seal then
			seal.Visible = element.locked
		end
		self:tween(button, { BackgroundTransparency = element.locked and 0.6 or 0.06 }, motion)
	end

	tile.draw()

	local saved = self.store:recall("floats")[element.id]
	local spot = self:stow(tile.area, vec(finite(saved[1], 1), finite(saved[2], 0.3)))
	if fresh then
		local outside
		spot, outside = self:shelf(tile)
		self:introduce(tile, outside)
	end
	self:placeTile(tile, spot, fresh and "glide" or nil, fresh)
	table.insert(self.tiles, tile)
	element.tile = tile
	self:placeToasts()

	local dragged = false
	self:grab(button, function(input)
		local start, from = flat(input.Position), button.Position
		local over = false
		dragged = false
		if element.press then
			element.press(true)
		end
		return function(position)
			local delta = flat(position) - start
			if not dragged and delta.Magnitude > 10 and not self.prefs.fixed then
				dragged = true
				button.ZIndex = 7
				if element.press then
					element.press(false)
				end
				self:restack(true)
				self:buildBin()
			end

			if dragged then
				spot = self:fence(vec(from.X.Offset, from.Y.Offset) + delta, tile.area)
				self:set(button, { Position = px(spot.X, spot.Y) })
				over = self:overBin(button)
			end
		end, function()
			if not dragged then
				if element.press then
					element.press(false)
				end
				return
			end
			self:discard(self.bin)
			self.bin = nil
			task.delay(0.1, function()
				dragged = false
			end)

			if self.dead then return end
			self:restack()
			if over then
				self:sfx("off")
				self:float(element, false)
				self:undoable(element.label, self.strings.deleted, function()
					self:float(element, true, saved)
				end)

				return
			end
			button.ZIndex = 1
			self:placeTile(tile, spot, "soft", true)
			saved = self.store:recall("floats")[element.id]
		end
	end)

	self:tap(button, function()
		if not dragged and not element.press then
			element.activate(true)
		end
	end)
end

function Window:introduce(tile, outside)
	local element = tile.element
	local pin = element.ui and element.ui.pin
	if pin and self.visible then
		local shift = self.screen.AbsolutePosition + GuiService:GetInsetArea(Enum.ScreenInsets.None).Min
		local at = pin.AbsolutePosition - shift
		tile.button.Position = px(math.round(at.X), math.round(at.Y))
		self:restack(true)
		task.delay(1.2, function()
			if not self.dead and not self.held then
				self:restack()
			end
		end)
	end

	if self.quiet then
		return
	elseif not outside and self.visible then
		self:notify(element.label, self.strings.behind, 4)
	elseif not self.store.doc.preferences.floated then
		self.store:prefer("floated", true)
		self:notify(element.label, self.strings.floated, 6)
	end
end

function Window:buildBin()
	local size = self:px(64)
	self.bin = self:new("Frame", self.deck, {
		Raw = true,
		AnchorPoint = vec(0.5, 1),
		Position = dim(0.5, 0, 1, -self:px(28)),
		Size = px(size, size),
		BackgroundColor3 = "surface",
		ZIndex = 6,
		Corner = 32,
	})
	self:stroke(self.bin, { Color = "danger", Thickness = 2 })
	self:icon(self.bin, "trash-can", 26, { TextColor3 = "danger" })
end

function Window:overBin(button)
	local bin = self.bin
	local gap = button.AbsolutePosition + button.AbsoluteSize / 2 - bin.AbsolutePosition - bin.AbsoluteSize / 2
	local over = gap.Magnitude < bin.AbsoluteSize.X * 0.8
	self:paint(bin, "BackgroundColor3", over and "raised" or "surface", "quick")
	return over
end

function Window:placeToasts()
	local screen = self.screen.AbsoluteSize
	local bottom = self.toastPlace == "bottom"
	if self.touch and not bottom then
		self:crownToasts()
		return
	end

	local top, band = self.toastPlace == "top", math.min(self:px(320), screen.X - 24)
	if self.visible and self.main then
		local low = self.main.Position.X.Offset
		local high = low + self.main.Size.X.Offset
		local beside = (if self.rtl then low else screen.X - high) - 24
		band = if beside >= 240 then math.min(band, beside) else band
	end

	local x = self.rtl and 0 or 1
	self.toastArea.AnchorPoint = vec(x, 0)
	self.toastArea.Position = dim(x, self.rtl and 12 or -12, 0, 12)
	self.toastArea.Size = dim(0, math.floor(band), 1, -24)
	self.toastList.VerticalAlignment = top and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom
	self.toastLimit = math.clamp(screen.Y // self:px(110), 1, 4)
	self.more.LayoutOrder = top and 1e6 or -1
end

function Window:crownToasts()
	local full, shift = self.deck.AbsoluteSize, self:shift()
	local _, _, first, last = self:zones()
	local band = math.min(self:px(300), full.X - MARGIN * 2)
	local low, high = math.max(first.X, 0) + MARGIN, math.min(last.X, full.X) - MARGIN - band
	local x, y = (full.X - band) / 2, MARGIN
	if low <= high then
		x = math.clamp(x, low, high)
	else
		low, high = MARGIN, full.X - MARGIN - band
		y = last.Y + 4
	end

	local function dodge(at, size)
		local left, right, under = at.X - band - 6, at.X + size.X + 6, at.Y + size.Y + 6
		if x <= left or x >= right or y >= under or at.Y >= y + 72 then
			return
		elseif left >= low then
			x = left
		elseif right <= high then
			x = right
		elseif under < full.Y * 0.3 then
			y = under
		end
	end

	if self.dock and self.dock.Visible then
		dodge(self.mooring, self.dock.AbsoluteSize)
	end
	for _, tile in self.tiles do
		dodge(tile.spot, tile.area)
	end
	self.toastArea.AnchorPoint = Vector2.zero
	self.toastArea.Position = px(math.round(x - shift.X), math.round(y - shift.Y))
	self.toastArea.Size = px(math.floor(band), math.floor(full.Y - y))
	self.toastList.VerticalAlignment = Enum.VerticalAlignment.Top
	self.toastLimit = if full.Y < 500 then 1 else 2
	self.more.LayoutOrder = 1e6
end

local function idle() end

function Window:notify(title, message, seconds, kind, actions)
	if type(title) == "table" then
		title, message, seconds, kind, actions = title.title, title.message, title.seconds, title.kind, title.actions
	end
	local entry = {
		title = tostring(title or ""),
		message = message ~= nil and tostring(message) or "",
		tone = TONES[kind] or INFO,
		actions = actions,
		repeats = 1,
	}

	local function lasting(value)
		local natural = 3 + (utf8.len(entry.title .. entry.message) or 0) / 45
		entry.span = math.max(finite(value, natural), 0)
	end

	lasting(seconds)
	if not self.dead and not self.visible and self.launched and self.useDock then
		self.unread += 1
		self.alerts.Text = tostring(math.min(self.unread, 99))
		self.alerts.Visible = true
	end
	entry.signature = not actions and table.concat({ entry.title, entry.message, entry.tone.color }, "\0") or nil
	for _, list in { self.toasts, self.backlog } do
		for _, other in list do
			if entry.signature and other.signature == entry.signature then
				other.repeats += 1
				if other.draw then
					other.draw()
					other.resume()
				end

				return other.handle
			end
		end
	end

	if self.dead or self:silent() then
		return { close = idle, update = idle, progress = idle }
	end

	entry.handle = {
		close = function()
			self:dismiss(entry)
		end,
		update = function(newTitle, newMessage, newKind, newSeconds)
			entry.signature, entry.repeats = nil, 1
			entry.title = newTitle ~= nil and tostring(newTitle) or entry.title
			entry.message = newMessage ~= nil and tostring(newMessage) or entry.message
			entry.tone = newKind and (TONES[newKind] or INFO) or entry.tone
			lasting(newSeconds)
			if entry.draw then
				if newKind then
					self:sfx(entry.tone.cue)
				end
				entry.draw()
				entry.resume()
			end
		end,
		progress = function(value)
			entry.value = math.clamp(finite(value, 0), 0, 1)
			if entry.draw then
				entry.draw()
			end
		end,
	}
	table.insert(self.backlog, entry)
	self:serve()
	return entry.handle
end

function Window:undoable(title, message, back)
	self:notify(title, message, 8, "success", { { text = self.strings.undo, callback = back } })
end

function Window:serve()
	while not self.dead and #self.backlog > 0 do
		local busy, lasting = 0, 0
		for _, entry in self.toasts do
			if entry.span == 0 then
				lasting += 1
			else
				busy += 1
			end
		end

		if busy + math.min(lasting, self.toastLimit - 1) >= self.toastLimit then break end
		self:raise(table.remove(self.backlog, 1))
	end
	self.more.Visible = #self.backlog > 0
	self.moreText.Text = `+{#self.backlog}`
end

function Window:dismiss(entry)
	if self.dead then return end
	if drop(self.backlog, entry) then
		self:serve()
	elseif drop(self.toasts, entry) then
		entry.hide()
		self:serve()
	end
end

function Window:raise(entry)
	self:placeToasts()
	self:sfx(entry.tone.cue)
	self.count += 1
	local holder = self:plain(self.toastArea, {
		Size = part(1, 0),
		LayoutOrder = self.count,
	})

	local snug = if self.touch then 8 else 12
	local away = if self.touch then dim(0, 0, 0, -120) else dim(1.2, 0, 0, 4)
	local toast = self:click(holder, {
		Position = away,
		Size = part(1, 0),
		AutomaticSize = GROW,
		BackgroundColor3 = "surface",
		BackgroundTransparency = 0,
		Selectable = false,
		Corner = 12,
	})
	self:shadow(toast, 14)
	self:stroke(toast)
	local content = self:plain(toast, { Size = part(1, 0), AutomaticSize = GROW })
	self:pad(content, snug, 44, snug, 44)
	self:stack(content, 2)
	local heading = self:prose(content, "", { Face = "medium", TextColor3 = "text", LayoutOrder = 1 })
	local detail = self:prose(content, "", { TextSize = 13, LayoutOrder = 2 })
	local emblem = self:icon(toast, entry.tone.icon, 20, {
		Position = px(24, snug + 9),
		Face = self.glyphs and "solid" or "medium",
		TextColor3 = entry.tone.color,
	})

	local shut = self:click(toast, { AnchorPoint = MIDDLE, Position = dim(1, -22, 0, snug + 9), Size = px(40, 40) })
	self:icon(shut, "x", 14)

	local timer, fill

	local function pause()
		if timer then
			task.cancel(timer)
			timer = nil
		end
	end

	local function measure()
		if not entry.gone then
			self:halt(holder, "Size")
			holder.Size = dim(1, 0, 0, toast.AbsoluteSize.Y + 8)
		end
	end

	entry.resume = function()
		pause()
		if entry.span > 0 and not entry.gone then
			timer = task.delay(entry.span, function()
				timer = nil
				self:dismiss(entry)
			end)
		end
	end

	entry.hide = function()
		entry.gone, entry.draw = true, nil
		pause()
		if self.animate then
			self:tween(toast, { Position = away }, "soft")
		else
			toast.Visible = false
		end
		self:tween(holder, { Size = part(1, 0) }, "glide")
		task.delay(self.animate and 0.36 or 0, function()
			if not self.dead then
				self:discard(holder)
			end
		end)
	end

	entry.draw = function()
		local name = self:say(entry.title)
		heading.Text = entry.repeats > 1 and `{name}  ×{entry.repeats}` or name
		detail.Text, detail.Visible = self:say(entry.message), entry.message ~= ""
		self:paint(emblem, "TextColor3", entry.tone.color, "soft")
		emblem.Text = self:glyph(entry.tone.icon)
		if entry.value and not fill then
			local meter = self:plain(content, {
				Size = dim(1, 0, 0, 10),
				LayoutOrder = 3,
			})

			local track = self:new("Frame", meter, {
				Position = px(0, 6),
				Size = dim(1, 0, 0, 4),
				BackgroundColor3 = "track",
				Corner = 2,
			})
			fill = self:new("Frame", track, { Size = part(0, 1), BackgroundColor3 = "accent", Corner = 2 })
		end

		if fill then
			self:tween(fill, { Size = part(entry.value, 1) }, "glide")
		end
	end

	entry.draw()
	if entry.actions then
		local bar = self:plain(content, {
			Size = dim(1, 0, 0, self.item + 8),
			LayoutOrder = 4,
		})
		self:pad(bar, 8, 0, 0, 0)
		self:stack(bar, 8, HORIZONTAL).HorizontalFlex = FILL
		for index, action in entry.actions do
			self:button(
				bar,
				tostring(action.text or ""),
				action.kind,
				{ Size = part(0, 1), LayoutOrder = index },
				function()
					self:dismiss(entry)
					fire(action.callback)
				end
			)
		end
	end

	table.insert(self.toasts, entry)
	watch(toast, "AbsoluteSize", measure)
	measure()
	if self.animate then
		self:tween(toast, { Position = px(0, 4) }, "glide")
	else
		self:set(toast, { Position = px(0, 4), BackgroundTransparency = 1 })
		self:tween(toast, { BackgroundTransparency = 0 }, "quick")
	end
	entry.resume()
	self:tap(shut, entry.handle.close)
	self:grab(toast, function(input)
		local start, rest, swiped = input.Position.X, toast.Position, false
		pause()
		return function(position)
			local shift = position.X - start
			self:halt(toast, "Position")
			toast.Position = rest + px(math.abs(shift) > 8 and shift or 0, 0)
			swiped = math.abs(shift) > 60
		end, function()
			if swiped then
				self:dismiss(entry)
			elseif not entry.gone then
				self:tween(toast, { Position = px(0, 4) }, "soft")
				entry.resume()
			end
		end
	end)

	self:tap(toast, function()
		if not entry.actions then
			self:dismiss(entry)
		end
	end)

	toast.MouseEnter:Connect(function()
		if not isTouch() then
			pause()
		end
	end)

	toast.MouseLeave:Connect(entry.resume)
end

function Window:confirm(title, message, danger)
	return await(function(answer)
		self:dialog(title, message, {
			{ text = self.strings.cancel, value = false },
			{ text = self.strings.yes, kind = danger and "danger" or "accent", value = true },
		}, function(value)
			answer(value == true)
		end)
	end)
end

function Window:prompt(title, message, placeholder, default, check)
	return await(function(answer)
		self:dialog(title, message, {
			{ text = self.strings.cancel, value = false },
			{ text = self.strings.yes, kind = "accent", value = true },
		}, function(value, text)
			answer(value and text or nil)
		end, { field = { PlaceholderText = self:say(placeholder or ""), Text = default or "" }, check = check })
	end)
end

function Window:choose(title, message, items)
	return await(function(answer)
		self:dialog(title, message, { { text = self.strings.cancel } }, answer, { items = items })
	end)
end

function Window:theme(theme)
	if type(theme) == "string" then
		return self:preference("theme", theme)
	elseif type(theme) == "table" then
		self.custom = theme
		self:recolor("soft")
		self:sync()
	end

	return self
end

function Window:preference(key, value)
	local prefs = self.prefs
	if value == nil then return prefs[key] end
	if key == "theme" then
		if self:design(value) then
			self:dress(value, {})
		else
			complain(`Unknown theme "{value}"`)
		end

		return self
	elseif key == "key" then
		value = chord(value)
		if value or self.useDock and not prefs.stealth then
			self.key = value
			self.store:prefer(key, value or "")
		else
			self:notify(self.strings.keyKept, nil, nil, "warning")
		end
		self:sync()
		return self
	end

	local ok, clean = admit(key, value)
	if not ok then
		complain(`Preference "{key}" cannot be {tostring(value)}`)
		return self
	end
	prefs[key] = clean
	self.store:prefer(key, clean)
	if table.find(SEEDS, key) then
		self:repaint()
	elseif key == "size" then
		self:arrange()
	elseif key == "language" then
		self:relabel()
	elseif key == "tile" or key == "floating" then
		self:refloat()
		self:redraw()
	elseif key == "stealth" and clean and not self.key then
		self:preference("key", KEY.RightControl)
	end
	self:sync()
	return self
end

function Window:repaint()
	if self.repainting then return end
	self.repainting = true
	RunService.PreRender:Once(function()
		self.repainting = false
		if not self.dead then
			self:recolor()
		end
	end)
end

function Window:redraw()
	for _, element in self.elements do
		if element.ui and element.ui.drawFloat then
			element.ui.drawFloat()
		end
	end
end

function Window:relabel()
	self:tongue()
	for _, element in self.elements do
		element.found = nil
	end
	if self.config then
		self.config:remove()
		self.config = nil
	end

	if self.launched then
		local open = self.active and self.active.removed
		self:buildSettings()
		if open then
			self.active = self.config
		end
	end
	self:rebuild()
end

function Window:adopt(saved)
	local prefs = self.prefs
	self:absorb(saved)
	if type(saved.key) == "string" then
		local key = chord(saved.key)
		if key or saved.key == "" and self.useDock and not prefs.stealth then
			self.key = key
		end
	end

	local place = type(saved.place) == "table" and saved.place or {}

	local function unpack(value, low, high, fallback)
		if type(value) ~= "table" then return fallback end
		return vec(
			math.clamp(finite(value[1], fallback.X), low, high),
			math.clamp(finite(value[2], fallback.Y), low, high)
		)
	end

	self.spot = unpack(place.spot, 0, 1, self.spot)
	self.berth = unpack(place.berth, 0, 1, self.berth)
	if type(place.size) == "table" then
		self.size, self.sized = unpack(place.size, 280, 3000, self.size), true
	end
	self:recolor()
end

function Window:sync()
	local seed = self:base()
	for key, control in self.controls do
		if control.dead then
			continue
		elseif table.find(SEEDS, key) then
			control.initial = seed[key]
			control:set(self.prefs[key] and unhex(self.prefs[key]) or seed[key], true)
			control:draw()
		elseif key == "key" then
			control:set(unchord(self.key), true)
		elseif self.prefs[key] ~= nil then
			control:set(self.prefs[key], true)
		end
	end

	if self.drawThemes then
		self.drawThemes()
	end
end

function Window:configure()
	if self.active == self.config then
		local back = self.previous
		if not back or back.removed or not back.visible then
			back = self.tabs[1] ~= self.config and self.tabs[1] or nil
		end
		if back then
			self:select(back)
		end
	else
		self.previous = self.active
		self:select(self.config)
	end
end

function Window:buildSettings()
	local strings, prefs = self.strings, self.prefs
	self.restocking = true
	local tab = self:tab(strings.settings)
	self.restocking = false
	self.config, tab.path = tab, "@"
	table.clear(self.controls)

	local function bind(key, element)
		element.persist = false
		self.controls[key] = element
		return element
	end

	local function choose(key)
		return function(value)
			self:preference(key, value)
		end
	end

	local function switch(section, key, desc)
		bind(key, section:toggle(strings[key], prefs[key], choose(key), { desc = desc }))
	end

	local look = tab:section(strings.appearance)
	self:buildThemes(look)
	local seed = self:seed()
	for _, key in SEEDS do
		bind(
			key,
			look:color(strings[key], seed[key], function(color)
				self:preference(key, hex(color) == hex(self:base()[key]) and "" or color)
			end, { live = true })
		)
	end

	local function sized(value)
		return strings[string.lower(value)]
	end

	bind("size", look:segmented(strings.size, SIZE_NAMES, prefs.size, choose("size"), { format = sized }))
	local languages = { "auto" }
	for _, code in LANGUAGES do
		table.insert(languages, code)
	end
	bind(
		"language",
		look:dropdown(strings.language, languages, prefs.language, choose("language"), {
			format = function(code)
				return LANGUAGE_NAMES[code] or strings.auto
			end,
		})
	)

	local feel = tab:section(strings.experience)
	switch(feel, "sound")
	bind(
		"volume",
		feel:slider(strings.volume, 0, 1, prefs.volume, choose("volume"), {
			step = 0.05,
			needs = self.controls.sound,
			format = function(value)
				return math.round(value * 100) .. "%"
			end,
		})
	)

	if UserInputService.TouchEnabled or UserInputService.GamepadEnabled then
		switch(feel, "haptics")
	end
	if UserInputService.KeyboardEnabled or UserInputService.GamepadEnabled then
		switch(feel, "stealth", strings.stealthText)
	end
	if UserInputService.KeyboardEnabled then
		bind(
			"key",
			feel:keybind(strings.key, unchord(self.key), nil, {
				changed = function(value)
					self:preference("key", value or "")
				end,
			})
		)
	end

	if UserInputService.TouchEnabled then
		local section = tab:section(strings.floating)
		switch(section, "floating", strings.floatingText)
		bind(
			"tile",
			section:segmented(strings.tile, SIZE_NAMES, prefs.tile, choose("tile"), {
				format = sized,
				needs = self.controls.floating,
			})
		)
		bind("fixed", section:toggle(strings.fixed, prefs.fixed, choose("fixed"), { needs = self.controls.floating }))
		section:button(strings.arrange, function()
			self:arrangeTiles()
		end, { needs = self.controls.floating })
	end

	if self.store.shown then
		self:buildProfiles(tab)
	end
	if self.pass then
		self:buildAccess(tab)
	end
	local last = tab:section()
	last:button(strings.resetSettings, function()
		self:resetPreferences()
	end, { confirm = true, kind = "danger" })
	for _, element in self.elements do
		if element.root == tab then
			element.system = true
			element.persist = false
			element.floats = false
		end
	end
end

function Window:resetPreferences()
	local before = self.store:snapshot()

	local function restart()
		local fresh = table.clone(self.factory)
		for _, key in SEEDS do
			self.prefs[key] = nil
		end
		merge(self.prefs, fresh)
		self.custom = self.firstTheme
		self.key = self.firstKey
		self.spot, self.berth = MIDDLE, vec(0.5, 0)
		self.size, self.sized = self.firstSize, self.firstSized
		self:adopt(self.store.doc.preferences)
		self:relabel()
		self:sync()
	end

	local kept = self.store.doc.preferences
	self.store.doc.preferences = {}
	for _, key in { "floats", "folds", "greeted", "floated", "themes", "keys" } do
		self.store.doc.preferences[key] = kept[key]
	end
	self.store:touch()
	restart()
	self:undoable(self.strings.restored, nil, function()
		before()
		restart()
	end)
end

function Window:dress(name, seeds, custom)
	self.custom, self.prefs.theme = custom, name
	self.store:prefer("theme", name)
	for _, key in SEEDS do
		self.prefs[key] = seeds[key]
		self.store:prefer(key, seeds[key])
	end
	self:recolor("soft")
	self:sync()
end

function Window:keepThemes(list)
	self.designs = list
	self.store:prefer("themes", list)
	if self.listThemes then
		self.listThemes()
	end
end

function Window:themeIndex(name)
	for index, item in self.designs do
		if item.name == name then return index end
	end
	return nil
end

function Window:themeNames()
	local names, extra = { "dark", "light" }, {}
	for name in THEMES do
		if name ~= "dark" and name ~= "light" then
			table.insert(extra, name)
		end
	end
	table.sort(extra)
	table.move(extra, 1, #extra, 3, names)
	for _, item in self.designs do
		table.insert(names, item.name)
	end
	return names
end

function Window:themeTitle(name)
	return THEMES[name] and (self.strings[name] or string.gsub(name, "^%l", string.upper)) or name
end

function Window:themeFault(text, current)
	local name = profileName(text)
	if name == "" then
		return false, self.strings.nameless
	elseif name == current then
		return true
	end

	for _, other in self:themeNames() do
		if fold(name) == fold(other) or fold(name) == fold(self:themeTitle(other)) then
			return false, self.strings.taken
		end
	end

	return true
end

function Window:saveTheme()
	local strings = self.strings
	local index = self:themeIndex(self.prefs.theme)
	local current = index and self.prefs.theme or nil
	local answer = self:prompt(strings.saveTheme, current and strings.themeSame, strings.name, current, function(text)
		if #self.designs >= KEPT and profileName(text) ~= current then
			return false, strings.full
		end
		return self:themeFault(text, current)
	end)

	if not answer or self.dead then return end
	local name, seed = profileName(answer), self:seed()
	local item = { name = name, background = hex(seed.background), accent = hex(seed.accent), text = hex(seed.text) }
	local list = table.clone(self.designs)
	list[name == current and index or #list + 1] = item
	self.designs = list
	self:dress(name, {})
	self:keepThemes(list)
	self:notify(name, strings.themeSaved, nil, "success")
end

function Window:renameTheme()
	local strings, current = self.strings, self.prefs.theme
	local answer = self:prompt(strings.rename, nil, strings.name, current, function(text)
		return self:themeFault(text, current)
	end)

	local index = self:themeIndex(current)
	if not answer or not index then return end
	local list = table.clone(self.designs)
	list[index] = merge(table.clone(list[index]), { name = profileName(answer) })
	self.prefs.theme = list[index].name
	self.store:prefer("theme", self.prefs.theme)
	self:keepThemes(list)
end

function Window:deleteTheme()
	local strings, prefs = self.strings, self.prefs
	local index = self:themeIndex(prefs.theme)
	if not index then return end
	local before, seeds = self.designs, { background = prefs.background, accent = prefs.accent, text = prefs.text }
	local item, list = before[index], table.clone(before)
	table.remove(list, index)
	self:dress(self.factory.theme, {})
	self:keepThemes(list)
	self:undoable(item.name, strings.deleted, function()
		self.designs = before
		self:dress(item.name, seeds)
		self:keepThemes(before)
	end)
end

function Window:chooseTheme(name)
	local prefs, custom, old = self.prefs, self.custom, self.prefs.theme
	local seeds = { background = prefs.background, accent = prefs.accent, text = prefs.text }
	if name == old and not custom and next(seeds) == nil then return end
	self:sfx("tab")
	self:dress(name, {})
	if next(seeds) or custom then
		self:undoable(self.strings.themeChanged, nil, function()
			self:dress(old, seeds, custom)
		end)
	end
end

function Window:buildThemes(section)
	local strings = self.strings
	local element = section:element("custom", strings.theme, {})
	local cards, row = {}, nil

	self.drawThemes = function()
		for name, ring in cards do
			local chosen = not self.custom and self.prefs.theme == name
			self:paint(ring, "Color", chosen and "accent" or "edge", "quick")
			ring.Thickness = chosen and 2 or 1
		end

		local mine = not self.custom and self:themeIndex(self.prefs.theme) ~= nil
		row[2]:show(mine)
		row[3]:show(mine)
	end

	element.mount = function(ui)
		local tall = 64
		ui.control = self:plain(element:slot(), { LayoutOrder = element.order })
		self:pad(ui.control, 12, 12)

		self.listThemes = function()
			for _, ring in cards do
				self:discard(ring.Parent)
			end
			table.clear(cards)
			local names, longest = self:themeNames(), 88
			for _, name in names do
				longest = math.max(longest, roomy(self:themeTitle(name)) + 24)
			end
			local across = math.clamp((self:room() + 8) // (longest + 8), 1, 4)
			across = math.ceil(#names / math.ceil(#names / across))
			for index, name in names do
				local seed = merge(table.clone(THEMES.dark), self:design(name))
				local column, line = (index - 1) % across, (index - 1) // across
				local tile = self:click(ui.control, {
					Position = dim(column / across, 8 * column / across, 0, line * (tall + 8)),
					Size = dim(1 / across, -8 * (across - 1) / across, 0, tall),
					BackgroundColor3 = seed.background,
					BackgroundTransparency = 0,
					Corner = 8,
				})
				cards[name] = self:stroke(tile, { Color = "edge" })
				self:new("Frame", tile, {
					Position = px(12, 12),
					Size = px(24, 8),
					BackgroundColor3 = seed.accent,
					Corner = 4,
				})
				self:new("TextLabel", tile, {
					Position = dim(0, 12, 1, -28),
					Size = dim(1, -16, 0, 18),
					BackgroundTransparency = 1,
					Text = self:themeTitle(name),
					Face = "medium",
					TextSize = 13,
					TextColor3 = seed.text,
					TextXAlignment = LEFT,
					TextTruncate = Enum.TextTruncate.AtEnd,
					AutoLocalize = false,
				})
				self:react(tile, 0, 0.1, 0.25)
				self:tap(tile, function()
					self:chooseTheme(name)
				end)
			end

			local lines = math.ceil(#names / across)
			ui.control.Size = dim(1, 0, 0, self:px(lines * (tall + 8) - 8) + self:px(12) * 2)
			self.drawThemes()
		end

		self.listThemes()

		ui.dropped = function()
			self.listThemes = nil
			table.clear(cards)
		end
	end

	element:finish()

	local function act(method)
		return function()
			self[method](self)
		end
	end

	row = section:buttons({
		{ strings.saveTheme, act("saveTheme") },
		{ strings.rename, act("renameTheme") },
		{ strings.delete, act("deleteTheme"), kind = "danger" },
	})
	self.drawThemes()
end

function Window:buildProfiles(tab)
	local strings, store = self.strings, self.store
	local section = tab:section(strings.profiles)

	local function describe()
		return strings[store.state == "saved" and not store.storage.lasting and "session" or store.state]
	end

	local function report(ok, reason)
		if not ok then
			self:notify(strings[reason] or strings.invalid, nil, nil, "warning")
		end
		return ok
	end

	local function fault(name)
		local ok, reason = store:vacant(profileName(name))
		return ok, strings[reason]
	end

	local status = section:label(describe())
	local save
	local profile = section:dropdown(strings.profile, store:list(), store:active(), function(name)
		if name then
			report(store:select(name))
		end
	end)

	local row = section:buttons({
		{
			strings.create,
			function()
				local name = self:prompt(strings.create, nil, strings.name, nil, fault)
				if name then
					report(store:create(name))
				end
			end,
		},
		{
			strings.rename,
			function()
				local name = self:prompt(strings.rename, nil, strings.name, store:active(), function(text)
					if profileName(text) == store:active() then return true end
					return fault(text)
				end)

				if name then
					report(store:rename(store:active(), name))
				end
			end,
		},
		{
			strings.delete,
			function()
				local back, name = store:snapshot(), store:active()
				if #store:list() == 1 then
					self:reset()
					self:undoable(strings.restored, nil, back)
				elseif report(store:delete(name)) then
					self:undoable(name, strings.deleted, back)
				end
			end,
		},
	})

	local auto = section:toggle(strings.autoSave, store:auto(), function(state)
		store:auto(state)
	end)

	save = section:button(strings.save, function()
		store:commit()
	end)

	save:show(not store:auto())

	local function label()
		row[3]:text(#store:list() == 1 and strings.resetValues or strings.delete)
	end

	label()
	section:buttons({
		{
			strings.export,
			function()
				if HOST.clip and pcall(HOST.clip, store:export()) then
					self:notify(strings.copied, nil, nil, "success")
					return
				end
				self:dialog(strings.settings, strings.copyText, {
					{ text = strings.done, kind = "accent" },
				}, nil, { field = { Text = store:export(), TextEditable = false } })
			end,
		},
		{
			strings.import,
			function()
				local text = self:prompt(strings.import, strings.importText, "{ }")
				if text then
					local back = store:snapshot()
					if report(store:import(text)) then
						self:undoable(strings.imported, nil, back)
					end
				end
			end,
		},
	})
	store.listeners = {}
	store:listen(function()
		if not status.dead then
			status:set(describe(), true)
			profile:list(store:list(), true)
			profile:set(store:active(), true)
			auto:set(store:auto(), true)
			save:show(not store:auto())
			label()
			self:drawUser()
		end
	end)
end

function Window:buildAccess(tab)
	local strings, pass = self.strings, self.pass
	local section = tab:section(strings.access)

	local function describe()
		return pass.expires and string.format(strings.accessLeft, self:duration(pass:left())) or strings.accessForever
	end

	local status = section:label(describe())
	section:button(strings.forget, function()
		pass:forget()
		self:close()
	end, { confirm = true, kind = "danger" })

	self.drawAccess = function()
		if not status.dead then
			status:set(describe(), true)
		end
		self:drawUser()
	end
end

function Window:guard()
	local pass = self.pass
	if not pass or not pass.expires then return end
	local marks = { 86400, 3600, 300 }
	self:track(task.spawn(function()
		while self.pass == pass do
			local left = pass:left()
			if left <= 0 then break end
			for index = #marks, 1, -1 do
				if left <= marks[index] then
					for other = index, 1, -1 do
						table.remove(marks, other)
					end
					self:notify(string.format(self.strings.ending, self:duration(left)), nil, 8, "warning")
					break
				end
			end

			if self.drawAccess then
				self.drawAccess()
			end
			task.wait(math.clamp(left > 3660 and 60 or 1, 0.05, math.max(left, 0.05)))
		end

		if self.pass == pass and not self.dead then
			self:lapse(pass)
		end
	end))
end

function Window:lapse(pass)
	fire(self.expired)
	local shown = self.visible
	self.blocked = true
	if self.asking then
		self.asking.close()
	end
	self:show(false)
	self.dock.Visible = false
	task.spawn(function()
		local fresh = pass:renew(self.strings.expired)
		if self.dead then
			return
		elseif not fresh then
			self:close()
			return
		end
		self.blocked = nil
		self.pass = fresh
		self:relabel()
		self:guard()
		self:show(shown)
		if not shown then
			self:refloat()
			self.dock.Visible = self:docked()
		end
	end)
end

function Window:get(id)
	return self.ids[id]
end

function Window:values()
	local data = {}
	for _, element in self.elements do
		if element.persist and element.id then
			data[element.id] = element.encode()
		end
	end

	return data
end

function Window:load(values)
	for _, element in table.clone(self.elements) do
		if type(values) == "table" and element.persist and element.id and values[element.id] ~= nil then
			element:restore(values[element.id])
			self.store:capture(element)
		end
	end

	return self
end

function Window:reset()
	for _, element in table.clone(self.elements) do
		if not element.system then
			element:reset()
		end
	end

	return self
end

function Window:watch(callback)
	table.insert(self.watchers, callback)
	return function()
		drop(self.watchers, callback)
	end
end

function Window:touched()
	if self.telling or #self.watchers == 0 then return end
	self.telling = true
	task.delay(0.3, function()
		self.telling = false
		if not self.dead then
			local data = self:values()
			for _, callback in table.clone(self.watchers) do
				fire(callback, data)
			end
		end
	end)
end

function Window:destroy()
	if self.dead then return end
	self:letgo()
	if self.store.timer then
		task.cancel(self.store.timer)
		self.store.timer = nil
		self.store:flush()
	end
	ContextActionService:UnbindAction(self.sink)
	local elements = self.elements
	self.elements = {}
	self:finish()
	for _, element in elements do
		element:release()
	end
	windows[self] = nil
	if registry.close[self.name] == self.shut then
		registry.close[self.name] = nil
	end
	fire(self.closed)
	self:emit("closed")
end

function Window:container(name, parent)
	self.serial += 1
	local container = setmetatable({
		window = self,
		name = name,
		parent = parent,
		order = self.serial,
		path = parent and (name and parent.path .. "/" .. name or parent.path) or name,
		items = {},
		visible = true,
	}, Container)
	container.root = parent and parent.root or container
	return container
end

function Window:group(name)
	table.insert(self.entries, { kind = "group", name = tostring(name) })
	self:restock()
	return self
end

function Window:tab(name, icon)
	local tab = self:container(tostring(name))
	tab.kind = "tab"
	tab.emblem = type(icon) == "table" and icon.icon or icon
	table.insert(self.tabs, tab)
	table.insert(self.entries, tab)
	self.active = self.active or tab
	self:restock()
	return tab
end

function Window:restock()
	if self.launched and not self.restocking then
		self.restocking = true
		task.defer(function()
			self.restocking = false
			if not self.dead then
				self:arrange()
				self:rebuild()
			end
		end)
	end
end

function Window:enqueue(element, pin)
	table.insert(self.waiting, { element = element, pin = pin })
	if self.launched and not self.kicked then
		self.kicked = true
		task.defer(function()
			self.kicked = false
			self:kick()
		end)
	end
end

function Window:kick()
	while not self.dead and #self.waiting > 0 do
		local entry = table.remove(self.waiting, 1)
		local element = entry.element
		if element.dead then
			continue
		elseif entry.pin then
			self.quiet = true
			self:float(element, true)
			self.quiet = false
		else
			element:send()
		end
	end
end

function Window:navigate(code)
	local selected = GuiService.SelectedObject
	local adjust = selected and self.adjust[selected]
	if adjust and (code == KEY.DPadLeft or code == KEY.DPadRight) then
		local direction = (code == KEY.DPadLeft) ~= self.rtl and -1 or 1
		adjust(direction)
		local turn = {}
		self.turning = turn
		task.spawn(function()
			task.wait(0.35)
			local count = 0
			while self.turning == turn and not self.dead do
				count += 1
				adjust(direction, count > 24 and 10 or count > 10 and 4 or 1)
				task.wait(0.07)
			end
		end)

		return true
	end

	if self.asking then
		if code == KEY.ButtonB then
			self.asking.close()
		end
		return code == KEY.ButtonB
	end

	if not selected or not self.visible or not selected:IsDescendantOf(self.main) then
		return false
	end
	if code == KEY.ButtonL1 then
		self:cycle(-1)
	elseif code == KEY.ButtonR1 then
		self:cycle(1)
	elseif code == KEY.ButtonB then
		self:show(false)
	else
		return false
	end

	return true
end

function Window:bindings()
	if not self.bound then
		local bound = {}
		for _, element in self.elements do
			local code = element:combo()
			if code then
				bound[code] = bound[code] or {}
				table.insert(bound[code], element)
			end
		end
		self.bound = bound
	end

	return self.bound
end

function Window:typed(code)
	local box = UserInputService:GetFocusedTextBox()
	if not box then return false end
	local step = code == KEY.Up and 1 or code == KEY.Down and -1 or 0
	if step ~= 0 then
		if box == self.search and self.searching then
			self:browse(-step)
		elseif self.typing[box] then
			self.typing[box](step)
		end
	end

	return true
end

function Window:catch(code: any, input: any)
	local capture = self.capture
	local kind = input.UserInputType
	if code == KEY.Escape or UserInputService:GetFocusedTextBox() then
		self:cancel()
		return
	elseif kind == INPUT.MouseButton1 or kind == INPUT.Touch then
		self:cancel()
		return
	elseif MODIFIERS[code.Name] and input.UserInputState == Enum.UserInputState.Begin then
		self.lone = code
		return
	end

	local name: string = code ~= KEY.None and code.Name or kind.Name
	if
		string.find(name, "Thumbstick", 1, true)
		or code == KEY.None and kind ~= INPUT.MouseButton2 and kind ~= INPUT.MouseButton3
	then
		return
	end
	self.capture = nil
	task.defer(function()
		if self.listing then
			self:binds(true)
		end
	end)

	local value = code ~= KEY.Backspace and (MODIFIERS[name] and name or self:prefixed() .. name) or ""
	if capture.trigger then
		capture:set({ at = value, mode = capture.mode })
	else
		capture:rekey(chord(value))
	end

	if capture.ui then
		capture.ui.drawKey("quick")
	end
	self:sfx("success")
	local owner = value ~= "" and self:owner(value, capture) or nil
	if owner then
		self:notify(capture.label, string.format(self.strings.clash, owner :: string), nil, "warning")
	end
end

function Window:prefixed()
	local prefix = ""
	for _, modifier in HELD do
		if UserInputService:IsKeyDown(modifier[2]) or UserInputService:IsKeyDown(modifier[3]) then
			prefix ..= modifier[1] .. "+"
		end
	end

	return prefix
end

function Window:binds(state)
	self.listing = state ~= false
	if self.sheet then
		self:discard(self.sheet)
		self.sheet = nil
	end

	if not self.listing or not self.launched or self.dead or not UserInputService.KeyboardEnabled or self:silent() then
		return self
	end
	self.sheet = self:new("Frame", self.screen, {
		Raw = true,
		AnchorPoint = WEST,
		Position = dim(0, MARGIN, 0.5, 0),
		Size = px(self:px(200), 0),
		AutomaticSize = GROW,
		BackgroundColor3 = "surface",
		BackgroundTransparency = 0.12,
		Corner = 12,
	})
	self:stroke(self.sheet)
	self:pad(self.sheet, 8, 12)
	self:stack(self.sheet, 0)
	for order, element in self.elements do
		local value = element:combo()
		if value and not element.system and element:exposed() then
			local row =
				self:text(self.sheet, element.label, { Size = dim(1, 0, 0, 24), TextSize = 13, LayoutOrder = order })
			self:text(row, keyName(value), { TextSize = 13, TextColor3 = "muted", TextXAlignment = RIGHT })
		end
	end

	return self
end

function Window:owner(value, except): string?
	if value == self.key and except ~= self.controls.key then return self.strings.key end
	for _, element in self:bindings()[value] or {} do
		if element ~= except then return self:say(element.label) end
	end
	return nil
end

function Window:keyed(input, processed)
	local code, kind = input.KeyCode, input.UserInputType
	if self.leaving then
		return
	elseif self.capture then
		self:catch(code, input)
		return
	end

	if isPress(input) then
		self:front(input.Position)
		return
	elseif self:typed(code) or self:navigate(code) or processed then
		return
	end

	local name = code ~= KEY.None and code.Name or kind.Name
	local prefix = MODIFIERS[name] and "" or self:prefixed()
	local bound = self:bindings()
	local chosen = prefix ~= "" and (bound[prefix .. name] or self.key == prefix .. name) and prefix .. name or name
	if chosen == self.key or code == self.gamepadKey and code ~= KEY.None then
		self:show()
		return
	elseif prefix .. name == "Ctrl+K" and not bound["Ctrl+K"] and self.visible and not self.asking then
		self.unfurl()
		task.defer(function()
			self.search:CaptureFocus()
		end)

		return
	end

	if self.asking or self.blocked then return end
	for _, element in table.clone(bound[chosen] or {}) do
		if element.dead or not element:exposed() then
			continue
		elseif element.trigger then
			self.holds[element] = name
			element.trigger()
		else
			element.activate(true)
		end
	end
end

function Window:front(position)
	if not self.visible or self.screen.DisplayOrder >= registry.order then return end
	local objects = playerGui:GetGuiObjectsAtPosition(position.X, position.Y)
	if objects[1] and objects[1]:IsDescendantOf(self.screen) then
		registry.order += 3
		self.screen.DisplayOrder = registry.order
		self:restack()
	end
end

function Window:listen()
	self:connect(UserInputService.InputBegan, function(input, processed)
		self:keyed(input, processed)
	end)

	self:connect(UserInputService.InputEnded, function(input)
		local code = input.KeyCode
		if code == KEY.DPadLeft or code == KEY.DPadRight then
			self.turning = nil
		end
		if self.capture and self.lone and self.lone == code then
			self:catch(code, input)
		end
		self.lone = nil
		local name = code ~= KEY.None and code.Name or input.UserInputType.Name
		for element, held in table.clone(self.holds) do
			if held == name then
				self.holds[element] = nil
				element.letgo()
			end
		end
	end)

	self:connect(UserInputService.WindowFocusReleased, function()
		self:release()
		self:letgo()
		self.turning = nil
	end)

	self:followKeyboard(function()
		self:avoid()
	end)

	self:connect(UserInputService.TextBoxFocused, function()
		self:avoid()
	end)

	self:follow(GuiService, "PreferredTextSize", function()
		self:sense()
		self:rebuild()
	end)

	self:follow(self.screen, "AbsoluteSize", function()
		self:arrange()
		self:avoid()
	end)

	for _, watched in { { self.deck, "AbsoluteSize" }, { GuiService, "TopbarInset" } } do
		self:follow(watched[1], watched[2], function()
			if self.launched and not self.dead then
				self:arrange()
				self:refloat()
			end
		end)
	end
	self:connect(self.screen.Destroying, function()
		self:destroy()
	end)

	ContextActionService:BindActionAtPriority(self.sink, function()
		local selected = GuiService.SelectedObject
		if selected and not self.dead and selected:IsDescendantOf(self.screen) then
			return Enum.ContextActionResult.Sink
		end
		return Enum.ContextActionResult.Pass
	end, false, 3000, KEY.ButtonB, KEY.ButtonL1, KEY.ButtonR1)
end

function Window:launch()
	self:land()
	if self.dead then return end
	self:tongue()
	self.launched = true
	if self.configurable then
		self:buildSettings()
	end
	if self.active == self.config and self.tabs[1] ~= self.config then
		self.active = self.tabs[1]
	end
	self:kick()
	self:arrange()
	self:guard()
	if self.dead then return end
	self:show(not self.startHidden)
	if self.listing then
		self:binds(true)
	end
	for _, callback in self.eager do
		fire(callback)
	end
	table.clear(self.eager)
end

function Container:section(title)
	local window = self.window
	title = title ~= nil and tostring(title) or nil
	local section = window:container(title, self)
	section.folded = title ~= nil and window.store:recall("folds")[section.path] == true
	self.group = nil
	table.insert(self.items, section)
	return section
end

function Container:trace()
	local names = {}
	local step = self
	while step do
		if step.name then
			table.insert(names, 1, self.window:say(step.name))
		end
		step = step.parent
	end

	return table.concat(names, self.window.rtl and "  ‹  " or "  ›  ")
end

function Container:weigh(item)
	local total = 1
	for _, child in item.elements or item.items do
		total += item.elements and 1 or self:weigh(child)
	end
	return total
end

function Container:mount()
	if self.page then return end
	local window = self.window
	local page, sheet = window:scroller(window.body, { Size = dim(1, -8, 1, 0) }, 4, EDGE - 8, 36, EDGE)
	self.page = page
	watch(page, "CanvasPosition", function()
		window:hint(nil)
		window:shade()
	end)

	self.columns, self.loads = {}, {}
	if window.wide then
		window:stack(sheet, EDGE, HORIZONTAL).HorizontalFlex = FILL
	end
	for index = 1, window.wide and 2 or 1 do
		local column = window:plain(sheet, {
			Size = part(window.wide and 0 or 1, 0),
			AutomaticSize = GROW,
			LayoutOrder = index,
		})
		window:stack(column, window.touch and 6 or 12)
		self.columns[index], self.loads[index] = column, 0
	end
	self.blank = window:text(sheet, window.strings.blank, {
		Size = dim(1, 0, 0, 96),
		TextColor3 = "muted",
		TextXAlignment = CENTER,
		LayoutOrder = 10,
		Visible = false,
	})
	self.pending, self.cursor = {}, 1

	local function collect(container)
		for _, item in container.items do
			if item.elements then
				table.move(item.elements, 1, #item.elements, #self.pending + 1, self.pending)
			else
				collect(item)
			end
		end
	end

	collect(self)
	self:pour(math.ceil(window.body.AbsoluteSize.Y / window:px(window.row)) * #self.columns + 4)
	if (self.scroll or 0) > 0 then
		local spot = vec(0, self.scroll * window.scale)
		if #self.pending >= self.cursor then
			self:pour(math.huge)
		end
		page.CanvasPosition = spot
		RunService.Heartbeat:Once(function()
			if page.Parent then
				page.CanvasPosition = spot
			end
		end)
	end
end

function Container:pour(limit)
	local count = 0
	while self.pending[self.cursor] and count < limit do
		local element = self.pending[self.cursor]
		self.cursor += 1
		if not element.dead and not element.ui then
			element:build()
			count += 1
		end
	end
	self:tidy()
	if self.pending[self.cursor] and not self.pump then
		self.pump = RunService.Heartbeat:Connect(function()
			if self.page then
				self:pour(SLICE)
			end
		end)
	elseif not self.pending[self.cursor] and self.pump then
		self.pump:Disconnect()
		self.pump = nil
	end
end

function Container:clear()
	if self.pump then
		self.pump:Disconnect()
		self.pump = nil
	end

	if self.page then
		self.scroll = self.page.CanvasPosition.Y / self.window.scale
		self.page = nil
	end
	self.plate, self.mark, self.padding, self.counter = nil, nil, nil, nil

	local function strip(container)
		container.frame, container.caption, container.arrow = nil, nil, nil
		for _, item in container.items do
			item.frame, item.column = nil, nil
			if item.elements then
				for _, element in item.elements do
					element:clear()
				end
			else
				strip(item)
			end
		end
	end

	strip(self)
end

function Container:slot(item)
	if self.parent then return self:surface() end
	if not item.column then
		item.column = self.loads[2] and self.loads[2] < self.loads[1] and 2 or 1
		self.loads[item.column] += self:weigh(item)
	end

	return self.columns[item.column]
end

function Container:surface()
	if self.frame then return self.frame end
	local window = self.window
	self.frame = window:plain(self.parent:slot(self), {
		Size = part(1, 0),
		AutomaticSize = GROW,
		LayoutOrder = self.order,
	})
	window:stack(self.frame, 0)
	if self.name then
		local caption = window:click(self.frame, {
			Size = dim(1, 0, 0, window.touch and 44 or 36),
			Text = window:say(self.name),
			TextSize = 13,
			TextColor3 = "muted",
			TextXAlignment = LEFT,
			TextYAlignment = Enum.TextYAlignment.Bottom,
			LayoutOrder = 0,
		})
		window:pad(caption, 0, 36, 8, 16)
		self.caption = caption
		self.arrow = window:icon(caption, self.folded and "chevron-small-right" or "chevron-small-down", 16, {
			Position = dim(1, 15, 1, -8),
			TextTransparency = self.folded and 0 or 0.5,
		})
		window:tap(caption, function()
			window:sfx(self.folded and "expand" or "collapse")
			self:fold(not self.folded)
		end)
	end

	return self.frame
end

function Container:fold(state)
	state = state ~= false
	if state == self.folded or not self.name or not self.parent then return self end
	self.folded = state
	local window = self.window
	window.store:mark("folds", self.path, state or nil)
	if self.arrow then
		self.arrow.Text = window:glyph(
			state and (window.rtl and "chevron-small-left" or "chevron-small-right") or "chevron-small-down"
		)
		self.arrow.TextTransparency = state and 0 or 0.5
	end

	if self.root.page then
		self.root:tidy()
	end
	return self
end

function Container:tidy()
	local any = false
	for _, item in self.items do
		local shown = false
		if item.elements then
			local list = {}
			for _, element in item.elements do
				local on, ui = element.visible, element.ui
				shown = shown or on
				if ui then
					ui.control.Visible, ui.line.Visible = on, false
					if ui.panel then
						ui.panel.Visible = on and (element.expanded or element.closing) == true
					end
					if on then
						table.insert(list, ui)
					end
				end
			end

			for index, ui in list do
				local before, after = list[index - 1], list[index + 1]
				ui.line.Visible = before ~= nil and not (before.plate and ui.plate)
				if ui.plate then
					ui.margin(before and before.plate and 4 or 8, after and after.plate and 4 or 8)
				end
			end
		else
			shown = item:tidy()
		end

		if item.frame then
			item.frame.Visible = shown and not self.folded
		end
		any = any or shown
	end

	if self.blank and not self.parent and self.page then
		self.blank.Visible = not any
	end
	return any and self.visible
end

function Container:refresh()
	local root = self.root
	if root.page and not root.stale then
		root.stale = true
		task.defer(function()
			root.stale = false
			if root.page and not root.window.dead then
				root:tidy()
			end
		end)
	end
end

function Container:show(state)
	state = state ~= false
	if state == self.visible then return self end
	self.visible = state
	local window = self.window
	if self.parent then
		self:refresh()
	else
		if self.plate then
			self.plate.Visible = state
		end
		for index, entry in window.entries do
			if entry.kind == "group" and entry.label and entry.label.Parent then
				entry.label.Visible = window:populated(index)
			end
		end

		if not state and window.active == self then
			for _, tab in window.tabs do
				if tab.visible and tab ~= window.config then
					window:select(tab)
					break
				end
			end
		end
	end
	window:refloat()
	return self
end

function Container:text(text)
	local window = self.window
	self.name = tostring(text)
	for _, element in window.elements do
		element.found = nil
	end
	if self.caption then
		self.caption.Text = window:say(self.name)
	end
	if self.plate and window.mode ~= "rail" then
		self.plate.Text = window:say(self.name)
	end
	if window.active == self and window.heading then
		window.heading.Text = window:say(self.name)
	end
	return self
end

function Container:select()
	self.window:select(self.root)
	return self
end

function Container:badge(value)
	local shown = value ~= nil and value ~= "" and value ~= 0 and value ~= false
	self.root.count = shown
		and (type(value) == "number" and value > 99 and "99+" or value ~= true and tostring(value) or " ")
		or nil
	self.root:drawBadge()
	return self
end

function Container:drawBadge()
	if not self.plate then return end
	local window, rail = self.window, self.window.mode == "rail"
	if self.count and not self.counter then
		self.counter = window:text(self.plate, "", {
			AnchorPoint = vec(rail and 0.5 or 1, 0.5),
			Position = rail and dim(1, -8, 0, 8) or dim(1, 24, 0.5, 0),
			Size = px(18, 18),
			AutomaticSize = WRAP,
			BackgroundColor3 = "accent",
			BackgroundTransparency = 0,
			TextColor3 = "onAccent",
			TextXAlignment = CENTER,
			TextTruncate = Enum.TextTruncate.None,
			Face = "bold",
			TextSize = 12,
			Corner = 9,
		})
		window:pad(self.counter, 0, 5)
	end

	if self.counter then
		self.counter.Visible = self.count ~= nil
		self.counter.Text = self.count or ""
		if not rail then
			self.padding[window.rtl and "PaddingLeft" or "PaddingRight"] =
				UDim.new(0, window:px(self.count and 32 or 12))
		end
	end
end

function Container:remove()
	if self.removed then return end
	self.removed = true
	local window = self.window
	for _, element in table.clone(window.elements) do
		local step = element.container
		while step and step ~= self do
			step = step.parent
		end
		if step then
			element:remove()
		end
	end

	if self.parent then
		drop(self.parent.items, self)
		if self.frame then
			window:discard(self.frame)
		end
		self:refresh()
		return
	end
	drop(window.tabs, self)
	drop(window.entries, self)
	if self.pump then
		self.pump:Disconnect()
		self.pump = nil
	end

	for _, object in { self.page or false, self.plate or false } do
		if object then
			window:discard(object)
		end
	end
	self.page, self.plate = nil, nil
	if window.previous == self then
		window.previous = nil
	end
	if window.active == self and self ~= window.config then
		window.active = nil
		local other = window.tabs[1]
		if other then
			window:select(other)
		end
	end
end

function Container:element(kind, text, options, host)
	local window = self.window
	text = text ~= nil and tostring(text) or nil
	local id = options.id or text and self.path .. "/" .. text
	if id and window.ids[id] then
		if options.id then
			complain(`The id "{id}" is already used`)
		end
		local number = 2
		while window.ids[`{id} {number}`] do
			number += 1
		end
		id = `{id} {number}`
	end
	window.serial += 2
	local element = setmetatable({
		window = window,
		container = self,
		root = self.root,
		order = window.serial,
		kind = kind,
		host = host,
		label = text,
		note = options.desc,
		about = options.tip,
		emblem = options.icon,
		id = id,
		needs = options.needs,
		action = options.callback,
		persist = options.save ~= false,
		visible = options.hidden ~= true,
		userLocked = options.locked == true,
		pinned = options.float == true,
		locked = false,
		watchers = {},
		connections = {},
		eager = options.run == true,
	}, Element)
	if host then
		table.insert(host.children, element)
	else
		if not self.group then
			window.serial += 2
			element.order = window.serial
			self.group = { elements = {}, order = window.serial, container = self }
			table.insert(self.items, self.group)
		end
		element.card = self.group
		table.insert(self.group.elements, element)
	end

	if id then
		window.ids[id] = element
	end
	table.insert(window.elements, element)
	return element
end

function Element.lit()
	return false
end

function Element:slot()
	local card = self.card
	if not card.frame then
		local window = self.window
		card.frame = window:new("Frame", card.container:slot(card), {
			Size = part(1, 0),
			AutomaticSize = GROW,
			BackgroundColor3 = "surface",
			LayoutOrder = card.order,
			Corner = 12,
		})
		window:pad(card.frame, 4)
		window:stack(card.frame, 0).HorizontalAlignment = Enum.HorizontalAlignment.Center
	end

	return card.frame
end

function Element:build()
	local ui, window = { side = {} }, self.window
	self.ui = ui
	self.mount(ui)
	ui.face = ui.face or ui.control
	if not self.host then
		ui.line = window:new("Frame", self:slot(), {
			Size = dim(1, -24, 0, 1),
			BackgroundColor3 = "line",
			LayoutOrder = self.order - 1,
			Visible = false,
		})

		if #ui.side > 0 then
			ui.lineup()
			watch(ui.face, "AbsoluteSize", ui.lineup)
		end
	end

	if ui.draw then
		ui.draw()
	end
	if self.about then
		self:explain()
	end
	self:drawLock()
end

function Element:explain()
	if not self.ui.explained then
		self.ui.explained = true
		self.window:tip(self.ui.face, function()
			return self.about
		end)
	end
end

function Element:clear()
	local ui = self.ui
	self.ui, self.expanded, self.closing, self.flashed = nil, false, false, nil
	if ui and ui.dropped then
		ui.dropped()
	end
	for _, child in self.children or {} do
		child:clear()
	end
end

function Element:draw(motion)
	local ui = self.ui
	if ui and ui.draw then
		ui.draw(motion and self:shown() and motion or nil)
	end
	if self.tile then
		self.tile.draw(motion)
	end
end

function Element:shown()
	local window = self.window
	return window.visible and window.active == self.root and not window.searching
end

function Element:exposed()
	if not self.visible or self.dead or self.host and not self.host.visible then
		return false
	end
	local step = self.container
	while step do
		if not step.visible then return false end
		step = step.parent
	end

	return true
end

function Element:index()
	if not self.found then
		local window, label = self.window, self.label or ""
		local rest = `{self.container:trace()} {label} {self.note or ""} {window:say(self.note) or ""}`
		self.found = { fold(window:say(label)), fold(rest) }
	end

	return self.found[1], self.found[2]
end

function Element:head(ui, spec)
	local window = self.window
	local start, share = self.emblem and 42 or 12, spec.share or 0
	local props = {
		Size = dim(1, 0, 0, window.row),
		BackgroundColor3 = "raised",
		BackgroundTransparency = 1,
		LayoutOrder = self.order,
		Corner = 8,
	}

	local parent = self:slot()
	if spec.plate then
		parent = window:plain(parent, {
			Size = dim(1, 0, 0, window.row + 16),
			LayoutOrder = self.order,
		})
		ui.control, ui.plate, ui.top, ui.bottom = parent, true, 8, 8
		props.Position, props.Size = px(12, 8), dim(1, -24, 0, window.row)
	end

	local face = spec.passive and window:new("Frame", parent, props) or window:click(parent, props)
	ui.control, ui.face = ui.control or face, face
	if self.emblem then
		ui.emblem = window:emblem(face, self.emblem, 18, { Position = dim(0, 21, 0, window.row / 2) })
	end
	ui.title = window:prose(face, self.label or "", {
		Position = px(start, 12),
		Face = "medium",
		TextColor3 = "text",
	})

	local function widths()
		local room = window:px(start) + (share > 0 and window:px(8) or ui.room or window:px(12)) + (ui.spare or 0)
		for _, object in { ui.title, ui.hint } do
			object.Size = dim(1 - share, -room, 0, 0)
		end
	end

	ui.widths = widths

	ui.lineup = function()
		local side = window.rtl and 1 or -1
		local at, tallest, before = window:px(12), 0, nil
		local spots = {}
		for _, item in ui.side do
			local object, slim = item.object, item.slim
			if object.Visible then
				local wide = object.AutomaticSize == Enum.AutomaticSize.None and object.Size.X.Offset
					or math.ceil(object.AbsoluteSize.X)
				if not before then
					at -= slim and (wide - window:px(slim)) / 2 or 0
				elseif slim ~= 16 and before.slim ~= 16 then
					at += window:px(8)
				end
				at += item.outset
				spots[object] = side * math.round(at)
				at += wide + item.outset
				tallest = math.max(tallest, object.Size.Y.Offset)
				before = item
			end
		end
		at += before and before.slim ~= 16 and window:px(8) or 0
		local total = face.AbsoluteSize.X
		local tight = #ui.side > 1 and total > 0 and share == 0 and total - window:px(start) - at < total * 0.4
		local drop = tight and tallest + window:px(4) or 0
		local middle = tight and ui.zone + math.floor(tallest / 2) - window:px(4) or math.floor(ui.zone / 2)
		for object, spot in spots do
			object.Position = dim(window.rtl and 0 or 1, spot, 0, middle)
		end
		ui.room = tight and window:px(12) or at
		widths()
		if drop ~= ui.drop then
			ui.drop = drop
			ui.fit()
		end
	end

	ui.fit = function()
		if self.ui ~= ui then return end
		local tall = ui.title.AbsoluteSize.Y
		tall = tall > 0 and tall or window:px(18)
		local more = ui.hint and ui.hint.Visible and ui.hint.AbsoluteSize.Y + 2 or 0
		local zone = math.max(window:px(spec.least or window.row), math.ceil(tall + more) + window:px(22))
		zone += zone % 2
		local top = math.floor((zone - tall - more) / 2)
		ui.zone = zone
		ui.title.Position = dim(ui.title.Position.X, UDim.new(0, top))
		if ui.hint then
			ui.hint.Position = dim(ui.hint.Position.X, UDim.new(0, top + math.ceil(tall) + 2))
		end
		if ui.emblem then
			ui.emblem.Position = dim(ui.emblem.Position.X, UDim.new(0, math.floor(zone / 2)))
		end
		local height = zone + window:px(spec.below or 0) + (ui.extra or 0) + (ui.drop or 0)
		face.Size = dim(face.Size.X, UDim.new(0, height))
		if ui.plate then
			face.Position = dim(face.Position.X, UDim.new(0, window:px(ui.top)))
			ui.control.Size = dim(1, 0, 0, height + window:px(ui.top) + window:px(ui.bottom))
		end

		if ui.place then
			ui.place(zone)
		end
		ui.lineup()
		if ui.tether then
			ui.tether()
		end
	end

	ui.margin = function(top, bottom)
		if ui.top ~= top or ui.bottom ~= bottom then
			ui.top, ui.bottom = top, bottom
			ui.fit()
		end
	end

	watch(ui.title, "AbsoluteSize", ui.fit)

	ui.describe = function()
		local text = window:say(self.flashed or self.note)
		if text and not ui.hint then
			ui.hint = window:prose(face, text, { Position = px(start, 30), TextSize = 13 })
			watch(ui.hint, "AbsoluteSize", ui.fit)
			widths()
		end

		if ui.hint then
			ui.hint.Text, ui.hint.Visible, ui.hint.ZIndex = text or "", text ~= nil, self.flashed and 9 or 1
			window:paint(ui.hint, "TextColor3", self.flashed and "warning" or "muted")
		end
		ui.fit()
	end

	widths()
	ui.describe()
	if spec.passive then
		face.MouseEnter:Connect(function()
			if not isTouch() and not self.locked then
				window:tween(face, { BackgroundTransparency = 0.5 }, "quick")
			end
		end)

		face.MouseLeave:Connect(function()
			window:tween(face, { BackgroundTransparency = 1 }, "soft")
		end)
	else
		window:react(face, spec.plate and 0 or 1, spec.plate and 0.25 or 0.5, spec.plate and 0.5 or 0.2, function()
			return not self.locked
		end)
	end

	return face
end

function Element:attach(ui, object, slim, outset)
	table.insert(ui.side, { object = object, slim = slim, outset = outset or 0 })
	if object.AutomaticSize ~= Enum.AutomaticSize.None then
		watch(object, "AbsoluteSize", function()
			if self.ui == ui then
				ui.lineup()
			end
		end)
	end

	return object
end

function Element:tap(button, sound, callback)
	self.window:tap(button, function()
		if not self:blocked() then
			self.window:sfx(sound)
			callback()
		end
	end)
end

function Element:tail(ui, icon, callback)
	local window = self.window
	local button = window:click(ui.face, {
		AnchorPoint = EAST,
		Size = px(window.touch and 40 or 32, window.touch and 44 or 32),
		BackgroundColor3 = "raised",
		ZIndex = 3,
		Corner = 8,
	})

	local mark = window:icon(button, icon, 16)
	window:react(button, 1, ui.plate and 1 or 0, 0)
	window:tap(button, callback)
	return button, mark
end

function Element:undoer(ui, keyOnly)
	local window = self.window

	ui.tether = function()
		if ui.restore and ui.restore.Visible then
			local title = ui.title
			local x = math.abs(title.Position.X.Offset)
				+ math.min(title.TextBounds.X, title.AbsoluteSize.X)
				+ window:px(16)
			ui.restore.AnchorPoint = MIDDLE
			ui.restore.Position =
				dim(window.rtl and 1 or 0, window.rtl and -x or x, 0, title.Position.Y.Offset + window:px(9))
		end
	end

	watch(ui.title, "TextBounds", ui.tether)
	return function()
		local changed = self.hotkey ~= self.firstKey or not keyOnly and not self:pristine()
		if changed and not ui.restore then
			ui.restore = self:tail(ui, "arrow-spin-counter-clockwise", function()
				if not self:blocked() then
					window:sfx("off")
					if not keyOnly then
						self:reset()
					end
					if self.hotkey ~= self.firstKey then
						self:rekey(self.firstKey)
					end
				end
			end)

			window:tip(ui.restore, function()
				return window.strings.reset
			end)
		end

		if ui.restore then
			ui.restore.Visible = changed
			ui.spare = changed and window:px(window.touch and 36 or 28) or 0
			ui.widths()
			ui.tether()
		end
	end
end

function Element:floater(ui)
	local window = self.window
	if not self.floats or not UserInputService.TouchEnabled then return end
	local mark
	ui.pin, mark = self:tail(ui, "pin", function()
		local state = not window:floating(self)
		window:sfx(state and "on" or "off")
		window:float(self, state)
	end)

	window:tip(ui.pin, function()
		return window:floating(self) and window.strings.unfloat or window.strings.float
	end)

	self:attach(ui, ui.pin, 16)

	ui.drawFloat = function()
		local pinned = window:floating(self)
		ui.pin.Visible = window.prefs.floating
		window:paint(mark, "TextColor3", pinned and "link" or "muted", "quick")
		if window.glyphs then
			mark.FontFace = window.faces[pinned and "solid" or "icon"]
		end
		ui.lineup()
	end

	ui.drawFloat()
end

function Element:keycap(ui)
	local window = self.window
	if not self.trigger and not self.firstKey and not self.hotkey or not UserInputService.KeyboardEnabled then
		return
	end
	local cap = self:attach(ui, window:chip(ui.face, ui.plate and "surface" or "raised"))
	local ring = window:stroke(cap, { Color = "accent", Transparency = 1 })
	window:tip(cap, function()
		return window.strings.change
	end)

	self:tap(cap, "press", function()
		window:listenKey(self)
	end)

	ui.drawKey = function(motion)
		local waiting = window.capture == self
		cap.Text = waiting and window.strings.press or keyName(self:combo()) or window.strings.none
		window:paint(cap, "TextColor3", (waiting or self.trigger and self.lit()) and "link" or "muted", motion)
		window:tween(ring, { Transparency = waiting and 0 or 1 }, motion)
	end

	ui.drawKey()
end

function Element:combo()
	return if self.trigger then self.value else self.hotkey
end

function Element:rekey(value)
	local window = self.window
	self.hotkey, window.bound = value, nil
	if self.id then
		window.store:mark("keys", self.id, if value ~= self.firstKey then value or "" else nil)
	end
	self:draw("quick")
	if window.listing then
		window:binds(true)
	end
end

function Element:panel(ui)
	local window = self.window
	local body = window:plain(self:slot(), {
		Raw = true,
		Size = part(1, 0),
		ClipsDescendants = true,
		LayoutOrder = self.order,
		Visible = false,
	})
	window:stack(body, 8)
	window:pad(body, 4, 12, 12)
	ui.panel = body
	return body
end

function Element:unfoldTo(motion, done)
	local panel, window = self.ui.panel, self.window
	local tall, count = window:px(4) + window:px(12), 0
	for _, child in panel:GetChildren() do
		if child:IsA("GuiObject") and child.Visible then
			tall += child.Size.Y.Offset
			count += 1
		end
	end
	tall += window:px(8) * math.max(count - 1, 0)
	window:tween(panel, { Size = dim(1, 0, 0, tall) }, motion, done)
end

function Element:expand(state, instant)
	local window, ui = self.window, self.ui
	if not ui or not ui.unfold or state == (self.expanded == true) then return end
	if state then
		if window.unfolded then
			window:anchor(ui.control, 0.4)
			window.unfolded:expand(false)
		end

		if not ui.panel then
			ui.unfold(self:panel(ui))
		end
	end
	self.expanded = state
	if not instant then
		window:sfx(state and "expand" or "collapse")
	end
	ui.arrow.Text = window:glyph(state and "chevron-small-up" or "chevron-small-down")
	local panel = ui.panel
	if state then
		window.unfolded = self
		self.closing = false
		panel.Visible = true
		if ui.unfolded then
			ui.unfolded()
		end
		ui.draw()
		self:unfoldTo(not instant and "glide" or nil, function()
			if self.expanded and self.ui == ui and not instant then
				window:reveal(panel)
			end
		end)

		return
	end

	if window.unfolded == self then
		window.unfolded = nil
	end
	self.closing = true
	window:tween(panel, { Size = part(1, 0) }, "soft", function()
		if not self.expanded and self.ui == ui then
			self.closing = false
			panel.Visible = false
		end
	end)
end

function Element:foldable(ui)
	local window = self.window
	ui.arrow = window:icon(ui.face, "chevron-small-down", 18, { AnchorPoint = EAST })
	self:attach(ui, ui.arrow, 10)
	window:tap(ui.face, self.activate)
end

function Element:unrolls()
	self.activate = function()
		if not self:blocked() then
			self:expand(not self.expanded)
		end
	end
end

function Element:get()
	if self.read then return self.read() end
	return copy(self.value)
end

function Element:take(value)
	local changed = value ~= self.value
	self.value = value
	return changed
end

function Element:pristine()
	return same(self:get(), self.initial)
end

function Element:set(value, silent)
	if self.dead or not self.write then return self end
	local changed = self.write(value)
	if changed == nil then
		complain(`"{self.label or self.kind}" cannot take the value {tostring(value)}`)
		return self
	end
	self.waiting = nil
	if changed then
		self:draw("soft")
		self:changed()
		if not silent then
			self:send()
		end
	end

	return self
end

function Element:restore(saved)
	if not self.write then return end
	local before = self:get()
	if saved == nil then
		self.write(self.origin or copy(self.initial))
	else
		local value, known = self.decode(saved)
		if not known then
			self.waiting = saved
			return
		end
		self.write(value)
	end
	self.waiting = nil
	if not same(before, self:get()) then
		self:draw("soft")
		self:changed()
		self:send()
	end
end

function Element:result()
	return self:get()
end

function Element:send()
	self:run(self:result())
end

function Element:changed()
	local window = self.window
	for _, watcher in table.clone(self.watchers) do
		watcher()
	end
	window:relay(self)
	if self.persist and self.id and not self.waiting then
		window.store:capture(self)
		window:touched()
	end
end

function Element:subscribe(watcher)
	table.insert(self.watchers, watcher)
	return function()
		drop(self.watchers, watcher)
	end
end

function Element:on(callback)
	return self:subscribe(function()
		fire(callback, self:result())
	end)
end

function Element:reset()
	if self.write and self.persist or self.window.config == self.root then
		self:set(copy(self.initial))
	end
	return self
end

function Element:fire()
	if self.activate and self.kind == "button" then
		self.activate(true)
	else
		self:send()
	end

	return self
end

function Element:callback(callback)
	self.action = callback
	return self
end

function Element:call(callback, ...)
	if type(callback) ~= "function" then return end
	local window = self.window
	task.spawn(function(...)
		local ok, trace = xpcall(callback, debug.traceback, ...)
		if not ok then
			warn(trace)
			if not window.dead and not self.dead then
				if self.ui then
					window:shake(self.ui.title)
				end
				window:notify(self.label or window.title, window.strings.broke, nil, "danger")
			end
		end
	end, ...)
end

function Element:run(...)
	self:call(self.action, ...)
end

function Element:reason()
	local strings, needs = self.window.strings, self.needs
	if self.why then
		return self.why
	elseif self.userLocked or type(needs) ~= "table" or not needs.label then
		return strings.locked
	end

	local pattern = needs.kind == "toggle" and strings.needsOn or strings.needs
	return string.format(pattern :: string, self.window:say(tostring(needs.label)))
end

function Element:blocked()
	if not self.locked then return false end
	local window, ui = self.window, self.ui
	window:sfx("error")
	if not ui or not self:shown() then
		window:notify(self.label or window.title, self:reason(), nil, "warning")
		return true
	end
	window:shake(ui.title)
	if not ui.describe then
		window:hint(ui.face, self:reason(), 2.5)
		return true
	end

	local token = self:reason()
	self.flashed = token
	ui.describe()
	task.delay(2.5, function()
		if self.flashed == token then
			self.flashed = nil
			if self.ui and self.ui.describe then
				self.ui.describe()
			end
		end
	end)

	return true
end

function Element:unmet()
	local needs = self.needs
	if needs == nil then
		return false
	elseif type(needs) == "function" then
		return not needs()
	elseif needs.dead then
		return true
	end

	local value = needs:get()
	return not value or value == "" or type(value) == "table" and next(value) == nil
end

function Element:drawLock()
	local window, ui = self.window, self.ui
	if not ui then return end
	if ui.chip then
		ui.chip()
	end
	local locked = self.locked
	if not locked and not ui.veil then return end
	if locked and self.expanded then
		self:expand(false)
	end
	for _, object in { ui.face, table.unpack(ui.face:GetDescendants()) } do
		if object:IsA("TextBox") then
			object.TextEditable = not locked
		elseif object:IsA("GuiButton") then
			object.Selectable = not locked
		end
	end

	if locked and not ui.veil then
		ui.veil = window:new("Frame", ui.face, {
			Size = part(1, 1),
			BackgroundColor3 = "surface",
			BackgroundTransparency = 1,
			ZIndex = 8,
			Corner = 8,
		})
	end
	window:tween(ui.veil, { BackgroundTransparency = locked and 0.45 or 1 }, self:shown() and "soft" or nil)
end

function Element:refresh()
	if self.dead then return end
	local locked = self.userLocked or self:unmet()
	if locked ~= self.locked then
		self.locked = locked
		self:drawLock()
		self.window:relay(self)
		if self.tile then
			self.tile.draw("soft")
		end
		fire(self.onLock, locked)
	elseif self.ui and self.ui.chip then
		self.ui.chip()
	end
end

function Element:text(text)
	self.label, self.found = tostring(text), nil
	if self.ui and self.ui.title then
		self.ui.title.Text = self.window:say(self.label)
	end
	if self.host then
		self.host.arrange()
	end
	if self.tile then
		self.tile.draw()
	end
	return self
end

function Element:desc(text)
	self.note, self.found = text ~= nil and tostring(text) or nil, nil
	if self.ui and self.ui.describe then
		self.ui.describe()
	end
	return self
end

function Element:tip(text)
	self.about = text
	if text and self.ui then
		self:explain()
	end
	return self
end

function Element:list(items, silent)
	if not self.refill then
		complain(`"{self.label or self.kind}" has no list`)
		return self
	end

	local before, saved = self:get(), self.waiting
	if saved == nil and self.persist and not self:pristine() then
		saved = self.encode()
	end
	self.refill(items)
	local value, known = before, false
	if saved ~= nil then
		value, known = self.decode(saved)
		self.waiting = not known and saved or nil
	end

	if known or saved == nil then
		value, known = self.settle(value)
	end
	self.value = if known then value else copy(self.initial)
	self:draw()
	if not same(before, self.value) then
		self:changed()
		if not silent then
			self:send()
		end
	end

	return self
end

function Element:tone(kind)
	if self.recast then
		self.recast(kind)
	else
		complain(`tone() works with buttons, notes and progress bars, not with {self.kind}`)
	end

	return self
end

function Element:show(state)
	state = state ~= false
	if state ~= self.visible then
		self.visible = state
		if not state and self.expanded then
			self:expand(false)
		end
		if self.host then
			self.host.arrange()
		end
		self.container:refresh()
		if self.floats then
			self.window:refloat()
		end
	end

	return self
end

function Element:lock(state, reason)
	self.userLocked = state ~= false
	self.why = self.userLocked and reason or nil
	self:refresh()
	return self
end

function Element:float(state)
	self.window:float(self, state ~= false)
	return self
end

function Element:focus()
	local window = self.window
	if self.dead or not window.launched then return self end
	window:show(true)
	window:select(self.root)
	local step = self.container
	while step.parent do
		step:fold(false)
		step = step.parent
	end
	self.root:pour(math.huge)
	task.defer(function()
		local ui = self.ui
		if not ui or self.dead or not ui.control.Parent then return end
		window:reveal(ui.control)
		window:pick(ui.face)
		local glow = window:new("Frame", ui.face, {
			Size = part(1, 1),
			BackgroundColor3 = "accent",
			BackgroundTransparency = 0.8,
			ZIndex = 0,
			Corner = 8,
		})
		window:tween(glow, { BackgroundTransparency = 1 }, "glow", function()
			window:discard(glow)
		end)
	end)

	return self
end

function Element:connect(signal, callback)
	local connection = signal:Connect(callback)
	table.insert(self.connections, connection)
	return connection
end

function Element:release()
	self.dead = true
	if self.unwatch then
		self.unwatch()
	end
	for _, connection in self.connections do
		connection:Disconnect()
	end
	if self.armed then
		task.cancel(self.armed)
		self.armed = nil
	end
	fire(self.cleanup)
end

function Element:remove()
	local window = self.window
	if not drop(window.elements, self) then return end
	for _, child in table.clone(self.children or {}) do
		child:remove()
	end
	window.bound = nil
	self:release()
	if self.id and window.ids[self.id] == self then
		window.ids[self.id] = nil
	end
	if window.holds[self] then
		self.letgo(window.holds[self])
		window.holds[self] = nil
	end

	if window.unfolded == self then
		window.unfolded = nil
	end
	if window.capture == self then
		window.capture = nil
	end
	if self.card then
		drop(self.card.elements, self)
	elseif self.host then
		drop(self.host.children, self)
	end

	if self.ui then
		for _, object in { self.ui.control or false, self.ui.panel or false, self.ui.line or false } do
			if object then
				window:discard(object)
			end
		end

		if self.ui.dropped then
			self.ui.dropped()
		end
		self.ui = nil
	end

	for _, other in window.elements do
		if other.needs == self then
			other:refresh()
		end
	end

	if self.tile then
		window:refloat()
	end
	self.container:refresh()
end

function Element:finish()
	local window = self.window
	if type(self.needs) == "table" and self.needs.subscribe then
		self.unwatch = self.needs:subscribe(function()
			self:refresh()
		end)
	end
	self:refresh()
	window.bound = nil
	self.firstKey = self.hotkey
	local key = self.hotkey and self.id and window.store:recall("keys")[self.id]
	if type(key) == "string" then
		self.hotkey = chord(key)
	end
	if self.persist and self.id and self.write then
		local saved = window.store:values()[self.id]
		if saved ~= nil then
			local value, known = self.decode(saved)
			if known then
				self.write(value)
				self.eager = self.eager or not self:pristine()
			else
				self.waiting = saved
			end
		end
	end

	if self.eager and self.kind ~= "button" then
		window:enqueue(self)
	end
	if self.pinned and self.floats and self.id and window.store:recall("floats")[self.id] == nil then
		window:enqueue(self, true)
	end
	local root = self.root
	if root.page and not self.host then
		table.insert(root.pending, self)
		if not root.pump then
			root:pour(math.huge)
		end
	end

	if self.floats and window:floating(self) then
		window:refloat()
	end
	return self
end

local function presser(container, text, options, host)
	local element = container:element("button", text, options, host)
	local window = container.window
	local needs = options.needs
	local tone = options.kind
	element.persist = false
	element.floats = options.float ~= false
	element.hotkey = chord(options.key)
	if host and options.desc then
		complain("Buttons in a row have no room for desc. Use tip instead.")
	end

	local function disarm()
		if element.armed then
			task.cancel(element.armed)
			element.armed = nil
			element:draw("soft")
		end
	end

	element.pristine = function()
		return true
	end

	element.recast = function(kind)
		tone = kind
		element:draw("soft")
	end

	element.activate = function(remote)
		if element:blocked() then return end
		if options.confirm and not element.armed then
			element.armed = task.delay(4, function()
				element.armed = nil
				element:draw("soft")
			end)

			window:sfx("expand")
			element:draw("quick")
			if remote and not element.tile and not element:shown() then
				window:notify(element.label, window.strings.sure, 4, "warning")
			end
			return
		end
		disarm()
		window:sfx("press")
		if type(needs) == "table" and needs.result then
			element:run(needs:result())
		else
			element:run()
		end
	end

	element.mount = function(ui)
		local offer
		if host then
			ui.control = window:click(host.ui.control, {
				BackgroundColor3 = "raised",
				BackgroundTransparency = 0,
				LayoutOrder = element.order,
				Corner = 8,
			})
			ui.face, ui.title, ui.plate = ui.control, ui.control, true
			window:react(ui.face, 0, 0.25, 0.5)
			local inset = window:pad(ui.face, 0, 12)
			if element.emblem then
				window:emblem(ui.face, element.emblem, 18, { Position = dim(0, -16, 0.5, 0) })
			end

			ui.lineup = function()
				local pinned = ui.pin and ui.pin.Visible
				if pinned then
					local side = window.rtl and -1 or 1
					ui.pin.AnchorPoint = MIDDLE
					ui.pin.Position = dim(window.rtl and 0 or 1, side * window:px(12), 0.5, 0)
				end

				local room = UDim.new(0, window:px(element.emblem and 34 or pinned and 32 or 12))
				inset.PaddingLeft, inset.PaddingRight = room, room
			end

			ui.lineup()
			element:floater(ui)
		else
			element:head(ui, { plate = true })
			element:keycap(ui)
			element:floater(ui)
			if type(needs) == "table" and needs.result then
				local chip = window:text(ui.face, "", {
					AnchorPoint = EAST,
					Size = px(0, 24),
					AutomaticSize = WRAP,
					TextSize = 13,
					TextColor3 = "link",
				})
				window:new("UISizeConstraint", chip, { MaxSize = vec(window:px(140), math.huge) })
				element:attach(ui, chip)

				ui.chip = function()
					chip.Text = element:unmet() and window.strings.none or needs.describe and needs.describe() or ""
				end
			end

			if element.firstKey or element.hotkey then
				offer = element:undoer(ui)
			end
		end
		window:tap(ui.face, element.activate)
		local fuse

		ui.draw = function(motion)
			local armed = element.armed ~= nil
			local color = (armed or tone == "danger") and "danger" or tone == "accent" and "link" or "text"
			ui.title.Text = armed and window.strings.sure or window:say(element.label)
			window:paint(ui.title, "TextColor3", color, motion)
			if armed and not fuse and not host then
				fuse = window:new("Frame", ui.face, {
					AnchorPoint = vec(0, 1),
					Position = dim(0, 12, 1, -3),
					BackgroundColor3 = "danger",
					Corner = 1,
				})
			end

			if fuse then
				fuse.Visible = armed
				if armed then
					window:set(fuse, { Size = dim(1, -24, 0, 2) })
					window:tween(fuse, { Size = px(0, 2) }, "fuse")
				end
			end

			if ui.drawKey then
				ui.drawKey(motion)
			end
			if offer then
				offer()
			end
		end
	end

	return element:finish()
end

function Container:button(text, ...)
	return presser(self, text, gather("button", { "callback" }, ...))
end

function Container:buttons(list)
	local host = self:element("buttons", nil, {})
	local window = self.window
	host.persist = false
	host.children = {}

	host.arrange = function()
		local shown, longest = {}, 0
		for _, child in host.children do
			if child.visible then
				table.insert(shown, child)
				longest = math.max(
					longest,
					roomy(window:say(child.label))
						+ (child.emblem and 72 or child.floats and UserInputService.TouchEnabled and 68 or 28)
				)
			end
		end
		host:show(#shown > 0)
		local ui = host.ui
		if not ui or #shown == 0 then return end
		local across = math.clamp((window:room() + 8) // (longest + 8), 1, #shown)
		if across > 2 and #shown % across == 1 then
			across -= 1
		end
		local tall, gap = window:px(window.item), window:px(8)
		local lines = math.ceil(#shown / across)
		for index, child in shown do
			local column, line = (index - 1) % across, (index - 1) // across
			local count = line == lines - 1 and #shown - line * across or across
			if child.ui then
				local button = child.ui.control
				local spot, inset = column / count, math.round(gap * column / count)
				button.Size = dim(1 / count, -math.ceil(gap * (count - 1) / count), 0, tall)
				button.Position =
					dim(window.rtl and 1 - spot or spot, window.rtl and -inset or inset, 0, line * (tall + gap))
			end
		end

		for _, child in host.children do
			if child.ui then
				child.ui.control.Visible = child.visible
			end
		end
		ui.tall = lines * (tall + gap) - gap
		ui.margin(ui.top, ui.bottom)
	end

	host.mount = function(ui)
		ui.control = window:plain(host:slot(), {
			Size = dim(1, 0, 0, window.item + 16),
			LayoutOrder = host.order,
		})

		local inset = window:pad(ui.control, 8, 12)
		ui.plate, ui.top, ui.bottom = true, 8, 8

		ui.margin = function(top, bottom)
			ui.top, ui.bottom = top, bottom
			inset.PaddingTop, inset.PaddingBottom = UDim.new(0, window:px(top)), UDim.new(0, window:px(bottom))
			ui.control.Size = dim(1, 0, 0, ui.tall + window:px(top) + window:px(bottom))
		end

		for _, child in host.children do
			child:build()
		end
		host.arrange()
	end

	local made = {}
	for index, item in list do
		local options = table.clone(item)
		options.callback = item.callback or item[2]
		options[1], options[2] = nil, nil
		local text = item.text or item[1]
		options.text = nil
		made[index] = presser(self, text, inspect("button", options, true), host)
	end
	host:finish()
	return made
end

function Container:toggle(text, ...)
	local options = gather("toggle", { "default", "callback" }, ...)
	local element = self:element("toggle", text, options)
	local window = self.window
	element.value = options.default == true
	element.initial = element.value
	element.floats = options.float ~= false
	element.hotkey = chord(options.key)

	element.lit = function()
		return element.value
	end

	element.encode = element.lit

	element.decode = function(saved)
		return saved, type(saved) == "boolean"
	end

	element.write = function(value)
		if type(value) ~= "boolean" then return nil end
		return element:take(value)
	end

	element.activate = function()
		if not element:blocked() then
			window:sfx(element.value and "off" or "on")
			element:set(not element.value)
		end
	end

	element.mount = function(ui)
		local face = element:head(ui, {})
		local switch, draw = window:lever(face, dim(1, -13, 0.5, 0))
		element:attach(ui, switch, nil, 1)
		element:keycap(ui)
		element:floater(ui)
		local offer = element.firstKey and element:undoer(ui, true)
		local held = false

		ui.draw = function(motion)
			draw(element.value, motion, held)
			if offer then
				offer()
			end
		end

		ui.lineup()
		ui.draw()
		watch(face, "GuiState", function()
			local down = face.GuiState == Enum.GuiState.Press and not element.locked
			if down ~= held then
				held = down
				draw(element.value, "soft", held)
			end
		end)

		window:grab(face, function(input)
			if input.UserInputType ~= INPUT.Touch or element.locked then return nil end
			local start = input.Position
			local swiped = false
			return function(position)
				local x, y = position.X - start.X, position.Y - start.Y
				if not swiped and math.abs(x) > 14 and math.abs(x) > math.abs(y) * 1.5 then
					swiped = true
					window.hushed = face
					local on = (x > 0) ~= window.rtl
					if on ~= element.value then
						element.activate()
					end
				end
			end, function()
				if swiped then
					task.delay(0.1, function()
						if window.hushed == face then
							window.hushed = nil
						end
					end)
				end
			end
		end)

		window:tap(face, element.activate)
	end

	return element:finish()
end

function Container:slider(text, ...)
	local options = gather("slider", { "min", "max", "default", "callback" }, ...)
	local min, max = finite(options.min, 0), finite(options.max, 100)
	if min > max then
		min, max = max, min
	end
	local step = math.abs(finite(options.step, max - min <= 2 and 0.01 or 1))
	step = step > 0 and step or 1
	local range = options.range == true
	local suffix = options.suffix or ""
	local format = options.format and guard(options.format) or nil
	local element = self:element("slider", text, options)
	local window = self.window

	local function snap(value)
		value = math.clamp(finite(value, min), min, max)
		local near = min + math.floor((value - min) / step + 0.5) * step
		if near > max or max - value < math.abs(near - value) then
			near = max
		end
		return math.clamp(tonumber(string.format("%.6f", near)) or min, min, max)
	end

	local function share(value)
		return max > min and (value - min) / (max - min) or 0
	end

	local function settle(value)
		if not range then
			local number = type(value) == "string" and parse(value) or finite(value)
			return number and snap(number)
		elseif type(value) ~= "table" or not finite(value[1]) or not finite(value[2]) then
			return nil
		end

		local low, high = snap(value[1]), snap(value[2])
		return { math.min(low, high), math.max(low, high) }
	end

	local function show(value)
		return format and format(value) or grouped(value) .. suffix
	end

	element.value = settle(options.default) or (range and { min, max } or min)
	element.initial = copy(element.value)

	element.describe = function()
		return range and show(element.value[1]) .. " – " .. show(element.value[2]) or show(element.value)
	end

	element.encode = function()
		return copy(element.value)
	end

	element.decode = function(saved)
		local value = settle(saved)
		return value, value ~= nil
	end

	element.write = function(value)
		value = settle(value)
		if value == nil then return nil end
		local changed = not same(value, element.value)
		element.value = value
		return changed
	end

	element.mount = function(ui)
		local touch = window.touch
		local face = element:head(ui, { below = touch and 36 or 30, passive = true })
		local box = window:field(face, {
			AnchorPoint = EAST,
			Size = px(60, touch and 36 or 28),
			TextXAlignment = CENTER,
			ZIndex = 3,
		})
		ui.box = box
		element:attach(ui, box)
		local hit = window:click(face, {
			AnchorPoint = vec(0, 1),
			Position = dim(0, 12, 1, touch and -6 or -8),
			Size = dim(1, -24, 0, touch and 44 or 28),
		})

		local rail = window:new("Frame", hit, {
			AnchorPoint = WEST,
			Position = part(0, 0.5),
			Size = dim(1, 0, 0, 4),
			BackgroundColor3 = "edge",
			Corner = 2,
		})

		local fill = window:new("Frame", rail, { BackgroundColor3 = "accent", Corner = 2 })
		if not range and share(element.initial) > 0.02 and share(element.initial) < 0.98 then
			window:new("Frame", rail, {
				AnchorPoint = MIDDLE,
				Position = part(share(element.initial), 0.5),
				Size = px(2, 10),
				BackgroundColor3 = "edge",
			})
		end

		local knobs = {}
		for index = 1, range and 2 or 1 do
			local knob = window:new("Frame", rail, {
				AnchorPoint = MIDDLE,
				Size = px(16, 16),
				BackgroundColor3 = "accent",
				ZIndex = 2,
				Corner = 11,
			})
			window:stroke(knob, { Color = "surface", Thickness = 3 })
			knobs[index] = knob
		end

		local offer = element:undoer(ui)
		local holding, current = false, range and 2 or 1

		local function resize()
			local wide = math.ceil(box.TextBounds.X) + window:px(28)
			box.Size = px(math.clamp(wide, window:px(56), window:px(180)), box.Size.Y.Offset)
			ui.lineup()
		end

		ui.draw = function(motion)
			motion = not holding and motion or nil
			local low = range and share(element.value[1]) or 0
			local high = share(range and element.value[2] or element.value)
			window:tween(fill, { Position = part(low, 0), Size = part(high - low, 1) }, motion)
			window:tween(knobs[1], { Position = part(range and low or high, 0.5) }, motion)
			if range then
				window:tween(knobs[2], { Position = part(high, 0.5) }, motion)
			end
			if not box:IsFocused() then
				box.Text = element.describe()
			end
			offer()
		end

		watch(box, "TextBounds", resize)
		ui.draw()
		resize()

		local function place(value, quiet)
			if not range then
				element:set(value, quiet)
				return
			end

			local pair = table.clone(element.value)
			pair[current] = current == 1 and math.min(snap(value), pair[2]) or math.max(snap(value), pair[1])
			element:set(pair, quiet)
		end

		window:grab(hit, function(input)
			if element:blocked() then return nil end
			local origin = flat(input.Position)
			local fingers = input.UserInputType == INPUT.Touch
			local before = copy(element.value)
			local scrolling, offset, last = false, 0, origin.X

			local function nudge(position)
				local shifted = UserInputService:IsKeyDown(KEY.LeftShift) or UserInputService:IsKeyDown(KEY.RightShift)
				if shifted then
					offset += (position.X - last) * 0.8
				end
				last = position.X
				local at = window:ratio(vec(position.X - offset, 0), rail)
				local home = share(range and element.initial[current] or element.initial)
				if not shifted and (max - min) / step > 40 and math.abs(at - home) < 0.012 then
					at = home
				end
				local old = copy(element.value)
				place(min + (max - min) * at, not options.live)
				if not same(old, element.value) then
					window:sfx("tick", 0.8 + at * 0.6)
				end
			end

			local function engage(position)
				holding = true
				window:scrollable(false)
				if range then
					local at = window:ratio(origin, rail)
					local low, high = share(element.value[1]), share(element.value[2])
					current = math.abs(at - low) < math.abs(at - high) and 1
						or math.abs(at - low) > math.abs(at - high) and 2
						or at < low and 1
						or 2
				end

				local knob = knobs[range and current or 1]
				local center = knob.AbsolutePosition.X + knob.AbsoluteSize.X / 2
				offset = math.abs(origin.X - center) <= knob.AbsoluteSize.X * 0.75 and origin.X - center or 0
				last = position.X
				window:tween(knob, { Size = px(20, 20) }, "soft")
				nudge(position)
			end

			if not fingers then
				engage(origin)
			end
			return function(position)
				if holding then
					nudge(position)
				elseif not scrolling then
					local delta = flat(position) - origin
					if delta.Magnitude > 8 then
						if math.abs(delta.X) > math.abs(delta.Y) then
							engage(position)
						else
							scrolling = true
						end
					end
				end
			end, function()
				if not holding and not scrolling then
					engage(origin)
				end
				holding = false
				window:scrollable(true)
				if element.ui == ui then
					for _, knob in knobs do
						window:tween(knob, { Size = px(16, 16) }, "soft")
					end
				end

				if not options.live and not same(element.value, before) then
					element:send()
				end
			end
		end)

		box.Focused:Connect(function()
			box.Text = range and element.value[1] .. " – " .. element.value[2] or tostring(element.value)
			task.defer(function()
				if box:IsFocused() then
					box.SelectionStart, box.CursorPosition = 1, #box.Text + 1
				end
			end)
		end)

		box.FocusLost:Connect(function(_, input)
			local typed = box.Text
			if not element.locked and not (input and input.KeyCode == KEY.Escape) then
				if range then
					local low, high =
						string.match((string.gsub(typed, "–", ":")), "^%s*(%-?[^%s:%-]+)%s*[:%-]%s*(.+)$")
					low, high = low and parse(low), high and parse(high)
					if low and high then
						element:set({ low, high })
					end
				else
					local value = parse(typed)
					if value then
						element:set(value)
					end
				end
			end

			if element.ui == ui then
				ui.draw("soft")
			end
		end)

		local function adjust(direction, boost)
			if not element:blocked() then
				window:sfx("tick", 0.8 + share(range and element.value[current] or element.value) * 0.6)
				place((range and element.value[current] or element.value) + step * direction * (boost or 1))
				if box:IsFocused() then
					box.Text = tostring(range and element.value[current] or element.value)
				end
			end
		end

		hit.NextSelectionLeft, hit.NextSelectionRight = hit, hit
		window.adjust[hit], window.typing[box] = adjust, adjust

		ui.dropped = function()
			window.adjust[hit], window.typing[box] = nil, nil
		end
	end

	return element:finish()
end

function Container:input(text, ...)
	local options = gather("input", { "placeholder", "callback" }, ...)
	local element = self:element("input", text, options)
	local window = self.window
	local numeric, lines = options.numeric == true, math.max(finite(options.lines, 1), 1)
	local strings = window.strings
	if options.secret then
		element.persist = options.save == true
	end

	local function judge(value)
		strings = window.strings
		if numeric then
			if value == nil or value == "" then return true, nil end
			local number = type(value) == "string" and parse(value) or finite(value)
			if not number then
				return false, nil, strings.digits
			elseif options.min and number < options.min then
				return false, nil, string.format(strings.low, tostring(options.min))
			elseif options.max and number > options.max then
				return false, nil, string.format(strings.high, tostring(options.max))
			end
			value = number
		else
			value = value == nil and "" or tostring(value)
			if options.length then
				value = clip(value, options.length)
			end
		end

		if options.check then
			local ok, passed, message = pcall(options.check, value)
			if not ok then
				warn(passed)
			elseif not passed then
				return false, nil, message or strings.invalid
			end
		end

		return true, value
	end

	local function show(value)
		return value == nil and "" or tostring(value)
	end

	local valid, first = judge(options.default)
	element.value = first
	if not valid then
		element.value = numeric and finite(options.default) or not numeric and show(options.default) or nil
	end
	element.initial = element.value

	element.pristine = function()
		return element.value == element.initial
	end

	element.describe = function()
		return options.secret and string.rep("•", math.min(#show(element.value), 8)) or show(element.value)
	end

	element.encode = function()
		return element.value == nil and { ["$"] = "none" } or element.value
	end

	element.decode = function(saved)
		if type(saved) == "table" then return nil, numeric and saved["$"] == "none" end
		local ok, value = judge(saved)
		return value, ok
	end

	element.write = function(value)
		local ok, result = judge(value)
		if not ok then return nil end
		return element:take(result)
	end

	element.mount = function(ui)
		local under = lines > 1 or window.mode == "compact"
		local tall = lines > 1 and lines * 18 + 16 or window.touch and 44 or 32
		local face = element:head(ui, {
			share = under and 0 or 0.5,
			least = under and window.row - 4 or math.max(window.row, tall + 16),
			below = under and tall + 10 or 0,
			passive = true,
		})

		local box, ring = window:field(face, {
			AnchorPoint = under and vec(0, 0) or EAST,
			Position = under and px(12, window.row - 2) or dim(1, -12, 0, window.row / 2),
			Size = under and dim(1, -24, 0, tall) or dim(0.5, -12, 0, tall),
			PlaceholderText = window:say(options.placeholder or ""),
			MultiLine = lines > 1,
			TextWrapped = lines > 1,
			TextYAlignment = lines > 1 and TOP or Enum.TextYAlignment.Center,
		})
		ui.box = box
		local inset = box:FindFirstChildOfClass("UIPadding")
		if lines > 1 then
			inset.PaddingTop, inset.PaddingBottom = UDim.new(0, window:px(8)), UDim.new(0, window:px(8))
		else
			inset[window.rtl and "PaddingLeft" or "PaddingRight"] = UDim.new(0, window:px(32))
		end

		local wipe = window:click(box, {
			AnchorPoint = vec(0.5, lines > 1 and 0 or 0.5),
			Position = lines > 1 and dim(1, 0, 0, -4) or dim(1, 16, 0.5, 0),
			Size = px(32, 32),
			Visible = false,
		})
		window:icon(wipe, "x", 13)
		local fault

		local function complainAbout(message)
			if message and not fault then
				fault = window:prose(face, "", {
					AnchorPoint = vec(0, 1),
					Position = dim(under and 0 or 0.5, under and 12 or 0, 1, -10),
					Size = dim(under and 1 or 0.5, under and -24 or -12, 0, 0),
					TextSize = 13,
					TextColor3 = "danger",
				})
				watch(fault, "AbsoluteSize", function()
					if fault.Visible then
						ui.extra = fault.AbsoluteSize.Y + window:px(8)
						ui.fit()
					end
				end)
			end

			if fault then
				fault.Text, fault.Visible = message or "", message ~= nil
				ui.extra = message and math.max(fault.AbsoluteSize.Y, window:px(16)) + window:px(8) or 0
				ui.fit()
			end
			window:paint(ring, "Color", message and "danger" or "accent")
			window:tween(ring, { Transparency = (message or box:IsFocused()) and 0 or 1 }, "quick")
		end

		ui.place = function(zone)
			box.Position = dim(box.Position.X, UDim.new(0, under and zone or math.floor(zone / 2)))
		end

		local function trimmings()
			wipe.Visible = box.Text ~= "" and box.TextEditable
		end

		window:grab(face, function(input)
			if input.UserInputType == INPUT.MouseButton1 and not element:blocked() then
				task.defer(function()
					box:CaptureFocus()
				end)
			end
		end)

		ui.draw = function()
			if not box:IsFocused() then
				box.Text = element.describe()
				trimmings()
			end
		end

		ui.fit()
		ui.draw()
		element:tap(wipe, "off", function()
			box.Text = ""
			if not box:IsFocused() then
				complainAbout(nil)
				element:set(nil)
			end
		end)

		box.Focused:Connect(function()
			complainAbout(nil)
			if options.secret then
				box.Text = show(element.value)
			end
		end)

		box.FocusLost:Connect(function(enter, input)
			if element.ui ~= ui then return end
			local typed = box.Text
			if element.locked or input and input.KeyCode == KEY.Escape then
				ui.draw()
				return
			end

			local ok, value, message = judge(typed)
			if not ok then
				window:sfx("error")
				window:shake(box)
				complainAbout(message)
				return
			end

			local changed = value ~= element.value
			element:set(value, true)
			ui.draw()
			if enter then
				window:sfx("press")
			end
			if enter or changed and not options.enter and not options.live then
				element:send()
			end
			if options.clear and enter then
				element:set(nil, true)
				ui.draw()
			end
		end)

		watch(box, "Text", function()
			trimmings()
			if options.length and box:IsFocused() and (utf8.len(box.Text) or 0) > options.length then
				box.Text = clip(box.Text, options.length)
				return
			end

			if options.live and box:IsFocused() then
				local ok, value = judge(box.Text)
				if ok and value ~= element.value then
					element:set(value)
				end
			end
		end)
	end

	return element:finish()
end

local function catalogue(items, format)
	local book = { entries = {}, keys = {}, values = {} }
	for _, item in type(items) == "table" and items or {} do
		local rich = type(item) == "table" and (item.text ~= nil or item.value ~= nil or item.group ~= nil)
		local entry
		if rich and item.value == nil and item.text == nil then
			entry = { header = tostring(item.group), label = tostring(item.group) }
		else
			local value = item
			if rich then
				value = item.value
				if value == nil then
					value = item.text
				end
			end
			entry = {
				value = value,
				label = rich and item.text ~= nil and tostring(item.text) or format(value),
				desc = rich and item.desc or nil,
				icon = rich and item.icon or nil,
				disabled = rich and item.disabled == true,
			}

			local kind = type(value)
			entry.key = (kind == "string" or kind == "number" or kind == "boolean") and value or entry.label
			entry.order = #book.entries + 1
			book.keys[entry.key] = book.keys[entry.key] or entry
			book.values[value] = book.values[value] or entry
			book.pictured = book.pictured or entry.icon ~= nil
		end
		entry.folded = fold(entry.label .. " " .. (entry.desc or ""))
		table.insert(book.entries, entry)
	end

	return book
end

function Container:dropdown(text, ...)
	local options = gather("dropdown", { "items", "default", "callback" }, ...)
	local element = self:element("dropdown", text, options)
	local window = self.window
	element:unrolls()
	local multi = options.multi == true
	local format = guard(options.format or tostring, tostring)
	local picture = options.image and guard(options.image) or nil
	local book = catalogue(options.items, format)

	local function settle(value)
		if not multi then
			if value == nil then return nil, true end
			return book.values[value] and value or nil, book.values[value] ~= nil
		end

		local kept = {}
		for _, item in type(value) == "table" and value or { value } do
			if book.values[item] and not table.find(kept, item) then
				table.insert(kept, item)
			end
		end
		table.sort(kept, function(a, b)
			return book.values[a].order < book.values[b].order
		end)

		return kept, #kept > 0 or type(value) == "table" and #value == 0 or value == nil
	end

	local function start()
		local value, known = settle(options.default)
		return known and value or multi and {} or nil
	end

	element.value = start()
	element.initial = copy(element.value)

	element.describe = function()
		local value, strings = element.value, window.strings
		if not multi then
			return value ~= nil and book.values[value] and window:say(book.values[value].label) or strings.none
		elseif #value == 0 then
			return strings.none
		elseif #value > 2 then
			return string.format(strings.selected, #value)
		end

		local names = {}
		for _, item in value do
			table.insert(names, window:say(book.values[item].label))
		end
		return table.concat(names, ", ")
	end

	element.encode = function()
		if not multi then
			return element.value ~= nil and book.values[element.value].key
				or element.value == nil and { ["$"] = "none" }
				or nil
		end

		local keys = {}
		for _, item in element.value do
			table.insert(keys, book.values[item].key)
		end
		return keys
	end

	element.decode = function(saved)
		if not multi then
			if type(saved) == "table" then return nil, saved["$"] == "none" end
			local entry = book.keys[saved]
			return entry and entry.value, entry ~= nil
		elseif type(saved) ~= "table" then
			return nil, false
		end

		local values = {}
		for _, key in saved do
			if book.keys[key] then
				table.insert(values, book.keys[key].value)
			end
		end

		return values, #values > 0 or #saved == 0
	end

	element.write = function(value)
		local result, known = settle(value)
		if not known then return nil end
		local changed = not same(result, element.value)
		element.value = result
		return changed
	end

	element.settle = settle

	element.refill = function(items)
		book = catalogue(items, format)
		element.initial = start()
	end

	element.mount = function(ui)
		local face = element:head(ui, { share = 0.5 })
		element:foldable(ui)
		local summary = window:text(face, "", {
			AnchorPoint = vec(1, 0),
			Position = dim(1, -36, 0, 0),
			Size = dim(0.5, -36, 1, 0),
			TextColor3 = "muted",
			TextXAlignment = RIGHT,
		})

		local step = window.item + 2
		local shown, slots, pool = {}, {}, 0
		local filter, scroll, nothing, spot

		local function choose(entry)
			if entry.header or entry.disabled or element.locked then return end
			if not multi then
				local again = element.value == entry.value
				window:sfx(again and options.none and "off" or "press")
				if again and options.none then
					element:set(nil)
				else
					element:set(entry.value)
				end
				element:expand(false)
				return
			end

			local picked = table.clone(element.value)
			local had = drop(picked, entry.value)
			if not had then
				table.insert(picked, entry.value)
			end
			window:sfx(had and "off" or "on")
			element:set(picked)
		end

		local function row(index)
			local slot = slots[index]
			if slot then return slot end
			local lead = multi and 42 or 12
			if picture or book.pictured then
				lead += 34
			end
			local button = window:click(scroll, {
				Size = dim(1, 0, 0, step - 2),
				BackgroundColor3 = "raised",
				Corner = 8,
			})
			slot = { button = button }
			slot.label = window:text(button, "", { Position = px(lead, 0), Size = dim(1, -lead - 32, 1, 0) })
			if multi then
				slot.box = window:new("Frame", button, {
					AnchorPoint = MIDDLE,
					Position = dim(0, 21, 0.5, 0),
					Size = px(18, 18),
					BackgroundColor3 = "accent",
					Corner = 5,
				})
				window:stroke(slot.box, { Color = "edge", Thickness = 1.5 })
				slot.tick = window:icon(slot.box, "check-small", 16, { TextColor3 = "onAccent" })
			else
				slot.tick =
					window:icon(button, "check-small", 18, { Position = dim(1, -18, 0.5, 0), TextColor3 = "link" })
			end

			if picture then
				slot.image = window:new("ImageLabel", button, {
					AnchorPoint = MIDDLE,
					Position = dim(0, lead - 22, 0.5, 0),
					Size = px(24, 24),
					BackgroundColor3 = "raised",
					Corner = 12,
				})
			end
			slot.lead = lead
			slot.rule = window:new("Frame", button, {
				Position = dim(0, 12, 1, -3),
				Size = dim(1, -24, 0, 1),
				BackgroundColor3 = "line",
			})
			slot.seal = window:icon(button, "lock-closed", 14, { Position = dim(1, -18, 0.5, 0) })
			slot.react = window:react(
				button,
				function()
					return slot.entry and (slot.entry == spot or slot.chosen and not multi) and 0 or 1
				end,
				0.5,
				0.2,
				function()
					return slot.entry ~= nil and not slot.entry.header and not slot.entry.disabled
				end
			)
			window:tap(button, function()
				if slot.entry then
					choose(slot.entry)
				end
			end)

			slots[index] = slot
			return slot
		end

		local function paint(force)
			if not scroll then return end
			local tall = window:px(step)
			local first = math.clamp(math.floor(scroll.CanvasPosition.Y / tall), 1, math.max(1, #shown - pool + 1))
			if first == ui.drawn and not force then return end
			ui.drawn = first
			local used = {}
			for index = first, math.min(first + pool - 1, #shown) do
				local slot, entry = row((index - 1) % pool + 1), shown[index]
				used[slot] = true
				slot.entry = entry
				slot.chosen = not entry.header
					and (
						multi and table.find(element.value, entry.value) ~= nil
						or not multi and element.value == entry.value
					)
				slot.button.Position = dim(slot.button.Position.X, UDim.new(0, (index - 1) * tall))
				local label, desc = window:say(entry.label), window:say(entry.desc)
				slot.label.Text = desc and `{label}  ·  {desc}` or label
				local title = entry.header ~= nil
				slot.label.TextSize = math.round((title and 12 or 15) * window.scale)
				slot.label.FontFace = window.faces[title and "bold" or "regular"]
				window:set(slot.label, { Position = px(title and 12 or slot.lead, 0) })
				slot.rule.Visible, slot.seal.Visible = title, entry.disabled == true
				if slot.icon then
					window:discard(slot.icon)
					slot.icon = nil
				end

				if entry.icon and not picture then
					slot.icon =
						window:emblem(slot.button, entry.icon, 18, { Position = dim(0, slot.lead - 20, 0.5, 0) })
				end
				window:paint(
					slot.label,
					"TextColor3",
					(entry.header or entry.disabled) and "muted" or slot.chosen and not multi and "link" or "text"
				)
				slot.tick.Visible = slot.chosen
				if slot.box then
					slot.box.Visible = not entry.header
					slot.box.BackgroundTransparency = slot.chosen and 0 or 1
				end

				if slot.image then
					slot.image.Visible = not entry.header
					if slot.pictured ~= entry then
						slot.pictured = entry
						slot.image.Image = entry.header and "" or picture(entry.value)
					end
				end
				slot.react()
			end

			for _, slot in slots do
				slot.button.Visible = used[slot] == true
			end
		end

		local function matching()
			local needle = fold(trim(filter.Text))
			if needle == "" then return book.entries end
			local found = {}
			for _, entry in book.entries do
				if
					not entry.header and string.find(`{entry.folded} {fold(window:say(entry.label))}`, needle, 1, true)
				then
					table.insert(found, entry)
				end
			end

			return found
		end

		local function look(index)
			local tall = window:px(step)
			local top = (index - 1) * tall
			local view = scroll.AbsoluteSize.Y > 0 and scroll.AbsoluteSize.Y or pool * tall
			local at = scroll.CanvasPosition.Y
			if top < at or top + tall > at + view then
				window:set(scroll, { CanvasPosition = vec(0, math.max(top - math.floor(view / 2), 0)) })
			end
		end

		local function populate()
			if ui.pictured ~= (book.pictured == true) then
				ui.pictured = book.pictured == true
				for _, slot in slots do
					window:discard(slot.button)
				end
				table.clear(slots)
			end
			shown = matching()
			local most = math.clamp(math.floor(window.height * 0.5 / step), 3, 9)
			local listed = math.max(math.min(#shown, most), 1)
			pool = math.min(#shown, listed + 2)
			local tall = window:px(step)
			filter.Visible = #book.entries > 6
			nothing.Visible = #shown == 0
			scroll.Size = dim(1, 0, 0, listed * tall)
			scroll.CanvasSize = px(0, #shown * tall)
			paint(true)
		end

		ui.unfold = function(body)
			filter = window:field(body, {
				Size = dim(1, 0, 0, window.item),
				PlaceholderText = window.strings.search,
				LayoutOrder = 1,
			})

			if multi then
				local tools = window:plain(body, {
					Size = dim(1, 0, 0, window.item),
					LayoutOrder = 2,
				})
				window:stack(tools, 8, HORIZONTAL).HorizontalFlex = FILL

				local function tool(label, order, pick)
					window:button(tools, label, nil, { Size = part(0, 1), LayoutOrder = order }, function()
						if not element:blocked() then
							window:sfx("press")
							element:set(pick())
						end
					end)
				end

				tool(window.strings.all, 1, function()
					local picked = table.clone(element.value)
					for _, entry in matching() do
						if not entry.header and not entry.disabled then
							table.insert(picked, entry.value)
						end
					end

					return picked
				end)

				tool(window.strings.clear, 2, function()
					return {}
				end)
			end
			scroll = window:scroller(body, { LayoutOrder = 3 })
			nothing = window:text(scroll, window.strings.empty, {
				Size = dim(1, 0, 0, window.item),
				TextColor3 = "muted",
				TextXAlignment = CENTER,
			})
			watch(filter, "Text", function()
				window:set(scroll, { CanvasPosition = Vector2.zero })
				spot = nil
				populate()
				if filter.Text ~= "" then
					for _, entry in shown do
						if not entry.disabled then
							spot = entry
							break
						end
					end
					paint(true)
				end
				element:unfoldTo("soft")
			end)

			filter.FocusLost:Connect(function(enter)
				if enter and spot then
					choose(spot)
				end
			end)

			window.typing[filter] = function(direction)
				local at = table.find(shown, spot) or 0
				repeat
					at -= direction
				until not shown[at] or not shown[at].header and not shown[at].disabled
				if shown[at] then
					spot = shown[at]
					look(at)
					paint(true)
				end
			end

			watch(scroll, "CanvasPosition", function()
				paint(false)
			end)
		end

		ui.unfolded = function()
			populate()
			for index, entry in shown do
				if not entry.header and (element.value == entry.value or multi and element.value[1] == entry.value) then
					look(index)
					break
				end
			end

			if UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse and filter.Visible then
				filter:CaptureFocus()
			end
		end

		ui.dropped = function()
			if filter then
				window.typing[filter] = nil
			end
		end

		local offer = element:undoer(ui)

		ui.draw = function()
			summary.Text = element.describe()
			offer()
			if element.expanded then
				populate()
				element:unfoldTo("soft")
			end
		end
	end

	return element:finish()
end

function Container:segmented(text, ...)
	local options = gather("segmented", { "items", "default", "callback" }, ...)
	local element = self:element("segmented", text, options)
	local window = self.window
	local format = guard(options.format or tostring, tostring)
	local book = catalogue(options.items, format)

	local function first()
		if options.default ~= nil and book.values[options.default] then
			return options.default
		end
		return book.entries[1] and book.entries[1].value
	end

	element.value = first()
	element.initial = element.value

	element.describe = function()
		return element.value ~= nil and window:say(book.values[element.value].label) or ""
	end

	element.encode = function()
		return element.value ~= nil and book.values[element.value].key or nil
	end

	element.decode = function(saved)
		local entry = type(saved) ~= "table" and book.keys[saved]
		return entry and entry.value, entry ~= nil and entry ~= false
	end

	element.write = function(value)
		if value == nil or not book.values[value] then return nil end
		return element:take(value)
	end

	element.activate = function()
		if #book.entries > 0 and not element:blocked() then
			window:sfx("tab")
			local at = element.value ~= nil and book.values[element.value].order or 0
			element:set(book.entries[at % #book.entries + 1].value)
		end
	end

	element.settle = function(value)
		return value, value ~= nil and book.values[value] ~= nil
	end

	element.refill = function(items)
		book = catalogue(items, format)
		element.initial = first()
		if element.ui then
			element.ui.fill()
		end
	end

	element.mount = function(ui)
		local count, stacked = 0, false
		local spec = { passive = true, below = 0 }
		local rail = window:new("Frame", element:head(ui, spec), {
			AnchorPoint = vec(0, 1),
			Position = dim(0, 13, 1, -13),
			BackgroundColor3 = "bg",
			Corner = 8,
		})
		window:stroke(rail)
		local offer = element:undoer(ui)
		local thumb = window:new("Frame", rail, { BackgroundColor3 = "raised", Corner = 6 })
		local buttons = {}

		local function at(index)
			if stacked then
				return dim(0, 2, 0, 2 + (index - 1) * window.item)
			end
			return dim((index - 1) / count, 2, 0, 2)
		end

		ui.fill = function()
			for _, button in buttons do
				window:discard(button)
			end
			table.clear(buttons)
			count = math.max(#book.entries, 1)
			local longest = 0
			for _, entry in book.entries do
				longest = math.max(longest, roomy(window:say(entry.label)) + 20)
			end
			stacked = longest * count > window:room() - 2
			local tall = stacked and window.item * count + 4 or window.item
			spec.below = tall + 8
			window:set(rail, { Size = dim(1, -26, 0, tall) })
			window:set(thumb, { Size = stacked and dim(1, -4, 0, window.item) or dim(1 / count, -4, 1, -4) })
			for index, entry in book.entries do
				local button = window:click(rail, {
					Position = stacked and px(0, 2 + (index - 1) * window.item) or part((index - 1) / count, 0),
					Size = stacked and dim(1, 0, 0, window.item) or part(1 / count, 1),
					Text = window:say(entry.label),
					TextColor3 = "muted",
					BackgroundColor3 = "raised",
					ZIndex = 2,
					Corner = 8,
				})
				window:react(button, 1, 0.6, 0.3, function()
					return element.value ~= entry.value and not element.locked
				end)

				local slid = false
				window:grab(button, function(input)
					if element.locked then return nil end
					slid = false
					local start = flat(input.Position)
					return function(position)
						local gap = flat(position) - start
						if not slid and gap.Magnitude > 10 and (math.abs(gap.X) > math.abs(gap.Y)) ~= stacked then
							slid = true
						end
						if slid then
							local x, y = window:ratio(position, rail)
							local over =
								book.entries[math.clamp(math.floor((stacked and y or x) * count) + 1, 1, count)]
							if over and over.value ~= element.value then
								window:sfx("tick")
								element:set(over.value)
							end
						end
					end
				end)

				window:tap(button, function()
					if not slid and not element:blocked() and element.value ~= entry.value then
						window:sfx("tab", 0.9 + index * 0.1)
						element:set(entry.value)
					end
				end)

				buttons[index] = button
			end
			ui.fit()
		end

		ui.draw = function(motion)
			local entry = element.value ~= nil and book.values[element.value]
			local chosen = entry and entry.order
			thumb.Visible = chosen ~= nil and chosen ~= false
			if chosen then
				window:tween(thumb, { Position = at(chosen) }, motion and "glide")
			end
			for index, button in buttons do
				window:paint(button, "TextColor3", index == chosen and "text" or "muted", motion)
			end
			offer()
		end

		ui.fill()
	end

	return element:finish()
end

function Container:progress(text, ...)
	local options = gather("progress", { "default" }, ...)
	local element = self:element("progress", text, options)
	local window = self.window
	local tone = "accent"
	local format = guard(options.format or function(value)
		return math.floor(value * 100 + 0.5) .. "%"
	end)

	local function settle(value)
		return value and math.clamp(finite(value, 0), 0, 1) or nil
	end

	element.persist = false
	element.value = settle(options.default == nil and 0 or options.default)
	element.initial = element.value

	element.describe = function()
		return element.value and format(element.value) or ""
	end

	element.encode = function()
		return element.value
	end

	element.write = function(value)
		value = value ~= false and settle(value) or nil
		if value == element.value then return false end
		if value == 1 and element.value then
			window:sfx("success")
		end
		element.value = value
		return true
	end

	element.recast = function(kind)
		tone = TONES[kind] and TONES[kind].color or "accent"
		element:draw("soft")
	end

	element.mount = function(ui)
		local face = element:head(ui, { below = 14, passive = true })
		local amount = element:attach(
			ui,
			window:text(face, "", {
				AnchorPoint = EAST,
				Size = px(0, 20),
				AutomaticSize = WRAP,
				TextSize = 13,
				TextColor3 = "muted",
				TextTruncate = Enum.TextTruncate.None,
			})
		)

		local track = window:new("Frame", face, {
			AnchorPoint = vec(0, 1),
			Position = dim(0, 12, 1, -12),
			Size = dim(1, -24, 0, 6),
			BackgroundColor3 = "track",
			ClipsDescendants = true,
			Corner = 3,
		})

		local fill = window:new("Frame", track, { BackgroundColor3 = "accent", Corner = 3 })
		local sweeping = false

		local function sweep()
			if element.ui ~= ui or element.value ~= nil or not element:shown() or not window.animate then
				sweeping = false
				return
			end
			sweeping = true
			window:set(fill, { Position = part(-0.35, 0), Size = part(0.35, 1) })
			window:tween(fill, { Position = part(1, 0) }, "sweep", sweep)
		end

		ui.draw = function(motion)
			local value = element.value
			amount.Text = element.describe()
			window:paint(fill, "BackgroundColor3", value == 1 and tone == "accent" and "success" or tone, motion)
			if value then
				window:set(fill, { Position = dim() })
				window:tween(fill, { Size = part(value, 1) }, motion and "glide")
			elseif not window.animate then
				window:set(fill, { Position = part(0.3, 0), Size = part(0.4, 1) })
			elseif not sweeping then
				sweep()
			end
		end

		ui.wake = function()
			if element.value == nil and not sweeping then
				sweep()
			end
		end
	end

	return element:finish()
end

function Container:players(text, ...)
	local options = gather("players", { "callback" }, ...)

	local function present(leaving)
		local found = {}
		for _, target in Players:GetPlayers() do
			if
				target ~= leaving
				and (options.me ~= false or target ~= player)
				and (options.team ~= false or target.Team == nil or target.Team ~= player.Team)
				and (not options.filter or options.filter(target))
			then
				table.insert(found, target)
			end
		end
		table.sort(found, function(a, b)
			return string.lower(a.Name) < string.lower(b.Name)
		end)

		return found
	end

	local passed = {}
	for _, key in COMMON do
		passed[key] = options[key]
	end
	passed.multi, passed.save, passed.none = options.multi, false, true
	passed.items = present()

	passed.image = function(target)
		return `rbxthumb://type=AvatarHeadShot&id={target.UserId}&w=48&h=48`
	end

	passed.format = options.format
		or function(target)
			return target.DisplayName == target.Name and target.Name or `{target.DisplayName} @{target.Name}`
		end
	local element = self:dropdown(text, passed)
	element:connect(Players.PlayerAdded, function()
		element:list(present())
	end)

	element:connect(Players.PlayerRemoving, function(leaving)
		element:list(present(leaving))
	end)

	if options.team == false then
		element:connect(player:GetPropertyChangedSignal("Team"), function()
			element:list(present())
		end)
	end

	return element
end

function Container:keybind(text, ...)
	local options = gather("keybind", { "default", "callback" }, ...)
	local element = self:element("keybind", text, options)
	local window = self.window
	local mode = options.mode
	if mode ~= nil and mode ~= "press" and mode ~= "hold" and mode ~= "toggle" then
		complain(`Unknown keybind mode "{mode}". Use press, hold or toggle.`)
		mode = nil
	end

	local stateful = mode == "hold" or mode == "toggle"
	local active = false
	element.mode = mode or "press"
	element.value = chord(options.default)
	element.initial = element.value
	element.floats = options.callback ~= nil and options.float ~= false

	element.read = function()
		return unchord(element.value)
	end

	element.pristine = function()
		return element.value == element.initial and element.mode == (mode or "press")
	end

	element.encode = function()
		return { ["$"] = "key", at = element.value or "", mode = stateful and element.mode or nil }
	end

	element.decode = function(saved)
		if type(saved) ~= "table" or saved["$"] ~= "key" then return nil, false end
		return saved, saved.at == "" or chord(saved.at) ~= nil
	end

	element.write = function(value)
		local wanted = element.mode
		if type(value) == "table" then
			wanted = stateful and (value.mode == "hold" or value.mode == "toggle") and value.mode or wanted
			value = value.at
		end

		local fresh = chord(value)
		if fresh == nil and value ~= nil and value ~= "" and value ~= KEY.None then
			return nil
		end
		local changed = fresh ~= element.value or wanted ~= element.mode
		element.value, element.mode = fresh, wanted
		window.bound = nil
		return changed
	end

	element.origin = { at = element.initial or "", mode = mode }

	element.reset = function()
		return element:set(element.origin)
	end

	element.send = function()
		element:call(options.changed, element:get())
	end

	element.describe = function()
		return keyName(element.value) or window.strings.none
	end

	local function state(on)
		if on ~= active then
			active = on
			element:run(on, unchord(element.value))
			element:draw("soft")
		end
	end

	element.lit = function()
		return active
	end

	element.trigger = function()
		if element.locked then return end
		window:sfx("press")
		if element.mode == "hold" then
			state(true)
		elseif element.mode == "toggle" then
			state(not active)
		else
			element:run(unchord(element.value))
		end
	end

	element.letgo = function()
		if element.mode == "hold" then
			state(false)
		end
	end

	element.press = function(down)
		if not down then
			element.letgo()
		elseif not element:blocked() then
			element.trigger()
		end
	end

	element.activate = function()
		if element:blocked() then
			return
		elseif UserInputService.KeyboardEnabled then
			window:sfx("press")
			window:listenKey(element)
		elseif element.mode ~= "hold" then
			element.trigger()
		end
	end

	element.mount = function(ui)
		local keys = UserInputService.KeyboardEnabled
		local face = element:head(ui, { plate = not keys })
		local switch
		if keys then
			element:keycap(ui)
		end
		if keys and stateful then
			switch = element:attach(ui, window:chip(face, "raised"))
			window:icon(switch, "dual-arrows-horizontal", 14, { Position = dim(0, -13, 0.5, 0) })
			switch:FindFirstChildOfClass("UIPadding")[window.rtl and "PaddingRight" or "PaddingLeft"] =
				UDim.new(0, window:px(32))
			element:tap(switch, "tab", function()
				state(false)
				element:set({ at = element.value or "", mode = element.mode == "hold" and "toggle" or "hold" })
			end)
		end
		element:floater(ui)
		local offer = element:undoer(ui)
		window:tap(face, element.activate)
		if not keys then
			window:grab(face, function(input)
				if element.mode ~= "hold" or element:blocked() then return nil end
				local from, held = flat(input.Position), true
				task.delay(0.15, function()
					if held and (flat(input.Position) - from).Magnitude < 10 then
						element.trigger()
					end
				end)

				return function() end, function()
					held = false
					element.letgo()
				end
			end)
		end

		ui.draw = function(motion)
			if ui.drawKey then
				ui.drawKey(motion)
			else
				window:paint(ui.title, "TextColor3", active and "link" or "text", motion)
			end

			if switch then
				switch.Text = element.mode == "hold" and window.strings.holds or window.strings.toggles
			end
			offer()
		end
	end

	return element:finish()
end

function Container:color(text, ...)
	local options = gather("color", { "default", "callback" }, ...)
	local element = self:element("color", text, options)
	local window = self.window
	element:unrolls()
	local fading = options.alpha ~= nil
	element.value = options.default ~= nil and unhex(options.default) or WHITE
	element.initial = element.value
	element.alpha = fading and math.clamp(finite(options.alpha, 1), 0, 1) or 1
	local firstAlpha = element.alpha
	local h, s, v = element.value:ToHSV()

	element.pristine = function()
		return hex(element.value) == hex(element.initial) and math.abs(element.alpha - firstAlpha) < 0.005
	end

	element.describe = function()
		return hex(element.value)
	end

	element.encode = function()
		return fading and `{hex(element.value)}/{math.round(element.alpha * 100)}` or hex(element.value)
	end

	element.decode = function(saved)
		if type(saved) ~= "string" then return nil, false end
		return saved, unhex((string.gsub(saved, "/.*", ""))) ~= nil
	end

	element.write = function(value)
		local alpha = element.alpha
		if type(value) == "string" then
			local code, percent = string.match(value :: any, "^(.-)/(%d+)$")
			if code and fading then
				alpha = math.clamp(finite(percent, 100) / 100, 0, 1)
			end
			value = code or value
		end

		local color = value ~= nil and unhex(value)
		if not color then return nil end
		local changed = color ~= element.value or alpha ~= element.alpha
		element.value, element.alpha = color, alpha
		if hex(Color3.fromHSV(h, s, v)) ~= hex(color) then
			local hue, saturation, bright = color:ToHSV()
			h, s, v = saturation > 0 and bright > 0 and hue or h, saturation, bright
		end

		return changed
	end

	element.reset = function()
		if element.persist or window.config == element.root then
			return element:set(`{hex(element.initial)}/{math.round(firstAlpha * 100)}`)
		end
		return element
	end

	element.origin = `{hex(element.initial)}/{math.round(firstAlpha * 100)}`

	element.result = function()
		return element.value, element.alpha
	end

	element.mount = function(ui)
		local face = element:head(ui, {})
		element:foldable(ui)

		local function swatch(parent, props)
			local back = window:new("Frame", parent, merge({ BackgroundColor3 = WHITE, Corner = 6 }, props))
			local half = window:new("Frame", back, { Size = part(1, 1), BackgroundColor3 = BLACK, Corner = 6 })
			window:new("UIGradient", half, { Rotation = 45, Transparency = HALVES })
			local top = window:new("Frame", back, { Size = part(1, 1), Corner = 6 })
			window:stroke(back, { Color = "edge" })
			return back,
				function(color, alpha)
					top.BackgroundColor3, top.BackgroundTransparency = color, 1 - alpha
				end
		end

		local preview, tint = swatch(face, { AnchorPoint = EAST, Size = px(36, 20) })
		element:attach(ui, preview, nil, 1)
		local offer = element:undoer(ui)
		local square, dot, marker, slide, code, now, before, sign
		local opened, faded = element.value, element.alpha

		local function ring(parent, size)
			local outer = window:plain(parent, {
				AnchorPoint = MIDDLE,
				Size = px(size, size),
				ZIndex = 4,
				Corner = size / 2,
			})
			window:new("UIStroke", outer, { Color = BLACK, Thickness = 1, Transparency = 0.45 })
			local inner = window:plain(outer, {
				Position = px(2, 2),
				Size = dim(1, -4, 1, -4),
				Corner = size / 2,
			})
			window:new("UIStroke", inner, { Color = WHITE, Thickness = 2 })
			return outer
		end

		local function inside(share, object, size)
			local edge = window:px(size) / 2 / math.max(object, 1)
			return math.clamp(share, edge, 1 - edge)
		end

		ui.draw = function()
			tint(element.value, element.alpha)
			offer()
			if not square then return end
			square.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
			window:set(dot, {
				Position = part(inside(s, square.AbsoluteSize.X, 18), inside(1 - v, square.AbsoluteSize.Y, 18)),
			})
			window:set(marker, { Position = part(inside(h, marker.Parent.AbsoluteSize.X, 16), 0.5) })
			if slide then
				window:set(slide, { Position = part(inside(element.alpha, slide.Parent.AbsoluteSize.X, 16), 0.5) })
			end
			if not code:IsFocused() then
				code.Text = hex(element.value)
			end
			now(element.value, element.alpha)
			local moved = hex(opened) ~= hex(element.value) or math.abs(faded - element.alpha) > 0.005
			before.Visible = moved
			sign.TextColor3 = ink(element.value)
		end

		local function picker(object, apply)
			window:grab(object, function(input)
				if element:blocked() then return nil end
				local color, alpha = element.value, element.alpha

				local function follow(position)
					apply(window:ratio(position, object))
					local fresh = Color3.fromHSV(h, s, v)
					if fresh ~= element.value or element.alpha ~= alpha then
						element.value = fresh
						ui.draw()
						if options.live then
							element:changed()
							element:send()
						end
					end
				end

				window:scrollable(false)
				follow(input.Position)
				return follow,
				function()
					window:scrollable(true)
					if not options.live and (element.value ~= color or element.alpha ~= alpha) then
						element:changed()
						element:send()
					end
				end
			end)
		end

		ui.unfold = function(body)
			local tall = window.touch and 140 or 124
			local bars = fading and 2 or 1
			local bar = math.floor((tall - window.item) / bars) - 8
			local room, tool = window:room(), window.item + 8
			local least = tool + 96
			local copying = HOST.clip ~= nil and room - least - tool >= 112
			local breadth = math.floor(math.max(room * 0.55, least + (copying and tool or 0)))
			local top = window:plain(body, { Size = dim(1, 0, 0, tall), LayoutOrder = 1 })
			square = window:click(top, {
				Size = dim(1, -breadth - 12, 1, 0),
				BackgroundTransparency = 0,
				Corner = 8,
			})

			local side = window:plain(top, {
				AnchorPoint = vec(1, 0),
				Position = part(1, 0),
				Size = dim(0, breadth, 1, 0),
			})

			local function veil(rotation, color, from, to)
				local layer = window:new("Frame", square, { Size = part(1, 1), BackgroundColor3 = color, Corner = 8 })
				window:new("UIGradient", layer, { Rotation = rotation, Transparency = NumberSequence.new(from, to) })
			end

			veil(window.rtl and 180 or 0, WHITE, 0, 1)
			veil(90, BLACK, 1, 0)
			dot = ring(square, 18)

			local function strip(order)
				local hit = window:click(side, { Position = px(0, order * (bar + 8)), Size = dim(1, 0, 0, bar) })
				local line = window:new("Frame", hit, {
					AnchorPoint = WEST,
					Position = part(0, 0.5),
					Size = dim(1, 0, 0, 20),
					BackgroundColor3 = WHITE,
					Corner = 10,
				})

				return hit, line, ring(hit, 16)
			end

			local hues, band
			hues, band, marker = strip(0)
			local keys = {}
			for index = 0, 6 do
				table.insert(keys, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV(index / 6, 1, 1)))
			end
			window:new("UIGradient", band, { Color = ColorSequence.new(keys), Rotation = window.rtl and 180 or 0 })
			if fading then
				local hit, line
				hit, line, slide = strip(1)
				window:paint(line, "BackgroundColor3", "text")
				window:new("UIGradient", line, {
					Transparency = NumberSequence.new(0.9, 0),
					Rotation = window.rtl and 180 or 0,
				})
				picker(hit, function(x)
					element.alpha = math.round(x * 100) / 100
				end)
			end

			local line = window:plain(side, {
				AnchorPoint = vec(0, 1),
				Position = part(0, 1),
				Size = dim(1, 0, 0, window.item),
			})

			local _
			_, now = swatch(line, { Position = px(1, 1), Size = px(window.item - 2, window.item - 2) })
			code = window:field(line, {
				Position = px(tool, 0),
				Size = dim(1, copying and -tool * 2 or -tool, 1, 0),
			})
			ui.box = code
			if copying then
				window:tool(line, "two-stacked-squares", window.strings.copy, {
					AnchorPoint = vec(1, 0),
					Position = part(1, 0),
					Size = px(window.item, window.item),
				}, function()
					if pcall(HOST.clip, hex(element.value)) then
						window:sfx("success")
						window:hint(code, window.strings.copied, 1.5)
					end
				end)
			end
			before, sign = window:tool(line, "arrow-curved-path-left", window.strings.previous, {
				Size = px(window.item, window.item),
				ZIndex = 2,
			}, function()
				if not element:blocked() then
					window:sfx("off")
					element:set(`{hex(opened)}/{math.round(faded * 100)}`)
				end
			end)

			window.painted[sign] = nil
			picker(square, function(x, y)
				s, v = x, 1 - y
			end)

			picker(hues, function(x)
				h = x
			end)

			watch(square, "AbsoluteSize", ui.draw)
			code.FocusLost:Connect(function(_, input)
				local color = unhex(code.Text)
				if
					color
					and not element.locked
					and not (input and input.KeyCode == KEY.Escape)
					and hex(color) ~= hex(element.value)
				then
					element:set(color)
				end
				if element.ui == ui then
					ui.draw()
				end
			end)
		end

		ui.unfolded = function()
			opened, faded = element.value, element.alpha
		end
	end

	return element:finish()
end

function Container:label(text, ...)
	local options = gather("label", {}, ...)
	local element = self:element("label", nil, options)
	local window = self.window
	element.persist = false
	element.value = tostring(text or "")
	element.initial = element.value

	element.write = function(value)
		return element:take(tostring(value))
	end

	element.text = function(_, value)
		return element:set(value, true)
	end

	element.mount = function(ui)
		ui.control = window:plain(element:slot(), {
			Size = part(1, 0),
			AutomaticSize = GROW,
			LayoutOrder = element.order,
		})

		local body = window:prose(ui.control, element.value, { RichText = options.rich == true })
		window:pad(body, 12)

		ui.draw = function()
			body.Text = window:say(element.value)
		end
	end

	return element:finish()
end

function Container:note(title, ...)
	local args = table.pack(...)
	local body = type(args[1]) == "string" and table.remove(args, 1) or ""
	local kind = type(args[1]) == "string" and args[1] or nil
	local options = type(args[1]) == "table" and inspect("note", table.clone(args[1]), true) or {}
	kind = kind or options.kind
	local element = self:element("note", title, options)
	local window = self.window
	element.persist = false
	element.value = body
	element.initial = body
	element.note = body

	element.write = function(value)
		value = tostring(value)
		local changed = value ~= element.value
		element.value, element.note, element.found = value, value, nil
		return changed
	end

	element.recast = function(fresh)
		kind = fresh
		element:draw("soft")
	end

	element.mount = function(ui)
		local tone = TONES[kind] or INFO
		ui.control = window:plain(element:slot(), {
			Size = part(1, 0),
			AutomaticSize = GROW,
			LayoutOrder = element.order,
		})

		local inner = window:plain(ui.control, {
			Size = part(1, 0),
			AutomaticSize = GROW,
		})
		window:pad(inner, 12, 12, 12, 42)
		window:stack(inner, 2)
		ui.title = window:prose(inner, element.label, { Face = "medium", TextColor3 = "text", LayoutOrder = 1 })
		local mark = window:icon(ui.title, tone.icon, 20, {
			Position = dim(0, -21, 0, 9),
			Face = window.glyphs and "solid" or "medium",
			TextColor3 = tone.color,
		})

		local detail = window:prose(inner, "", { TextSize = 13, LayoutOrder = 2 })

		ui.draw = function(motion)
			local now = TONES[kind] or INFO
			detail.Text, detail.Visible = element.value, element.value ~= ""
			mark.Text = window:glyph(now.icon)
			window:paint(mark, "TextColor3", now.color, motion)
		end
	end

	return element:finish()
end

function Container:custom(builder, options)
	options = inspect("custom", table.clone(options or {}), true)
	local element = self:element("custom", options.name, options)
	local window = self.window
	local frame, api, builtScale
	local kit = {
		window = window,
		element = element,
		icon = function(parent, name, size, props)
			return (window:emblem(parent, name, size or 18, props))
		end,
		corner = function(object, radius)
			return window:corner(object, radius or 8)
		end,
		tween = function(object, goal, motion)
			window:tween(object, goal, MOTION[motion] and motion or "soft")
		end,
		paint = function(object, property, token, motion)
			window:paint(object, property, token, MOTION[motion] and motion or nil)
		end,
		connect = function(signal, callback)
			return element:connect(signal, callback)
		end,
		drag = function(object, callback)
			window:grab(object, function(input)
				if element:blocked() then return nil end
				window:scrollable(false)
				callback(input.Position)
				return callback, function()
					window:scrollable(true)
				end
			end)
		end,
	}

	for _, name in { "new", "text", "button", "field", "stroke", "sfx" } do
		kit[name] = function(...)
			return window[name](window, ...)
		end
	end
	setmetatable(kit, {
		__index = function(_, key)
			return (key == "colors" or key == "row" or key == "item") and window[key] or nil
		end,
	})
	frame = window:plain(nil, {
		Size = dim(1, 0, 0, options.height or 0),
		AutomaticSize = options.height and Enum.AutomaticSize.None or GROW,
	})
	builtScale = window.scale
	local ok, result = xpcall(builder, debug.traceback, frame, kit)
	api = ok and type(result) == "table" and result or {}
	if not ok then
		warn(result)
		window:prose(frame, window.strings.broke, {
			TextColor3 = "danger",
			Position = px(12, 12),
			Size = dim(1, -24, 0, 32),
		})
	end

	element.mount = function(ui)
		ui.control = window:plain(element:slot(), {
			Size = part(1, 0),
			AutomaticSize = GROW,
			LayoutOrder = element.order,
		})

		local ratio = window.scale / builtScale
		local zoom = frame:FindFirstChildOfClass("UIScale")
		if ratio ~= 1 and not zoom then
			zoom = Instance.new("UIScale")
			zoom.Parent = frame
		end

		if zoom then
			zoom.Scale = ratio
			frame.Size = dim(1 / ratio, 0, 0, frame.Size.Y.Offset)
		end
		frame.Parent = ui.control

		ui.draw = function()
			if api.render then
				api.render()
			end
		end
	end

	element.clear = function()
		frame.Parent = nil
		Element.clear(element)
	end

	element.read = api.get
	if api.set then
		element.write = function(value)
			local before = api.get and api.get()
			api.set(value)
			return not api.get or not same(before, api.get())
		end
	end

	element.encode = function()
		return encode(element:get())
	end

	element.decode = function(saved)
		local value = decode(saved)
		return value, value ~= nil
	end

	element.onLock = api.lock

	element.cleanup = function()
		fire(api.destroy)
		window:discard(frame)
	end

	for key, value in api do
		if element[key] == nil and key ~= "destroy" then
			element[key] = value
		end
	end
	element.persist = element.persist and element.id ~= nil and api.get ~= nil and api.set ~= nil
	if api.get then
		element.initial = copy(api.get())
	end
	return element:finish()
end

local function toHex(text)
	return (string.gsub(text, ".", function(byte)
		return string.format("%02x", string.byte(byte))
	end))
end

local function hash(text)
	return toHex(EncodingService:ComputeStringHash(text, Enum.HashAlgorithm.Sha256))
end

local function scramble(text, salt)
	local random = Random.new(player.UserId % 2 ^ 31 + #salt)
	local bytes = {}
	for index = 1, #text do
		bytes[index] = string.char(bit32.bxor(string.byte(text, index), random:NextInteger(0, 255)))
	end
	return table.concat(bytes)
end

local function seal(text, salt)
	return toHex(scramble(text, salt))
end

local function unseal(text, salt)
	if type(text) ~= "string" or #text % 2 == 1 or string.find(text, "%X") then
		return nil
	end
	return scramble(
		string.gsub(text, "%x%x", function(pair)
			return string.char(tonumber(pair, 16))
		end),
		salt
	)
end

local Pass = {}
Pass.__index = Pass

function Pass:left()
	return self.expires and math.max(self.expires - clock(), 0) or math.huge
end

function Pass:forget()
	self.vault.write(self.slot, "")
end

function Pass:tier(name)
	return {
		get = function()
			local data = self.data
			return type(data) == "table"
				and (data.tier == name or type(data.tiers) == "table" and table.find(data.tiers, name) ~= nil)
		end,
	}
end

local Gate = setmetatable({}, { __index = Core })
Gate.__index = Gate

local function ask(url, key)
	assert(HOST.request, "Web requests are not available here")
	local response = HOST.request({
		Url = url,
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json" },
		Body = HttpService:JSONEncode({ key = key, user = player.UserId, game = game.GameId }),
	})
	assert(response.StatusCode == 200, `The key service answered {response.StatusCode}`)
	return assert(readJson(response.Body), "The key service sent an invalid answer")
end

local function clean(key, options)
	key = trim(key)
	if not options.exact then
		key = string.upper((string.gsub(key, "%s", "")))
	end
	return key
end

local function verify(options, key)
	if options.check == nil then
		local mine = clean(key, options)
		for _, other in options.keys or {} do
			if clean(other, options) == mine then
				return true, {}
			end
		end

		return table.find(options.hashes or {}, hash(mine)) ~= nil, {}
	end

	local check = type(options.check) == "string" and function(text)
		return ask(options.check, text)
	end or options.check
	local answer = await(function(finish)
		local worker = task.spawn(function()
			finish(table.pack(pcall(check, trim(key))))
		end)

		task.delay(12, function()
			pcall(task.cancel, worker)
			finish({ false, "The key check took too long" })
		end)
	end)

	local ok, result, message = answer[1], answer[2], answer[3]
	if not ok then
		warn(`UI: {result}`)
		return nil, {}
	elseif type(result) == "table" then
		return result.valid == true, result
	end

	return result == true, { message = message }
end

function Gate:build(options)
	local strings = self.strings
	self.main = self:new("Frame", self.screen, {
		Raw = true,
		AnchorPoint = MIDDLE,
		BackgroundColor3 = "bg",
		Active = true,
		Visible = false,
		Corner = 16,
	})
	self:shadow(self.main, 32)
	self:stroke(self.main)
	local _, body = self:scroller(self.main, { Size = part(1, 1) }, 20, 24, 24, 24)
	self.list = self:stack(body, 12)
	local head = self:plain(body, { Size = dim(1, 0, 0, 32), LayoutOrder = 1 })
	self:new("Frame", head, {
		AnchorPoint = WEST,
		Position = part(0, 0.5),
		Size = px(8, 8),
		BackgroundColor3 = "accent",
		Corner = 4,
	})
	self:text(head, self.title, {
		Position = px(18, 0),
		Size = dim(1, -60, 1, 0),
		Face = "medium",
		TextColor3 = "muted",
	})
	self:tool(head, "x", strings.close, {
		AnchorPoint = EAST,
		Position = dim(1, 8, 0.5, 0),
		Size = px(self.touch and 44 or 32, self.touch and 44 or 32),
	}, function()
		if self.pill then
			self:tuck(true)
		else
			self:answer(nil)
		end
	end)

	self:prose(body, strings.unlock, { Face = "bold", TextSize = 22, TextColor3 = "text", LayoutOrder = 2 })
	self:prose(body, options.note or strings.unlockText, { LayoutOrder = 3 })
	local holder = self:plain(body, { Size = dim(1, 0, 0, 44), LayoutOrder = 4 })
	self.box, self.ring = self:field(holder, { Size = part(1, 1), PlaceholderText = strings.keyHint })
	self.message = self:prose(body, "", { TextSize = 13, TextColor3 = "danger", LayoutOrder = 5, Visible = false })
	self.go = self:button(body, strings.continue, "accent", { Size = dim(1, 0, 0, 44), LayoutOrder = 6 }, function()
		self:submit()
	end)

	local links = table.clone(options.links or {})
	if options.link then
		table.insert(links, 1, { text = strings.getKey, url = options.link })
	end
	for index, link in links do
		self:button(
			body,
			link.text or strings.getKey,
			nil,
			{ Size = dim(1, 0, 0, 44), LayoutOrder = 6 + index },
			function()
				self:sfx("press")
				if HOST.clip and pcall(HOST.clip, link.url) then
					self:tell(strings.copied, "success")
					return
				end
				self:dialog(link.text or strings.getKey, strings.copyText, {
					{ text = strings.done, kind = "accent" },
				}, nil, { field = { Text = link.url, TextEditable = false } })
			end
		)
	end

	local length = 0
	watch(self.box, "Text", function()
		local text = trim(self.box.Text)
		local pasted = #text - length > 4
		length = #text
		if pasted and options.pattern and string.match(text, options.pattern) then
			self:submit()
		end
	end)

	self.box.FocusLost:Connect(function(enter)
		if enter then
			self:submit()
		end
	end)

	watch(self.list, "AbsoluteContentSize", function()
		self:measure()
	end)

	self:follow(self.screen, "AbsoluteSize", function()
		self:place()
	end)

	self:followKeyboard(function()
		self:place()
	end)

	self:place()
end

function Gate:measure()
	local high = self:ceiling()
	local width = math.min(self:px(368), self.screen.AbsoluteSize.X - 24)
	local tall = math.min(self.list.AbsoluteContentSize.Y + self:px(44), high - 16)
	self.main.Size = px(width, tall)
	return high
end

function Gate:place()
	self:settle(self.main)
	if self.dead then return end
	local high = self:measure()
	self.main.Position = dim(0.5, 0, 0, math.floor(high / 2))
	self:refit()
end

function Gate:tuck(state)
	if state and not self.bud then
		self.bud = self:button(self.screen, self.title, nil, {
			Raw = true,
			AnchorPoint = vec(0.5, 0),
			Position = dim(0.5, 0, 0, MARGIN),
			Size = px(180, 44),
			BackgroundColor3 = "surface",
		}, function()
			self:tuck(false)
		end)
	end
	self:sfx(state and "close" or "open")
	self.bud.Visible = state
	self:present(self.main, not state)
end

function Gate:tell(text, token)
	self.message.Text = text or ""
	self.message.Visible = text ~= nil
	self:paint(self.message, "TextColor3", token or "danger")
	self:paint(self.ring, "Color", text and not token and "danger" or "accent")
	self:tween(self.ring, { Transparency = (text and not token or self.box:IsFocused()) and 0 or 1 }, "quick")
end

function Gate:busy(state)
	self.working = state
	self.go.Text = state and self.strings.checking or self.strings.continue
	self:tween(self.go, { BackgroundTransparency = state and 0.45 or 0 }, "soft")
	self.box.TextEditable = not state
end

function Gate:answer(pass)
	if self.answered then return end
	self.answered = true
	self:release()
	if pass then
		self:sfx("success")
		self.go.Text = self.strings.welcome
		self:tell(nil)
	else
		self:sfx("close")
	end
	task.delay(pass and self.animate and 0.45 or 0, function()
		self:present(self.main, false, function()
			self:finish()
			task.spawn(self.thread, pass)
		end)
	end)
end

function Gate:reject(text)
	self:sfx("error")
	self:shake(self.box)
	self:tell(text)
end

function Gate:hold()
	self:track(task.spawn(function()
		while not self.dead and self.blocked > clock() do
			self:tell(string.format(self.strings.wait, self:duration(self.blocked - clock())))
			task.wait(0.5)
		end

		if not self.dead then
			self:tell(nil)
		end
	end))
end

function Gate:submit()
	if self.working or self.answered then return end
	local strings, options = self.strings, self.options
	if self.blocked > clock() then
		self:shake(self.box)
		return
	end

	local key = trim(self.box.Text)
	if key == "" then
		self:reject(strings.unlock)
		return
	end
	self:tell(nil)
	self:busy(true)
	local valid, info = verify(options, key)
	if self.answered then return end
	self:busy(false)
	if valid then
		if options.remember ~= false then
			self.vault.write(self.slot, HttpService:JSONEncode({ key = seal(key, self.slot) }))
		end
		self:answer(self.accept(key, info))
		return
	elseif valid == nil then
		self:reject(strings.unchecked)
		return
	end
	self.tries += 1
	if self.tries % self.limit == 0 then
		self.blocked = clock() + math.min(self.cooldown * 2 ^ (self.tries / self.limit - 1), 900)
	end
	self.vault.write(self.slot .. "-tries", HttpService:JSONEncode({ tries = self.tries, blocked = self.blocked }))
	self:reject(type(info.message) == "string" and info.message or strings.wrong)
	if self.blocked > clock() then
		self:hold()
	end
end

local BLANKS: any = {}
for _, row in STRINGS do
	local inside = blanks(row[1])
	BLANKS[row[1]] = inside ~= "" and inside or nil
end

local UI = { themes = THEMES, version = "3.2.2" }

function UI.hash(key: string, exact: boolean?): string
	return hash(clean(key, { exact = exact }))
end

function UI.translate(code, name, words)
	if type(name) == "table" then
		name, words = nil, name
	end
	assert(type(code) == "string" and string.match(code, "^%l%l$"), 'UI.translate needs a two-letter code, like "de"')
	assert(type(words) == "table", "UI.translate needs a table of texts")
	if not table.find(LANGUAGES, code) then
		table.insert(LANGUAGES, code)
	end
	LANGUAGE_NAMES[code] = name or LANGUAGE_NAMES[code] or string.upper(code)
	local known = WORDS[code] or {}
	WORDS[code] = known
	for text, translated in words do
		if type(text) ~= "string" or type(translated) ~= "string" then
			complain("UI.translate accepts only texts")
		elseif BLANKS[text] and blanks(translated) ~= BLANKS[text] then
			complain(`The translation of "{text}" must keep {BLANKS[text]}`)
		else
			known[text] = translated
		end
	end

	for window in windows do
		if window.launched then
			window:relabel()
		end
	end
end

function UI.words()
	local list = {}
	for _, row in STRINGS do
		if not table.find(list, row[1]) then
			table.insert(list, row[1])
		end
	end
	table.sort(list)
	return list
end

function UI.unlock(title, options)
	title = tostring(title or "Access")
	options = inspect("unlock", type(options) == "table" and options or {})
	assert(options.check or options.keys or options.hashes, "UI.unlock needs check, keys or hashes")
	if type(options.check) == "string" and not HOST.request then
		complain(
			"A web address in check works only where web requests are allowed. Use keys, hashes or a function here."
		)
	end

	local name = tostring(options.name or title)
	local vault = storage()
	local slot = `{name}-key-{player.UserId}`

	local function accept(key, info)
		return setmetatable({
			key = key,
			expires = finite(info.expires),
			data = info.data,
			vault = vault,
			slot = slot,
			renew = function(_, reason)
				vault.write(slot, "")
				return UI.unlock(title, merge(table.clone(options), { reason = reason }))
			end,
		}, Pass)
	end

	local function live(valid, info)
		if valid and finite(info.expires) and finite(info.expires) <= clock() then
			return false, { message = nil, late = true }
		end
		return valid, info
	end

	local gate
	local reason = options.reason

	local function open(prefill)
		gate = Core.start(Gate, title, options, table.clone(DEFAULTS))
		local known = readJson(vault.read(`{name}-{player.UserId}`))
		gate:absorb(known and type(known.preferences) == "table" and known.preferences or {})
		gate.rtl = gate:speak(arabic(title .. (options.note or "")))
		gate:recolor()
		local tried = readJson(vault.read(slot .. "-tries")) or {}
		merge(gate, {
			options = options,
			vault = vault,
			slot = slot,
			accept = accept,
			pill = options.pill == true,
			tries = finite(tried.tries, 0),
			blocked = finite(tried.blocked, 0),
			limit = math.max(math.floor(finite(options.attempts, 5)), 1),
			cooldown = math.max(finite(options.cooldown, 30), 1),
		})
		gate:land()
		local screen = gate.screen.AbsoluteSize
		gate.scale = math.clamp(math.floor(math.min(gate.baseScale, screen.X / 320) * 20) / 20, 0.5, 2)
		gate:build(options)
		if prefill then
			gate.box.Text = prefill
		end
		gate:connect(gate.screen.Destroying, function()
			if not gate.dead then
				gate.answered = true
				gate:finish()
				task.spawn(gate.thread, nil)
			end
		end)
	end

	if options.remember ~= false then
		local saved = readJson(vault.read(slot))
		local key = saved and unseal(saved.key, slot)
		if key and key ~= "" then
			local settled = false
			local waiting = task.delay(0.4, function()
				if not settled then
					open(key)
					gate:busy(true)
					gate:present(gate.main, true, nil, true)
				end
			end)

			local valid, info = live(verify(options, key))
			settled = true
			pcall(task.cancel, waiting)
			if gate and gate.dead then return nil end
			if valid then
				local pass = accept(key, info)
				if gate then
					gate.thread = coroutine.running()
					gate:answer(pass)
					return coroutine.yield()
				end

				return pass
			end

			if not gate then
				open(key)
			end
			gate:busy(false)
			if valid == false then
				vault.write(slot, "")
				reason = info.message or info.late and gate.strings.expired or gate.strings.wrong
			else
				reason = gate.strings.unchecked
			end
		end
	end

	if not gate then
		open()
	end
	if reason then
		gate:tell(reason)
	end
	if gate.blocked > clock() then
		gate:hold()
	end
	gate:sfx("open")
	gate:present(gate.main, true, function()
		if usingGamepad() then
			GuiService.SelectedObject = gate.box
		elseif not gate.touch then
			gate.box:CaptureFocus()
		end
	end, true)
	gate.thread = coroutine.running()
	return coroutine.yield()
end

local RESERVED = string.split(
	"window name parent root order path items visible kind emblem folded group page columns loads "
		.. "blank pending cursor pump scroll frame caption arrow plate mark markColor padding counter count "
		.. "drawButton stale removed column elements",
	" "
)

function UI.element(name, builder)
	assert(type(name) == "string" and string.match(name, "^[%a_][%w_]*$"), "UI.element needs a simple name")
	assert(
		not Container[name] and not table.find(RESERVED, name),
		`UI.element: "{name}" is a built-in name, choose another one`
	)
	assert(type(builder) == "function", "UI.element needs a builder function")

	customs[name] = function(container, ...)
		local args = table.pack(...)
		local last = args[args.n]
		local options = {}
		if type(last) == "table" and type(last.options) == "table" then
			options = last.options
			args.n -= 1
		end

		if options.name == nil and type(args[1]) == "string" then
			options = merge(table.clone(options), { name = args[1] })
		end
		return container:custom(function(frame, kit)
			return builder(frame, kit, table.unpack(args, 1, args.n))
		end, options)
	end
end

function UI.window(title, options)
	title = tostring(title or "Window")
	options = inspect("window", type(options) == "table" and options or {})
	local name = tostring(options.name or title)
	local previous = registry.close[name]
	if previous then
		registry.close[name] = nil
		pcall(previous)
	end

	local prefs = table.clone(DEFAULTS)
	if options.floating == false then
		prefs.floating = false
	end
	local self = Core.start(Window, title, options, prefs)
	local size = options.size or vec(660, 460)
	local key = chord(options.key) or "RightControl"
	merge(self, {
		modal = options.modal ~= false,
		closable = options.closable ~= false,
		confirmClose = options.confirmClose ~= false,
		configurable = options.settings ~= false,
		showUser = options.user ~= false,
		toastPlace = options.toasts,
		direction = options.direction,
		closed = options.closed,
		expired = options.expired,
		pass = options.pass,
		size = size,
		sized = options.size ~= nil,
		firstSize = size,
		firstSized = options.size ~= nil,
		firstKey = key,
		firstTheme = self.custom,
		factory = table.clone(self.prefs),
		key = key,
		gamepadKey = options.gamepad or KEY.ButtonR3,
		useDock = options.pill ~= false,
		startHidden = options.hidden == true,
		sink = HttpService:GenerateGUID(false),
		spot = MIDDLE,
		berth = vec(0.5, 0),
		visible = false,
		opened = false,
		launched = false,
		raised = 0,
		unread = 0,
		count = 0,
		serial = 0,
		elements = {},
		entries = {},
		tabs = {},
		ids = {},
		tiles = {},
		toasts = {},
		backlog = {},
		actions = 0,
		waiting = {},
		watchers = {},
		controls = {},
		adjust = {},
		typing = {},
		holds = {},
		eager = {},
		events = { opened = {}, hidden = {}, tab = {}, closed = {} },
	})

	self.shut = function()
		self:destroy()
	end

	registry.close[name] = self.shut
	windows[self] = true
	self.store = Store.open(self, options.save)
	self:adopt(self.store.doc.preferences)
	self:speak()
	self.screen.Parent = playerGui
	self.scale = self:zoom()
	self.deck = self:track(self:new("ScreenGui", playerGui, {
		Name = HttpService:GenerateGUID(false),
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		ScreenInsets = Enum.ScreenInsets.None,
	}))
	self:restack()
	self.toastArea = self:plain(self.screen, { Raw = true, ZIndex = 30 })
	self.toastList = self:stack(self.toastArea, 0)
	self.more = self:plain(self.toastArea, {
		Size = dim(1, 0, 0, 28),
		Visible = false,
	})
	self.moreText = self:text(self.more, "", {
		AnchorPoint = MIDDLE,
		Position = part(0.5, 0.5),
		Size = px(44, 22),
		BackgroundColor3 = "surface",
		BackgroundTransparency = 0,
		Face = "medium",
		TextSize = 13,
		TextXAlignment = CENTER,
		Corner = 11,
	})
	self:stroke(self.moreText)
	self:placeToasts()
	self:listen()
	task.defer(function()
		self:launch()
	end)

	return self
end

return (table.freeze(UI) :: any) :: {
	version: string,
	themes: { [string]: Theme },
	window: (title: string, options: WindowOptions?) -> Window,
	unlock: (title: string, options: UnlockOptions) -> Pass?,
	element: (name: string, builder: (frame: Frame, kit: any, ...any) -> any) -> (),
	translate: (code: string, name: string | Words, words: Words?) -> (),
	words: () -> { string },
	hash: (key: string, exact: boolean?) -> string,
}
