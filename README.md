# UI — a Roblox interface library

A single `ModuleScript` that builds a complete interface from a `LocalScript`, on PC, phone, tablet and gamepad. No `ServerScript` is needed.

## Contents

1. [Install and first window](#1-install-and-first-window)
2. [Four rules that explain everything](#2-four-rules-that-explain-everything)
3. [The window](#3-the-window)
4. [Tabs and sections](#4-tabs-and-sections)
5. [Elements](#5-elements)
6. [Controlling an element](#6-controlling-an-element)
7. [Locks and dependencies](#7-locks-and-dependencies)
8. [Notifications](#8-notifications)
9. [Dialogs](#9-dialogs)
10. [Saving and profiles](#10-saving-and-profiles)
11. [Themes, sizes and player preferences](#11-themes-sizes-and-player-preferences)
12. [Languages](#12-languages)
13. [Key system](#13-key-system)
14. [Your own elements](#14-your-own-elements)
15. [What the player can do](#15-what-the-player-can-do)
16. [Common problems](#16-common-problems)
17. [Quick reference](#17-quick-reference)

---

## 1. Install and first window

1. Drag `UI.rbxmx` into `ReplicatedStorage`. You get a `ModuleScript` named `UI`.
2. Create a `LocalScript` in `StarterPlayer > StarterPlayerScripts`.
3. Paste:

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UI = require(ReplicatedStorage:WaitForChild("UI"))

local window = UI.window("My Hub", { save = true })
local home = window:tab("Home", "gear")
local player = home:section("Player")

player:toggle("Fly", false, function(on)
	print("Fly", on)
end)

player:slider("Speed", 16, 100, 16, function(value)
	local character = game.Players.LocalPlayer.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid.WalkSpeed = value
	end
end)

player:button("Say hello", function()
	window:notify("Hello", "The interface works.", 4, "success")
end)
```

The window appears by itself. `Right Ctrl` hides and shows it. On touch screens a small button with its name stays visible while it is hidden.

**Loading from a file** (only where `readfile` and `loadstring` exist):

```lua
local UI = loadstring(readfile("UI.luau"))()
```

**Extra files**

| File | What it is for |
|---|---|
| `Showcase.client.luau` | A live demo of the features. Its key is `DEMO`. |
| `UICheck.client.luau` | Run it once to find overlapping or cut parts on your device. The result is in the Output. |

---

## 2. Four rules that explain everything

**Rule 1: every element takes `(text, values, callback, options)` in that order**, and you can skip what you do not need:

```lua
section:toggle("A", true, print, { desc = "A description" })
section:toggle("B", print)
section:toggle("C", { default = true, callback = print, desc = "A description" })
```

All three forms are valid.

**Rule 2: every element returns an object** that you can read and change:

```lua
local speed = section:slider("Speed", 0, 100, 16)
print(speed:get())
speed:set(50)
```

**Rule 3: `set` also runs the callback**, unless you pass `true` as the second argument:

```lua
speed:set(50)
speed:set(50, true)
```

**Rule 4: errors do not break the interface.** If your callback throws, the error goes to the Output and the player sees a short message. If you misspell an option, the library warns you and suggests the right name.

---

## 3. The window

```lua
local window = UI.window("Title", {
	name = "my-hub",
	size = Vector2.new(660, 460),
	key = Enum.KeyCode.RightControl,
	theme = "dark",
	save = true,
})
```

### All options

| Option | Type (default) | What it does |
|---|---|---|
| `name` | string (the title) | The window id used for saving. Creating a window with the same name **closes the old one**. |
| `size` | `Vector2` (660×460, or 580×340 on short screens) | Starting size before the interface scale. Minimum 380×280. |
| `key` | `KeyCode` or `"Ctrl+M"` (`RightControl`) | Shows and hides the window. |
| `gamepad` | `KeyCode` (`ButtonR3`) | The same, from a gamepad. |
| `pill` | boolean (`true`) | The small button shown while the window is hidden. |
| `modal` | boolean (`true`) | Frees the mouse in first person. |
| `animate` | boolean (`true`) | Animations. Roblox "Reduced Motion" also turns them off. |
| `hidden` | boolean (`false`) | Starts hidden. |
| `scale` | number (1, or 1.35 on large displays) | Multiplies the size of the whole interface. |
| `font` | font family asset (`BuilderSans`) | The interface font. |
| `theme` | `"dark"`, `"light"` or a color table | See [themes](#11-themes-sizes-and-player-preferences). |
| `language` | `"en"`, `"es"`... (the player's language) | See [languages](#12-languages). |
| `direction` | `"ltr"` or `"rtl"` (from the language) | Forces the layout direction. |
| `strings` | table | Changes the library's own texts. |
| `settings` | boolean (`true`) | The built-in settings page. |
| `closable` | boolean (`true`) | The ✕ button. |
| `confirmClose` | boolean (`true`) | Asks before closing. |
| `user` | boolean (`true`) | The player's picture and name. Pressing it opens settings. |
| `toasts` | `"top"` or `"bottom"` | Where notifications appear. Default: bottom corner with a mouse, top on touch. |
| `floating` | boolean (`true`) | Floating buttons (touch devices). |
| `sound` | boolean (`true`) | Sounds. |
| `volume` | 0 to 1 (0.6) | Sound volume. |
| `sounds` | table | See [sounds](#sounds). |
| `save` | `true` or a table | See [saving](#10-saving-and-profiles). |
| `pass` | from `UI.unlock` | See [key system](#13-key-system). |
| `closed` | function | Runs when the window is closed for good. |
| `expired` | function | Runs when the key expires. |

`sound`, `theme` and similar are **starting values**: a saved choice of the player wins.

### Window methods

```lua
window:show()
window:show(true)
window:show(false)

window:ready(function()
	print("Window is ready")
end)

local stop = window:on("tab", function(name)
	print("Opened", name)
end)
stop()

window:configure()
window:binds(true)
window:sfx("success")
window:close()
window:destroy()
```

- `show()` without an argument toggles.
- `on` accepts `"opened"`, `"hidden"`, `"tab"` and `"closed"`, and returns a function that unsubscribes.
- `configure()` opens or leaves the settings page. `binds(true)` shows the list of shortcuts.
- `close()` closes with an animation, `destroy()` at once.

**Cleanup:** give any connection, instance, thread or function to `window:track` and it is cleaned up with the window:

```lua
window:track(game:GetService("RunService").Heartbeat:Connect(function() end))
window:track(task.spawn(function() end))
window:track(Instance.new("Highlight"))
window:track(function()
	print("Cleaning up")
end)
```

---

## 4. Tabs and sections

```lua
window:group("Features")

local combat = window:tab("Combat", "lightning-bolt")
local aim = combat:section("Aim")
local advanced = aim:section("Advanced")

combat:button("A button placed directly in the tab", function() end)
```

- `window:group(name)` is a small sidebar heading for the tabs that follow.
- `window:tab(name, icon)` — the icon is optional.
- `section()` without a title gives a card with no header. Sections can be nested.
- A titled section **folds** when pressed, and its state is saved.
- On wide screens sections are arranged in two columns automatically.

```lua
combat:badge(3)
combat:badge(nil)
combat:text("Fighting")
combat:select()
aim:fold(true)
aim:show(false)
aim:remove()
```

`badge` puts a counter on the tab (above 99 shows `99+`, `true` shows a dot).

### Icons

Every `icon` value accepts:

- A name from Roblox's **BuilderIcons** font: `"gear"`, `"bell"`, `"eye"`, `"code"`, `"keyboard"`, `"paint-brush"`, `"person-running"`, `"globe-simplified"`, `"backpack"`, `"star"`, `"lock-closed"`, `"trash-can"`, `"lightning-bolt"`.
- An image: `"rbxassetid://123"` or `"123"`.
- A file path (where `getcustomasset` exists).

---

## 5. Elements

### Options shared by all elements

| Option | What it does |
|---|---|
| `id` | Stable identifier for saving and `window:get`. Default: `"Tab/Section/Text"`. **Set it on every saved element** so renaming does not lose its value. |
| `desc` | A description line under the text. |
| `tip` | A tooltip on hover or long press. |
| `icon` | An icon (for buttons and floating buttons). |
| `needs` | [Keeps it locked until a condition is met](#7-locks-and-dependencies). |
| `save` | `false` stops its value being saved. |
| `run` | `true` runs the callback with the default value at start. |
| `float` | `true` starts as a floating button, `false` forbids it (buttons, toggles, keybinds). |
| `hidden` | Starts hidden. |
| `locked` | Starts locked. |
| `callback` | The element's function. |

### button

```lua
section:button("Save", function() end)

section:button("Delete everything", function() end, {
	confirm = true,
	kind = "danger",
})

section:button("Teleport", function() end, { key = Enum.KeyCode.T })
```

| Option | What it does |
|---|---|
| `confirm` | Needs a second press within 4 seconds. |
| `kind` | `"accent"` or `"danger"`. |
| `key` | A shortcut: `Enum.KeyCode.T` or `"Ctrl+T"`. The player can change it. |

The callback may yield (`task.wait`) without freezing the interface.

### buttons — a row of buttons

```lua
section:buttons({
	{ "Left", function() end },
	{ "Right", function() end, kind = "accent" },
	{ text = "Middle", callback = function() end, tip = "A tooltip" },
})
```

Returns a list of elements. `desc` does not apply here (use `tip`). The row wraps by itself when space is short.

### toggle

```lua
local god = section:toggle("Protection", false, function(on)
	print(on)
end, { key = "Ctrl+G" })
```

The value is `true` or `false`. On touch screens it can also be swiped.

### slider

```lua
section:slider("Speed", 0, 100, 16, function(value) end)

section:slider("Opacity", 0, 1, 0.5, function(value) end, {
	format = function(value)
		return math.round(value * 100) .. "%"
	end,
})

section:slider("Range", {
	min = 0,
	max = 500,
	default = { 100, 300 },
	range = true,
	callback = function(range)
		print(range[1], range[2])
	end,
})
```

| Option | Default | What it does |
|---|---|---|
| `min`, `max` | 0 and 100 | Limits. |
| `default` | `min` | Start value. With `range`, a table `{from, to}`. |
| `step` | 1 (0.01 when the span is 2 or less) | Step size. |
| `suffix` | `""` | Text after the number, such as `" studs"`. |
| `format` | | How the number is shown. |
| `live` | `false` | `true`: the callback runs while dragging, not only on release. |
| `range` | `false` | Two handles; the value is `{from, to}`. |

The player can type the number into its box (`100-300` for a range). `Shift` while dragging gives fine control.

### input

```lua
section:input("Name", "Type your name", function(text) end, { length = 20 })

section:input("Age", "Numbers only", function(number) end, {
	numeric = true,
	min = 1,
	max = 120,
})

section:input("Chat", "Press Enter", function(text) end, {
	enter = true,
	clear = true,
})

section:input("Code", "4 characters", function(text) end, {
	check = function(value)
		return #value == 4, "Needs 4 characters"
	end,
})
```

| Option | What it does |
|---|---|
| `default` | Starting text. |
| `numeric` | Numbers only; the value is a `number` (or `nil` when empty). |
| `min`, `max` | Number limits. |
| `length` | Maximum number of characters. |
| `lines` | Number of lines (more than 1 gives a large box). |
| `secret` | Shows dots and is not saved (unless `save = true`). |
| `enter` | The callback runs only on Enter. |
| `clear` | Empties the box after Enter. |
| `live` | The callback runs while typing. |
| `check` | Returns `true/false` and a message shown under the box. |

Without `enter` or `live`, the callback runs when the box loses focus and the value changed.

### dropdown

```lua
local fruit = section:dropdown("Fruit", { "Apple", "Banana" }, "Apple", function(item) end)

section:dropdown("Colors", { "Red", "Green", "Blue" }, { "Red" }, function(items)
	print(table.concat(items, ", "))
end, { multi = true })

section:dropdown("Items", {
	items = {
		{ group = "Light" },
		{ text = "Feather", value = 1, desc = "Weighs nothing", icon = "star" },
		{ group = "Heavy" },
		{ text = "Anvil", value = 2 },
		{ text = "Moon", value = 3, disabled = true },
	},
	default = 1,
	callback = function(value) end,
})

fruit:list({ "Mango", "Peach" })
```

| Option | What it does |
|---|---|
| `items` | Plain values, or `{text, value, desc, icon, disabled}`, or `{group}` as a heading. |
| `default` | A value, or a table of values with `multi`. |
| `multi` | Several choices (with "Select all" and "Clear"). |
| `none` | Pressing the chosen item again clears it. |
| `format` | Turns a value into the text shown. |
| `image` | Returns an image link for each value. |

A search box appears when there are more than 6 items. Hundreds of items stay fast.

### segmented — side-by-side choices

```lua
section:segmented("Quality", { "Low", "Medium", "High" }, "Medium", function(item) end)
```

For short lists (2 to 4). It turns vertical by itself when the texts are long. Accepts `items`, `default` and `format`.

### players — pick a player

```lua
section:players("Target", function(target)
	print(target and target.Name)
end, { me = false, team = false })
```

| Option | What it does |
|---|---|
| `multi` | More than one player. |
| `me` | `false` leaves you out. |
| `team` | `false` leaves your team out. |
| `filter` | `function(player) return true end`. |
| `format` | The name shown. |

The list follows players joining and leaving. It is not saved.

### keybind

```lua
section:keybind("Throw", Enum.KeyCode.F, function() end)

section:keybind("Sprint", Enum.KeyCode.LeftShift, function(on)
	print(on)
end, { mode = "hold" })

section:keybind("Menu", "Ctrl+M", nil, {
	changed = function(key)
		print("New key", key)
	end,
})
```

| `mode` | The callback receives |
|---|---|
| `"press"` (default) | The key, on every press. |
| `"hold"` | `true` when pressed, `false` when released. |
| `"toggle"` | `true`, then `false`, in turn. |

- `changed` runs when the player picks another key. `default` is the first key.
- With `hold` and `toggle` the player can switch between the two in the interface.
- Mouse buttons (`"MouseButton2"`, `"MouseButton3"`), gamepad buttons, and `Ctrl`, `Shift`, `Alt` combinations work.
- While rebinding, `Escape` cancels and `Backspace` clears. A key already in use shows a warning.

### color

```lua
section:color("Trail color", Color3.fromRGB(116, 156, 248), function(color) end)

section:color("See-through color", "#FFAA5A", function(color, alpha)
	print(color, alpha)
end, { alpha = 0.6 })
```

- `default` accepts `Color3`, `"#RRGGBB"` or `"rgb(1,2,3)"`.
- `alpha` adds an opacity slider (0 to 1).
- `live = true`: the callback runs while dragging.

### progress

```lua
local bar = section:progress("Loading", 0)
bar:set(0.5)

local busy = section:progress("Working", { default = false })
busy:set(nil)
busy:set(1)
```

The value goes from 0 to 1. `false` as the default, or `set(nil)`, means unknown duration (a moving line). Accepts `format`. Not saved.

### label and note — text

```lua
local status = section:label("Ready")
status:set("Working now")

section:label("<b>Bold</b> and <i>italic</i>", { rich = true })

section:note("Info", "Some explanation.")
section:note("Done", "Everything is in place.", "success")
section:note("Careful", "Check your settings.", "warning")
section:note("Error", "Something went wrong.", "danger")
```

---

## 6. Controlling an element

```lua
local item = section:toggle("Target", false, function() end)

item:get()
item:set(true)
item:set(false, true)
item:reset()
item:fire()

local off = item:on(function(value)
	print("Changed to", value)
end)
off()

item:callback(function(value) end)

item:text("New name")
item:desc("New description")
item:tip("A tooltip")

item:show(false)
item:show(true)
item:lock(true, "Wait a moment")
item:lock(false)

item:focus()
item:float(true)
item:remove()
```

| Method | Note |
|---|---|
| `get` / `set(value, silent)` | `silent = true` skips the callback. |
| `reset` | Back to the default. |
| `fire` | Runs the callback now (a button acts as if pressed). |
| `on(fn)` | Hears **every** change, silent ones too. Returns an unsubscribe function. |
| `callback(fn)` | Replaces the main function. |
| `focus` | Opens the window and tab, scrolls to the element and highlights it. |
| `list(items)` | Replaces the items of a `dropdown` or `segmented`. |
| `tone(kind)` | Color of a button, note or progress bar. |
| `expand(true)` | Opens the list or color picker. |

### All elements at once

```lua
local speed = window:get("speed")
local values = window:values()
window:load(values)
window:reset()

local stop = window:watch(function(all)
	print("Something changed")
end)
```

- `get(id)` returns the element with that id.
- `values()` is a table `{[id] = value}` in storage form (a color is a string, for example). Use `element:get()` for the original value.
- `load(values)` applies them and runs the callbacks of what changed.
- `watch` runs after changes (grouped every 0.3 seconds).

---

## 7. Locks and dependencies

```lua
local power = section:toggle("Power", false, function() end)

section:slider("Strength", 0, 10, 5, function() end, { needs = power })

local fruit = section:dropdown("Fruit", { "Apple", "Banana" }, nil, function() end)

section:button("Eat", function(value)
	print("Ate", value)
end, { needs = fruit })

local ready = false
local start = section:button("Start", function() end, {
	needs = function()
		return ready
	end,
})
ready = true
start:refresh()
```

- `needs = element`: locked until that element has a value (toggle on, something selected, box not empty). It updates **by itself**.
- A button that needs an element **receives its value** as an argument.
- `needs = function`: **does not update by itself**. Call `element:refresh()` when the condition changes.
- Pressing a locked element tells the player why it is locked.

---

## 8. Notifications

```lua
window:notify("Hello")
window:notify("Done", "Your settings were saved", 4, "success")

window:notify({
	title = "Invite",
	message = "Will you join?",
	seconds = 10,
	kind = "warning",
	actions = {
		{ text = "Join", kind = "accent", callback = function() end },
		{ text = "Later" },
	},
})
```

Arguments: `(title, message, seconds, kind, actions)`.

- Kind: `"success"`, `"warning"` or `"danger"`; without it, plain information.
- Without seconds, the time follows the length of the text. `0` stays until closed.
- Identical notifications merge into `×2` instead of piling up.

### A live notification

```lua
local toast = window:notify("Download", "Please wait", 0)
for step = 1, 10 do
	toast.progress(step / 10)
	task.wait(0.2)
end
toast.update("Finished", "Downloaded", "success", 3)
toast.close()
```

Note: notification functions use a dot `.`, not a colon.

---

## 9. Dialogs

The first three **wait** for the player's answer and return it:

```lua
if window:confirm("Delete?", "This cannot be undone.", true) then
	print("Deleted")
end

local name = window:prompt("Your name?", nil, "Type here", "Player", function(text)
	return #text >= 3, "At least 3 characters"
end)

local side = window:choose("Pick a team", nil, { "Red", "Blue" })
```

| Method | Returns |
|---|---|
| `confirm(title, message, danger)` | `true` or `false`. |
| `prompt(title, message, placeholder, default, check)` | The text, or `nil` if cancelled. |
| `choose(title, message, items)` | The choice, or `nil`. Items are strings or `{text, value}`. |

For full control without waiting:

```lua
local close = window:dialog("Update", "A new version is available.", {
	{ text = "Later", value = false },
	{ text = "Now", kind = "accent", value = true },
}, function(answer)
	print(answer)
end)
close()
```

---

## 10. Saving and profiles

```lua
local window = UI.window("My Hub", { save = true })
```

This one line saves element values, the player's shortcuts and theme, the window position and size, and floating buttons.

> **Important:** permanent saving needs `readfile` and `writefile`. In the normal Roblox client a `LocalScript` has no files, so data lasts **until the player leaves the game** (it survives a script restart). For permanent saving in your game, store `window.store:export()` with your own system and give it back with `import`.

**Saved values come back and run their callbacks by themselves** at start, so you do not need to apply them yourself.

```lua
UI.window("My Hub", {
	save = {
		key = "my-hub",
		shared = false,
		auto = true,
		version = 2,
		migrate = function(values, from)
			if from < 2 then
				values["speed"] = values["old-speed"]
				values["old-speed"] = nil
			end
			return values
		end,
	},
})
```

| Option | What it does |
|---|---|
| `key` | Name of the save file (default: `name`). |
| `shared` | `true`: one file for all games instead of one per game. |
| `auto` | `false`: saving happens only with the "Save now" button. |
| `version` + `migrate` | Converts old data when your data layout changes. |

Files are in `UI/<GameId>/`.

### Profiles

The player manages them in settings, and you can manage them in code:

```lua
local store = window.store

store:list()
store:active()
store:create("Combat")
store:select("Combat")
store:rename("Combat", "PvP")
store:delete("PvP")
store:auto(false)
store:commit()

local text = store:export()
local ok, reason = store:import(text)
```

`create`, `select`, `rename`, `delete` and `import` return `ok, reason`. The limit is 20 profiles.

---

## 11. Themes, sizes and player preferences

A theme is three colors. The rest is derived from them, and text stays readable:

```lua
window:theme("light")

window:theme({
	background = Color3.fromRGB(24, 20, 40),
	accent = Color3.fromRGB(255, 200, 120),
	text = Color3.fromRGB(240, 236, 255),
})
```

For finer control add any of: `bg`, `side`, `surface`, `raised`, `line`, `track`, `edge`, `muted`, `link`, `onAccent`, `success`, `warning`, `danger`, `onDanger`.

`UI.themes.dark` and `UI.themes.light` are the two built-in themes. The player can save named themes of their own in settings.

### Interface size

| Size | Scale |
|---|---|
| `"Compact"` | 0.8 |
| `"Normal"` (default) | 0.9 |
| `"Large"` | 1.0 |

The size scales the window, text and controls together. The player changes it in settings, or you do it in code:

```lua
window:preference("size", "Large")
print(window:preference("size"))
```

### Preferences

`window:preference(key)` reads a value and `window:preference(key, value)` sets it.

| Key | Values |
|---|---|
| `theme` | `"dark"`, `"light"`, or the name of a theme the player saved. |
| `accent`, `background`, `text` | `Color3` or `"#RRGGBB"`. |
| `size` | `"Compact"`, `"Normal"`, `"Large"`. |
| `language` | `"auto"`, `"en"`, `"es"`... |
| `sound` | `true` / `false`. |
| `volume` | 0 to 1. |
| `haptics` | Vibration. |
| `floating` | Turns floating buttons on or off. |
| `tile` | Floating button size: `"Compact"`, `"Normal"`, `"Large"`. |
| `fixed` | Locks floating buttons in place. |
| `stealth` | Nothing stays on screen while the window is hidden. |
| `key` | The key that shows the window. |

### Sounds

```lua
UI.window("My Hub", {
	sounds = {
		press = "rbxassetid://123",
		tick = false,
		success = { id = "rbxassetid://456", volume = 0.5, notes = { 1, 1.5 } },
	},
})
```

Names: `press`, `on`, `off`, `tick`, `tab`, `expand`, `collapse`, `open`, `close`, `notify`, `success`, `warning`, `error`.
`false` removes a sound; `notes` are playback speeds played one after another.

---

## 12. Languages

Built in: `en`, `ar`, `es`, `pt`, `fr`, `tr`, `id`. The player's language is picked automatically and can be changed in settings. Right-to-left languages mirror the layout.

**Your own texts** or **a new language** with one function:

```lua
UI.translate("es", {
	["Speed"] = "Velocidad",
	["Player"] = "Jugador",
})

UI.translate("de", "Deutsch", {
	["Speed"] = "Tempo",
	["Settings"] = "Einstellungen",
	["Choose %s first"] = "Wähle zuerst %s",
})
```

- The key is the **original text** as you wrote it in code, or the library's English text.
- It applies to tabs, sections, elements, descriptions, choices and notifications.
- Missing texts stay as they are. Saving and ids use the original text, so nothing is lost.
- Keep `%s` and `%d` in texts that have them.
- A language code is two lowercase letters. `fa`, `he` and `ur` turn right-to-left automatically.
- `UI.words()` returns all the library's texts so you can translate them.

To change a library text in one window only: `strings = { settings = "Options", yes = "OK" }`.
Common keys: `search`, `yes`, `cancel`, `close`, `settings`, `none`, `sure`, `unlockText`, `getKey`, `continue`.

---

## 13. Key system

`UI.unlock` shows a key screen and **waits**. It returns a `pass` on success, or `nil` if the player closed it.

```lua
local pass = UI.unlock("My Hub", {
	keys = { "ABCD-1234", "VIP-9999" },
	link = "https://example.com/key",
	note = "Get your key from the link",
})
if not pass then
	return
end

local window = UI.window("My Hub", { pass = pass, save = true })
```

### Ways to check a key (pick one)

```lua
UI.unlock("A", { keys = { "FREE" } })

UI.unlock("B", { hashes = { "40b1c789b4fc9a1728b1195404c7b7be07b0801498830b725258ffd17cbae65c" } })

UI.unlock("C", {
	check = function(key)
		if key == "VIP" then
			return { valid = true, expires = workspace:GetServerTimeNow() + 3600, data = { tier = "vip" } }
		end
		return false, "Wrong key"
	end,
})

UI.unlock("D", { check = "https://example.com/verify" })
```

| Way | Explanation |
|---|---|
| `keys` | A list of written keys. |
| `hashes` | SHA-256 fingerprints instead of keys, so the key is not in your code. Run `print(UI.hash("MY-SECRET"))` once and copy the 64 characters into the list. The hash in the example belongs to the key `MY-SECRET`. |
| `check` function | Returns `true/false, message`, or `{valid, expires, data, message}`. |
| `check` address | Sends a `POST` with `{key, user, game}` and expects the same table. Needs an environment that allows web requests from the client. |

`expires` is Unix time in seconds.

> **Security note:** this check runs on the player's device. It stops ordinary users, not someone who edits the script. Do not rely on it to protect anything valuable.

### All options

| Option | Default | What it does |
|---|---|---|
| `exact` | `false` | `true`: letter case and spaces matter (also the second argument of `UI.hash`). |
| `pattern` | | A Lua pattern: pasting a matching key submits it at once. |
| `link` / `links` | | A "Get a key" button, or several `{text, url}`. |
| `note`, `reason` | | An explanation, and a reason message to show. |
| `remember` | `true` | Remembers the key (as far as saving allows). |
| `attempts` | 5 | Tries before a wait. |
| `cooldown` | 30 | Wait in seconds; doubles on repeats. |
| `pill` | `false` | ✕ shrinks the screen to a button instead of cancelling. |
| `name`, `theme`, `strings`, `language`, `sound`, `scale` | | As for the window. |

### The pass

```lua
print(pass.key, pass.data, pass.expires, pass:left())
pass:forget()

section:button("VIP feature", function() end, { needs = pass:tier("vip") })
```

`tier("vip")` unlocks the element when `data.tier == "vip"` or `"vip"` is in `data.tiers`.

With `expires`, the window warns one day, one hour and 5 minutes before the end. At the end it calls `expired` and asks for a new key.

---

## 14. Your own elements

### Used once: `custom`

```lua
section:custom(function(frame, kit)
	frame.Size = UDim2.new(1, 0, 0, 40)
	kit.text(frame, "Hello", { Size = UDim2.fromScale(1, 1), TextColor3 = "accent" })
end)
```

It takes two extra options: `name` (shown in search and part of the id) and `height` (a fixed height):

```lua
section:custom(function(frame) end, { name = "Preview", height = 120 })
```

### Reusable: `UI.element`

```lua
UI.element("clicker", function(frame, kit, text, callback)
	local value = 0
	frame.Size = UDim2.new(1, 0, 0, 44)

	local button = kit.button(frame, text .. ": 0", "accent", {
		Position = UDim2.fromOffset(12, 4),
		Size = UDim2.new(1, -24, 1, -8),
	}, function()
		kit.element:set(value + 1)
	end)

	return {
		get = function()
			return value
		end,
		set = function(number)
			value = number
			button.Text = text .. ": " .. number
			callback(number)
		end,
	}
end)

local clicks = section:clicker("Clicks", function(n)
	print(n)
end)
clicks:set(10)

section:clicker("Saved", function() end, { options = { id = "clicks" } })
```

- The arguments after `kit` are what you pass when you call it.
- Shared options go in a last argument, `{ options = {...} }`.
- Everything you return is optional: `get` and `set` (make it saved), `render` (redraw), `lock(state)`, `destroy`.

### What `kit` contains

| Tool | What it does |
|---|---|
| `new(class, parent, props)` | Creates an instance that follows theme and size. |
| `text(parent, text, props)` | A text. |
| `button(parent, text, tone, props, callback)` | A button in the library's style. |
| `field(parent, props)` | A text box. |
| `icon(parent, name, size, props)` | An icon. |
| `stroke(object, props)` / `corner(object, radius)` | Borders and corners. |
| `paint(object, property, token, motion)` | A theme color that follows theme changes. |
| `tween(object, goal, motion)` | Animation: `quick`, `soft`, `glide`. |
| `drag(object, fn)` | Dragging; `fn(position)`. |
| `connect(signal, fn)` | A connection removed with the element. |
| `sfx(name, pitch)` | A sound. |
| `window`, `element`, `colors`, `row`, `item` | The window, the element, the colors, row and control heights. |

In `props`, give a theme color by its name (`TextColor3 = "text"`), plus `Face = "regular" | "medium" | "bold"` and `Corner = 8`.

---

## 15. What the player can do

You do not need to program any of this.

**Settings page** (⚙ or the player picture): theme and colors, interface size, language, sounds, vibration, stealth, the window key, floating buttons, profiles, the key, and reset all. Only what fits the device is shown.

**Keyboard**

| Key | Action |
|---|---|
| `Right Ctrl` (or `key`) | Show / hide. |
| `Ctrl+K` | Search. |
| Arrows and `Enter` | Move through search and lists. |

**Gamepad**

| Button | Action |
|---|---|
| `R3` (or `gamepad`) | Show / hide. |
| `L1` / `R1` | Previous / next tab. |
| D-pad left / right | Change the selected slider. |
| `B` | Close a dialog or hide the window. |

**Window**

- Drag the header to move it; double-click the header to fill the screen.
- Edges and corner resize it. When narrow, the sidebar shrinks to icons.
- On touch: drag it down off the screen to hide it.

**Search** finds any element in any tab (small typos are fine) and can flip toggles from the results.

**Floating buttons (touch):** the pin next to a button or toggle puts it on the screen. Drag it anywhere; drop it on the bin to remove it.

---

## 16. Common problems

| Problem | Cause and fix |
|---|---|
| `UI: Unknown option "..."` | A misspelled option. The warning suggests the right one. |
| `The id "..." is already used` | Two elements share an `id`. Change one. |
| `"..." cannot take the value ...` | `set` received the wrong type or an item not in the list. |
| Settings are lost after leaving | There are no files in this environment. See [saving](#10-saving-and-profiles). |
| A value was lost after renaming an element | Give it a fixed `id`. |
| A button with a `needs` function stays locked | Call `element:refresh()`. |
| `toast:close()` misbehaves | Write `toast.close()` with a dot. |
| A callback runs at start by itself | A saved value is coming back. That is intended; use `save = false` to stop it. |
| The old window disappeared | Two windows share a `name`. Give each its own. |
| Something is cut or overlaps | Run `UICheck.client.luau` and read the Output. |

---

## 17. Quick reference

```text
UI.window(title, options)          -> Window
UI.unlock(title, options)          -> Pass | nil        (waits)
UI.element(name, builder)
UI.translate(code, [name], words)
UI.words()                         -> { string }
UI.hash(key, exact?)               -> string
UI.themes, UI.version

Window:  tab group show ready on configure binds sfx track close destroy
         notify dialog confirm prompt choose
         theme preference get values load reset watch store

Tab / Section:  section badge text show fold select remove
         button(text, callback, options)
         buttons(list)
         toggle(text, default, callback, options)
         slider(text, min, max, default, callback, options)
         input(text, placeholder, callback, options)
         dropdown(text, items, default, callback, options)
         segmented(text, items, default, callback, options)
         players(text, callback, options)
         keybind(text, default, callback, options)
         color(text, default, callback, options)
         progress(text, default, options)
         label(text, options)
         note(title, text, kind, options)
         custom(builder, options)

Element: get set reset fire on callback text desc tip show lock refresh
         focus float list tone expand remove

Store:   list active select create rename delete auto commit export import

Toast:   close() update(title, message, kind, seconds) progress(value)

Pass:    key data expires left() forget() tier(name)
```
