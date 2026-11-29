<img width="717" height="485" alt="image" src="https://github.com/user-attachments/assets/19b1b58f-fcda-48f2-89ed-22f2d640e857" />

# Hello User, Thanks for using Scarce!
this is a free UI library that you can use, you could make tabs, create buttons, create sliders and some other stuff.

# Instructions on how to create tabs, button etc

First load the library and create a window

```lua
local Scarce = loadstring(game:HttpGet("https://raw.githubusercontent.com/holymolyaaa/Scarce-UI-lib/refs/heads/main/Scarce.lua"))()

local win = Scarce:CreateWindow({
    Name = "Scarce",
})
```

To create your first tab, you will do

```lua
local tab = win:CreateTab({
    Name = "Main",
    Icon = "rbxassetid://0",
})
```

and to set an Icon you will have to go https://create.roblox.com/ look on store and find 2D assets, this is the right way to correctly load the Icon!

To create a button, you will do

```lua
tab:Button({
    Name = "Click Me",
    Description = "prints a message to console",
    Callback = function()
        print("clicked")
    end,
})
```

To create a toggle, you will do

```lua
local tog = tab:Toggle({
    Name = "Enabled",
    Default = false,
    Callback = function(v)
        print(v)
    end,
})
```

To create a slider, you will do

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
