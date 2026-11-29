-- ----------------------------------------------------------- //
local cg = game:GetService("CoreGui")
-- ----------------------------------------------------------- //
local uis = game:GetService("UserInputService")
-- ----------------------------------------------------------- //
local ts = game:GetService("TweenService")
-- ----------------------------------------------------------- //
local rs = game:GetService("RunService")
-- ----------------------------------------------------------- //
local lp = game:GetService("Players").LocalPlayer
-- ----------------------------------------------------------- //
local function geticon()
    local name = "ScarceIcon.png"
    local url = "https://raw.githubusercontent.com/holymolyaaa/Scarce-UI-lib/refs/heads/main/ScarceIcon.png"
    if not isfile(name) then
        local req = request or http_request or (syn and syn.request)
        if req then
            local ok, res = pcall(req, { Url = url, Method = "GET" })
            if ok and res and res.Body then
                pcall(writefile, name, res.Body)
            end
        end
    end
    local ok, asset = pcall(getcustomasset, name)
    if ok and type(asset) == "string" and asset ~= "" then
        return asset
    end
    return nil
end
-- ----------------------------------------------------------- //
local Scarce = {}
-- ----------------------------------------------------------- //
function Scarce:CreateWindow(opts)
    opts = opts or {}
    local wname = opts.Name or "Scarce"
    for _, n in ipairs({"ScarceUI", "ownui"}) do
        local old = cg:FindFirstChild(n)
        if old then
            old:Destroy()
        end
    end
    local sg = Instance.new("ScreenGui")
    sg.Name = "ScarceUI"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = cg

    local main = Instance.new("Frame")
    main.Name = "main"
    main.Size = UDim2.fromOffset(700, 480)
    main.Position = UDim2.fromScale(0.5, 0.5)
    main.AnchorPoint = Vector2.new(0.5, 0.5)
    main.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.ZIndex = 10
    main.Visible = true
    main.Parent = sg
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = main
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(55, 55, 55)
    stroke.Thickness = 1
    stroke.Parent = main

    local top = Instance.new("Frame")
    top.Name = "top"
    top.Position = UDim2.fromOffset(0, 0)
    top.Size = UDim2.new(1, 0, 0, 46)
    top.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
    top.BorderSizePixel = 0
    top.ZIndex = 11
    top.Parent = main
    local topc = Instance.new("UICorner")
    topc.CornerRadius = UDim.new(0, 8)
    topc.Parent = top

    local timg = Instance.new("ImageLabel")
    timg.Name = "title"
    timg.AnchorPoint = Vector2.new(0.5, 0)
    timg.BackgroundTransparency = 1
    timg.Position = UDim2.new(0.5, 0, 0, 6)
    timg.Size = UDim2.fromOffset(130, 34)
    local icon2 = geticon()
    if icon2 then
        timg.Image = icon2
    else
        timg.Visible = false
    end
    timg.ScaleType = Enum.ScaleType.Fit
    timg.ImageColor3 = Color3.fromRGB(255, 255, 255)
    timg.ZIndex = 12
    timg.Parent = main
    -- ----------------------------------------------------------- //
    local tg = Instance.new("UIGradient")
    tg.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(210, 210, 210)),
        ColorSequenceKeypoint.new(0.42, Color3.fromRGB(210, 210, 210)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.58, Color3.fromRGB(210, 210, 210)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 210)),
    })
    tg.Offset = Vector2.new(-1, 0)
    tg.Parent = timg
    -- ----------------------------------------------------------- //
    task.spawn(function()
        while sg.Parent do
            tg.Offset = Vector2.new(-1, 0)
            local tw = ts:Create(tg, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Offset = Vector2.new(1, 0),
            })
            tw:Play()
            tw.Completed:Wait()
            task.wait(5)
        end
    end)

    local sec = Instance.new("Frame")
    sec.Name = "sec"
    sec.Position = UDim2.fromOffset(14, 58)
    sec.Size = UDim2.new(0, 230, 1, -72)
    sec.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    sec.BorderSizePixel = 0
    sec.ZIndex = 11
    sec.Parent = main
    local secc = Instance.new("UICorner")
    secc.CornerRadius = UDim.new(0, 6)
    secc.Parent = sec
    local secpad = Instance.new("UIPadding")
    secpad.PaddingTop = UDim.new(0, 10)
    secpad.PaddingLeft = UDim.new(0, 8)
    secpad.PaddingRight = UDim.new(0, 8)
    secpad.Parent = sec
    local seclist = Instance.new("UIListLayout")
    seclist.SortOrder = Enum.SortOrder.LayoutOrder
    seclist.Padding = UDim.new(0, 8)
    seclist.Parent = sec

    local sec2 = Instance.new("Frame")
    sec2.Name = "sec2"
    sec2.Position = UDim2.fromOffset(258, 58)
    sec2.Size = UDim2.new(1, -272, 1, -72)
    sec2.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    sec2.BorderSizePixel = 0
    sec2.ZIndex = 11
    sec2.Parent = main
    local sec2c = Instance.new("UICorner")
    sec2c.CornerRadius = UDim.new(0, 6)
    sec2c.Parent = sec2

    local mini = Instance.new("TextButton")
    mini.Name = "mini"
    mini.AnchorPoint = Vector2.new(1, 1)
    mini.Position = UDim2.new(1, -20, 1, -40)
    mini.Size = UDim2.fromOffset(220, 44)
    mini.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    mini.BorderSizePixel = 0
    mini.Text = wname
    mini.TextColor3 = Color3.fromRGB(230, 230, 230)
    mini.TextSize = 15
    mini.Font = Enum.Font.Gotham
    mini.AutoButtonColor = false
    mini.Visible = false
    mini.ZIndex = 30
    mini.Parent = sg
    local minic = Instance.new("UICorner")
    minic.CornerRadius = UDim.new(0, 8)
    minic.Parent = mini
    local minis = Instance.new("UIStroke")
    minis.Color = Color3.fromRGB(55, 55, 55)
    minis.Thickness = 1
    minis.Parent = mini

    local btns = {
        { n = "min", img = "rbxassetid://121304296213645", x = -84 },
        { n = "max", img = "rbxassetid://76045941763188", x = -52 },
        { n = "close", img = "rbxassetid://110786993356448", x = -20 },
    }
    local maxed = false
    local oldsize = main.Size
    local oldpos = main.Position
    local busy = false
    local ibtns = {}
    local function minisize() return mini.Size end
    local function minipos()
        local ssz = minisize()
        return UDim2.new(1, -(20 + (ssz.X.Offset / 2)), 1, -(40 + (ssz.Y.Offset / 2)))
    end
    local function fadeicons(v)
        for _, b in ipairs(ibtns) do
            ts:Create(b, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { ImageTransparency = v }):Play()
        end
        ts:Create(timg, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { ImageTransparency = v }):Play()
    end
    local function showmain()
        if busy then return end
        busy = true
        mini.Visible = false
        main.Visible = true
        main.Size = minisize()
        main.Position = minipos()
        fadeicons(0)
        local t = ts:Create(main, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = oldsize, Position = oldpos })
        t:Play()
        t.Completed:Once(function() busy = false end)
    end
    local function hidemain()
        if busy then return end
        busy = true
        oldsize = main.Size
        oldpos = main.Position
        fadeicons(1)
        local t = ts:Create(main, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), { Size = minisize(), Position = minipos() })
        t:Play()
        t.Completed:Once(function() main.Visible = false mini.Visible = true busy = false end)
    end
    mini.MouseButton1Click:Connect(function() showmain() end)
    for _, b in ipairs(btns) do
        local btn = Instance.new("ImageButton")
        btn.Name = b.n
        btn.AnchorPoint = Vector2.new(1, 0)
        btn.Position = UDim2.new(1, b.x, 0, 13)
        btn.Size = UDim2.fromOffset(20, 20)
        btn.BackgroundTransparency = 1
        btn.BorderSizePixel = 0
        btn.Image = b.img
        btn.ImageColor3 = Color3.fromRGB(200, 200, 200)
        btn.ScaleType = Enum.ScaleType.Fit
        btn.AutoButtonColor = false
        btn.ZIndex = 12
        btn.Parent = main
        table.insert(ibtns, btn)
        btn.MouseEnter:Connect(function()
            ts:Create(btn, TweenInfo.new(0.14, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { ImageColor3 = Color3.fromRGB(255, 255, 255), Size = UDim2.fromOffset(23, 23) }):Play()
        end)
        btn.MouseLeave:Connect(function()
            ts:Create(btn, TweenInfo.new(0.14, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { ImageColor3 = Color3.fromRGB(200, 200, 200), Size = UDim2.fromOffset(20, 20) }):Play()
        end)
        btn.MouseButton1Click:Connect(function()
            if b.n == "close" then
                sg:Destroy()
            elseif b.n == "min" then
                hidemain()
            elseif b.n == "max" then
                maxed = not maxed
                if maxed then
                    oldsize = main.Size
                    oldpos = main.Position
                    ts:Create(main, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(900, 650), Position = UDim2.fromScale(0.5, 0.5) }):Play()
                else
                    ts:Create(main, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = oldsize, Position = oldpos }):Play()
                end
            end
        end)
    end

    local drag = { on = false, start = nil, pos = nil }
    local function topbarhit(p)
        local ap = main.AbsolutePosition
        local asz = main.AbsoluteSize
        return p.X >= ap.X and p.X <= ap.X + asz.X and p.Y >= ap.Y and p.Y <= ap.Y + 46
    end
    main.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            if topbarhit(i.Position) then
                drag.on = true
                drag.start = i.Position
                drag.pos = main.Position
            end
        end
    end)
    main.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag.on = false
        end
    end)
    uis.InputChanged:Connect(function(i)
        if not drag.on then return end
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
            local d = i.Position - drag.start
            ts:Create(main, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Position = UDim2.new(drag.pos.X.Scale, drag.pos.X.Offset + d.X, drag.pos.Y.Scale, drag.pos.Y.Offset + d.Y),
            }):Play()
        end
    end)

    local tip = Instance.new("Frame")
    tip.Name = "tip"
    tip.AutomaticSize = Enum.AutomaticSize.XY
    tip.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    tip.BorderSizePixel = 0
    tip.Visible = false
    tip.ZIndex = 60
    tip.Parent = sg
    -- ----------------------------------------------------------- //
    local tipc = Instance.new("UICorner")
    tipc.CornerRadius = UDim.new(0, 6)
    tipc.Parent = tip
    -- ----------------------------------------------------------- //
    local tips = Instance.new("UIStroke")
    tips.Color = Color3.fromRGB(55, 55, 55)
    tips.Thickness = 1
    tips.Parent = tip
    -- ----------------------------------------------------------- //
    local tipp = Instance.new("UIPadding")
    tipp.PaddingTop = UDim.new(0, 6)
    tipp.PaddingBottom = UDim.new(0, 6)
    tipp.PaddingLeft = UDim.new(0, 8)
    tipp.PaddingRight = UDim.new(0, 8)
    tipp.Parent = tip
    -- ----------------------------------------------------------- //
    local tipl = Instance.new("TextLabel")
    tipl.Name = "lbl"
    tipl.AutomaticSize = Enum.AutomaticSize.XY
    tipl.BackgroundTransparency = 1
    tipl.Text = ""
    tipl.TextColor3 = Color3.fromRGB(230, 230, 230)
    tipl.TextSize = 13
    tipl.Font = Enum.Font.Gotham
    tipl.TextXAlignment = Enum.TextXAlignment.Left
    tipl.ZIndex = 61
    tipl.Parent = tip
    -- ----------------------------------------------------------- //
    local tipon = false
    -- ----------------------------------------------------------- //
    local function showtip(txt)
        tipl.Text = txt
        tip.Visible = true
        tipon = true
    end
    -- ----------------------------------------------------------- //
    local function hidetip()
        tip.Visible = false
        tipon = false
    end
    -- ----------------------------------------------------------- //
    local tipcon
    tipcon = rs.RenderStepped:Connect(function()
        if not sg.Parent then
            if tipcon then tipcon:Disconnect() end
            return
        end
        if not tipon then return end
        local m = uis:GetMouseLocation()
        tip.Position = UDim2.fromOffset(m.X + 8, m.Y + 8)
    end)
    -- ----------------------------------------------------------- //
    sg.Destroying:Connect(function()
        if tipcon then tipcon:Disconnect() tipcon = nil end
    end)
    -- ----------------------------------------------------------- //
    local pages = {}
    local tabbtns = {}
    local first = true

    local function showpage(name)
        for k, p in pairs(pages) do
            p.Visible = k == name
        end
        for k, b in pairs(tabbtns) do
            local col = k == name and Color3.fromRGB(38, 38, 38) or Color3.fromRGB(30, 30, 30)
            ts:Create(b, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { BackgroundColor3 = col }):Play()
        end
    end

    local win = {}

    function win:CreateTab(topts)
        topts = topts or {}
        local tname = topts.Name or "Tab"
        local ticon = topts.Icon or ""

        local p = Instance.new("Frame")
        p.Name = tname
        p.Size = UDim2.fromScale(1, 1)
        p.BackgroundTransparency = 1
        p.Visible = false
        p.ZIndex = 12
        p.Parent = sec2
        local pad = Instance.new("UIPadding")
        pad.PaddingTop = UDim.new(0, 12)
        pad.PaddingLeft = UDim.new(0, 12)
        pad.PaddingRight = UDim.new(0, 12)
        pad.Parent = p
        local list = Instance.new("UIListLayout")
        list.SortOrder = Enum.SortOrder.LayoutOrder
        list.Padding = UDim.new(0, 10)
        list.Parent = p
        pages[tname] = p

        local b = Instance.new("TextButton")
        b.Name = tname
        b.Size = UDim2.new(1, 0, 0, 46)
        b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        b.BorderSizePixel = 0
        b.Text = tname
        b.TextColor3 = Color3.fromRGB(235, 235, 235)
        b.TextSize = 15
        b.Font = Enum.Font.Gotham
        b.TextXAlignment = Enum.TextXAlignment.Left
        b.AutoButtonColor = false
        b.ZIndex = 12
        b.Parent = sec
        local bc = Instance.new("UICorner")
        bc.CornerRadius = UDim.new(0, 6)
        bc.Parent = b
        local bp = Instance.new("UIPadding")
        bp.PaddingLeft = UDim.new(0, 12)
        bp.PaddingRight = UDim.new(0, 12)
        bp.Parent = b
        if ticon ~= "" then
            local bi = Instance.new("ImageLabel")
            bi.AnchorPoint = Vector2.new(1, 0.5)
            bi.Position = UDim2.new(1, 0, 0.5, 0)
            bi.Size = UDim2.fromOffset(18, 18)
            bi.BackgroundTransparency = 1
            bi.Image = ticon
            bi.ScaleType = Enum.ScaleType.Fit
            bi.ImageColor3 = Color3.fromRGB(210, 210, 210)
            bi.ZIndex = 12
            bi.Parent = b
        end
        b.MouseButton1Click:Connect(function()
            showpage(tname)
        end)
        b.MouseEnter:Connect(function()
            if not p.Visible then
                ts:Create(b, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(36, 36, 36) }):Play()
            end
        end)
        b.MouseLeave:Connect(function()
            local col = p.Visible and Color3.fromRGB(38, 38, 38) or Color3.fromRGB(30, 30, 30)
            ts:Create(b, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { BackgroundColor3 = col }):Play()
        end)
        tabbtns[tname] = b
        if first then
            first = false
            showpage(tname)
        end

        local tab = {}

        function tab:Button(bopts)
            bopts = bopts or {}
            local bt = Instance.new("TextButton")
            bt.Size = UDim2.new(1, 0, 0, 44)
            bt.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            bt.BorderSizePixel = 0
            bt.Text = bopts.Name or "Button"
            bt.TextColor3 = Color3.fromRGB(235, 235, 235)
            bt.TextSize = 14
            bt.Font = Enum.Font.Gotham
            bt.AutoButtonColor = false
            bt.ZIndex = 12
            bt.Parent = p
            local btc = Instance.new("UICorner")
            btc.CornerRadius = UDim.new(0, 6)
            btc.Parent = bt
            local desc = bopts.Description or bopts.ButtonDescription
            bt.MouseEnter:Connect(function()
                ts:Create(bt, TweenInfo.new(0.16, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(36, 36, 36) }):Play()
                if desc and desc ~= "" then
                    showtip(desc)
                end
            end)
            bt.MouseLeave:Connect(function()
                ts:Create(bt, TweenInfo.new(0.16, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(30, 30, 30) }):Play()
                hidetip()
            end)
            bt.MouseButton1Click:Connect(function()
                if bopts.Callback then
                    bopts.Callback()
                end
            end)
        end

        function tab:Toggle(tgopts)
            tgopts = tgopts or {}
            local state = tgopts.Default == true
            local tog = Instance.new("Frame")
            tog.Size = UDim2.new(1, 0, 0, 44)
            tog.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            tog.BorderSizePixel = 0
            tog.ZIndex = 12
            tog.Parent = p
            local togc = Instance.new("UICorner")
            togc.CornerRadius = UDim.new(0, 6)
            togc.Parent = tog
            local togl = Instance.new("TextLabel")
            togl.BackgroundTransparency = 1
            togl.Position = UDim2.fromOffset(12, 0)
            togl.Size = UDim2.new(1, -70, 1, 0)
            togl.Text = tgopts.Name or "Toggle"
            togl.TextColor3 = Color3.fromRGB(235, 235, 235)
            togl.TextSize = 14
            togl.Font = Enum.Font.Gotham
            togl.TextXAlignment = Enum.TextXAlignment.Left
            togl.ZIndex = 12
            togl.Parent = tog
            local togbtn = Instance.new("TextButton")
            togbtn.AnchorPoint = Vector2.new(1, 0.5)
            togbtn.Position = UDim2.new(1, -12, 0.5, 0)
            togbtn.Size = UDim2.fromOffset(42, 24)
            togbtn.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
            togbtn.BorderSizePixel = 0
            togbtn.Text = ""
            togbtn.AutoButtonColor = false
            togbtn.ZIndex = 12
            togbtn.Parent = tog
            local togbtnc = Instance.new("UICorner")
            togbtnc.CornerRadius = UDim.new(1, 0)
            togbtnc.Parent = togbtn
            local togknob = Instance.new("Frame")
            togknob.AnchorPoint = Vector2.new(0, 0.5)
            togknob.Position = UDim2.new(0, 3, 0.5, 0)
            togknob.Size = UDim2.fromOffset(18, 18)
            togknob.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
            togknob.BorderSizePixel = 0
            togknob.ZIndex = 13
            togknob.Parent = togbtn
            local togknobc = Instance.new("UICorner")
            togknobc.CornerRadius = UDim.new(1, 0)
            togknobc.Parent = togknob

            local function render(v)
                if v then
                    ts:Create(togbtn, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(185, 185, 185) }):Play()
                    ts:Create(togknob, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.new(1, -21, 0.5, 0) }):Play()
                else
                    ts:Create(togbtn, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(55, 55, 55) }):Play()
                    ts:Create(togknob, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) }):Play()
                end
            end

            local api = {}
            function api:Set(v)
                state = v == true
                render(state)
                if tgopts.Callback then
                    tgopts.Callback(state)
                end
            end
            function api:Get()
                return state
            end

            togbtn.MouseButton1Click:Connect(function()
                api:Set(not state)
            end)

            if state then
                render(true)
            end

            return api
        end

        function tab:Slider(sopts)
            sopts = sopts or {}
            local minv = sopts.Min or 0
            local maxv = sopts.Max or 100
            local val = math.clamp(sopts.Default or minv, minv, maxv)

            local sld = Instance.new("Frame")
            sld.Size = UDim2.new(1, 0, 0, 64)
            sld.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            sld.BorderSizePixel = 0
            sld.ZIndex = 12
            sld.Parent = p
            local sldc = Instance.new("UICorner")
            sldc.CornerRadius = UDim.new(0, 6)
            sldc.Parent = sld
            local sldl = Instance.new("TextLabel")
            sldl.BackgroundTransparency = 1
            sldl.Position = UDim2.fromOffset(12, 8)
            sldl.Size = UDim2.new(1, -80, 0, 20)
            sldl.Text = sopts.Name or "Slider"
            sldl.TextColor3 = Color3.fromRGB(235, 235, 235)
            sldl.TextSize = 14
            sldl.Font = Enum.Font.Gotham
            sldl.TextXAlignment = Enum.TextXAlignment.Left
            sldl.ZIndex = 12
            sldl.Parent = sld
            local sldv = Instance.new("TextLabel")
            sldv.BackgroundTransparency = 1
            sldv.AnchorPoint = Vector2.new(1, 0)
            sldv.Position = UDim2.new(1, -12, 0, 8)
            sldv.Size = UDim2.fromOffset(60, 20)
            sldv.Text = tostring(val)
            sldv.TextColor3 = Color3.fromRGB(180, 180, 180)
            sldv.TextSize = 13
            sldv.Font = Enum.Font.Gotham
            sldv.TextXAlignment = Enum.TextXAlignment.Right
            sldv.ZIndex = 12
            sldv.Parent = sld
            local bar = Instance.new("Frame")
            bar.Position = UDim2.fromOffset(12, 40)
            bar.Size = UDim2.new(1, -24, 0, 6)
            bar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            bar.BorderSizePixel = 0
            bar.ZIndex = 12
            bar.Parent = sld
            local barc = Instance.new("UICorner")
            barc.CornerRadius = UDim.new(1, 0)
            barc.Parent = bar
            local fill = Instance.new("Frame")
            fill.Size = UDim2.fromScale(0, 1)
            fill.BackgroundColor3 = Color3.fromRGB(185, 185, 185)
            fill.BorderSizePixel = 0
            fill.ZIndex = 13
            fill.Parent = bar
            local fillc = Instance.new("UICorner")
            fillc.CornerRadius = UDim.new(1, 0)
            fillc.Parent = fill
            local knob = Instance.new("Frame")
            knob.AnchorPoint = Vector2.new(0.5, 0.5)
            knob.Position = UDim2.fromScale(0, 0.5)
            knob.Size = UDim2.fromOffset(14, 14)
            knob.BackgroundColor3 = Color3.fromRGB(235, 235, 235)
            knob.BorderSizePixel = 0
            knob.ZIndex = 14
            knob.Parent = bar
            local knobc = Instance.new("UICorner")
            knobc.CornerRadius = UDim.new(1, 0)
            knobc.Parent = knob

            local dragging = false
            local function setv(v, instant)
                val = math.clamp(math.floor(v + 0.5), minv, maxv)
                local pct = (val - minv) / math.max(maxv - minv, 1)
                local ti = instant and TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out) or TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                ts:Create(fill, ti, { Size = UDim2.fromScale(pct, 1) }):Play()
                ts:Create(knob, ti, { Position = UDim2.fromScale(pct, 0.5) }):Play()
                sldv.Text = tostring(val)
                if sopts.Callback then
                    sopts.Callback(val)
                end
            end
            local function fromx(x)
                local ax = bar.AbsolutePosition.X
                local aw = bar.AbsoluteSize.X
                if aw <= 0 then return end
                local pct = math.clamp((x - ax) / aw, 0, 1)
                setv(minv + (maxv - minv) * pct)
            end
            knob.MouseEnter:Connect(function()
                ts:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(18, 18), BackgroundColor3 = Color3.fromRGB(255, 255, 255) }):Play()
            end)
            knob.MouseLeave:Connect(function()
                if not dragging then
                    ts:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(14, 14), BackgroundColor3 = Color3.fromRGB(235, 235, 235) }):Play()
                end
            end)
            bar.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    ts:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(18, 18), BackgroundColor3 = Color3.fromRGB(255, 255, 255) }):Play()
                    fromx(i.Position.X)
                end
            end)
            bar.InputEnded:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                    ts:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(14, 14), BackgroundColor3 = Color3.fromRGB(235, 235, 235) }):Play()
                end
            end)
            uis.InputChanged:Connect(function(i)
                if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                    fromx(i.Position.X)
                end
            end)
            uis.InputEnded:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                    ts:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(14, 14), BackgroundColor3 = Color3.fromRGB(235, 235, 235) }):Play()
                end
            end)

            setv(val)
            local api = {}
            function api:Set(v) setv(v) end
            function api:Get() return val end
            return api
        end

        return tab
    end


    return win
end
-- ----------------------------------------------------------- //
return Scarce
