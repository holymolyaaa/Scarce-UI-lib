![Scarce Preview](path/to/preview.png.png)
# Hello User, Thanks for using Scarce!
this is a free UI library that you can use, you could make tabs, create buttons, create sliders and some other stuff.

# How to make your first tab and buttons ETC

So to start off, you gotta load the library and create the window.

```lua
local Scarce = loadstring(game:HttpGet("https://raw.githubusercontent.com/holymolyaaa/Scarce-UI-lib/refs/heads/main/scarce.lua"))()

local win = Scarce:CreateWindow({
    Name = "Scarce",
})
```

This will create and load the UI, `Name` is just the name for your window.

Now to create your first tab, you will do

```lua
local tab = win:CreateTab({
    Name = "Main",
})
```

`Name` is just what you want to call the tab (obviously), this would create the tab.
but if it seems too basic you could add an icon!

```lua
local tab = win:CreateTab({
    Name = "Main",
    Icon = "rbxassetid://0",
})
```

`Icon` is optional, if you want an icon you will have to go https://create.roblox.com/ look on store and find 2D assets, this is the right way to correctly load the Icon!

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

`Name` is the button text, `Description` is optional and it will show a little popup by your mouse when you hover on the button so you can tell the user what it does, and `Callback` is what runs when you click it.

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

`Name` is the toggle name, `Default` is optional and its just if you want it on or off when it loads, and `Callback` gives you `v` which is true or false depending if its on or off.

if you wanna change it or check it later you can do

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

`Name` is the slider name, `Min` is the lowest number it can go, `Max` is the highest number it can go, `Default` is optional and its where the slider starts at, and `Callback` gives you `v` which is the number its on.

if you wanna change it or check it later you can do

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

`Title` is the top text, `Text` is the message, and `Duration` is how long it stays on screen.

# Themes

There are built-in themes in the settings panel: `Default`, `Space`, `Ino`, and `Custom`.

If you want to set a background image from code, you can do

```lua
win:SetBackground("rbxassetid://0")
```

You can also pass an image path or URL.

# Full example

so if you put it all together it would look something like this

```lua
local Scarce = loadstring(game:HttpGet("https://raw.githubusercontent.com/holymolyaaa/Scarce-UI-lib/refs/heads/main/scarce.lua"))()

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
