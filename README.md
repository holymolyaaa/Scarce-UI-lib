# Hello, thanks for using Scarce!
Scarce is a free UI library for Roblox. You can create tabs, buttons, toggles, sliders, notifications, and more.

![Scarce Preview](preview.png.png)

# How to make your first tab and buttons

To start, load the library and create the window.

```lua
local Scarce = loadstring(game:HttpGet("https://raw.githubusercontent.com/holymolyaaa/Scarce-UI-lib/refs/heads/main/Scarce.lua"))()

local win = Scarce:CreateWindow({
    Name = "Scarce",
})
```

This will create and load the UI. `Name` is the name for your window.

Now to create your first tab, you will do

```lua
local tab = win:CreateTab({
    Name = "Main",
})
```

`Name` is what you want to call the tab. This will create the tab.
If you want to make it look better, you can add an icon.

```lua
local tab = win:CreateTab({
    Name = "Main",
    Icon = "rbxassetid://0",
})
```

`Icon` is optional. If you want an icon, go to https://create.roblox.com/, look in the store, and find 2D assets. That is the right way to load the icon.

Now to create a button, you will do

```lua
tab:Button({
    Name = "Click Me",
    Description = "prints a message to console",
    Callback = function()
        print("clicked")
    end,
})
```

`Name` is the button text. `Description` is optional and it will show a small popup by your mouse when you hover over the button so you can tell the user what it does. `Callback` is what runs when you click it.

Now to create a toggle, you will do

```lua
local tog = tab:Toggle({
    Name = "Enabled",
    Default = false,
    Callback = function(v)
        print(v)
    end,
})
```

`Name` is the toggle name. `Default` is optional and sets whether it starts on or off. `Callback` gives you `v`, which is true or false depending on if it is on or off.

If you want to change it or check it later, you can do

```lua
tog:Set(true)
print(tog:Get())
```

Now to create a slider, you will do

```lua
local sld = tab:Slider({
    Name = "Speed",
    Min = 16,
    Max = 100,
    Default = 16,
    Callback = function(v)
        print(v)
    end,
})
```

`Name` is the slider name. `Min` is the lowest number it can go. `Max` is the highest number it can go. `Default` is optional and sets where the slider starts. `Callback` gives you `v`, which is the current number.

If you want to change it or check it later, you can do

```lua
sld:Set(50)
print(sld:Get())
```

# Notifications

If you want to send a notification, you can do

```lua
win:SendNotification({
    Title = "Scarce",
    Text = "Something happened",
    Duration = 3,
})
```

`Title` is the top text. `Text` is the message. `Duration` is how long it stays on screen.

# Themes

There are built in themes in the settings panel: `Default`, `Space`, `Ino`, and `Custom`.

If you want to set a background image from code, you can do

```lua
win:SetBackground("rbxassetid://0")
```

You can also pass an image path or URL.

# Suggestions

The UI includes a suggestions button next to the settings icon. You can open it to write feedback or suggestions and send them directly from the UI.

# Full example

If you put it all together, it would look something like this

```lua
local Scarce = loadstring(game:HttpGet("https://raw.githubusercontent.com/holymolyaaa/Scarce-UI-lib/refs/heads/main/Scarce.lua"))()

local win = Scarce:CreateWindow({
    Name = "Scarce",
})

local tab = win:CreateTab({
    Name = "Main",
    Icon = "rbxassetid://0",
})

tab:Button({
    Name = "Click Me",
    Description = "prints a message to console",
    Callback = function()
        win:SendNotification({
            Title = "Scarce",
            Text = "clicked",
            Duration = 3,
        })
    end,
})

local tog = tab:Toggle({
    Name = "Enabled",
    Default = false,
    Callback = function(v)
        print(v)
    end,
})

local sld = tab:Slider({
    Name = "Speed",
    Min = 16,
    Max = 100,
    Default = 16,
    Callback = function(v)
        print(v)
    end,
})
```
