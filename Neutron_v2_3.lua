local Neutron = {}
Neutron.__index = Neutron

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

Neutron.Theme = {
    Background = Color3.fromRGB(13, 13, 16),
    Secondary = Color3.fromRGB(22, 22, 27),
    Panel = Color3.fromRGB(29, 29, 35),
    Red = Color3.fromRGB(210, 25, 48),
    DarkRed = Color3.fromRGB(105, 12, 27),
    White = Color3.fromRGB(245, 245, 245),
    Gray = Color3.fromRGB(155, 155, 165)
}
Neutron.Assets = {
    ["بحيرة"] = "rbxassetid://10709790874",
    ["شاطئ"] = "rbxassetid://10709790960",
    ["قارب"] = "rbxassetid://10709791046",
    ["يخت"] = "rbxassetid://10709791132",
    ["زورق مطاطي"] = "rbxassetid://10709791218",
    ["سفينة شراعية"] = "rbxassetid://10709791304",
    ["طائرة"] = "rbxassetid://10709791390",
    ["مروحية"] = "rbxassetid://10709791476",
    ["طائرة هليكوبتر صغيرة"] = "rbxassetid://10709791562",
    ["طائرة ورقية"] = "rbxassetid://10709791648",
    ["منطاد"] = "rbxassetid://10709791734",
    ["طائرة نفاثة"] = "rbxassetid://10709791820",
    ["سيارة"] = "rbxassetid://10709791906",
    ["دراجة نارية"] = "rbxassetid://10709791992",
    ["دراجة هوائية"] = "rbxassetid://10709792078",
    ["سكوتر"] = "rbxassetid://10709792164",
    ["شاحنة"] = "rbxassetid://10709792250",
    ["شاحنة صغيرة"] = "rbxassetid://10709792336",
    ["حافلة"] = "rbxassetid://10709792422",
    ["قطار"] = "rbxassetid://10709792508",
    ["ترامواي"] = "rbxassetid://10709792594",
    ["دراجة كهربائية"] = "rbxassetid://10709792680",
    ["سكوتر كهربائي"] = "rbxassetid://10709792766",
    ["درّاجة جبلية"] = "rbxassetid://10709792852",
    ["قارب شراعي صغير"] = "rbxassetid://10709792938",
    ["مركبة فضائية"] = "rbxassetid://10709793024",
    ["روبوت"] = "rbxassetid://10709793110",
    ["روبوت صغير"] = "rbxassetid://10709793196",
    ["درون"] = "rbxassetid://10709793282",
    ["صاروخ"] = "rbxassetid://10709793368",
    ["قمر صناعي"] = "rbxassetid://10709793454",
    ["منظار"] = "rbxassetid://10709793540",
    ["تلسكوب"] = "rbxassetid://10709793626",
    ["مجهر"] = "rbxassetid://10709793712",
    ["مطرقة"] = "rbxassetid://10709793798",
    ["مفك براغي"] = "rbxassetid://10709793884",
    ["كماشة"] = "rbxassetid://10709793970",
    ["منشار"] = "rbxassetid://10709794056",
    ["مفتاح إنجليزي"] = "rbxassetid://10709794142",
    ["مفتاح ربط"] = "rbxassetid://10709794228",
    ["مفتاح براغي"] = "rbxassetid://10709794314",
    ["مقياس حرارة"] = "rbxassetid://10709794400",
    ["ميزان"] = "rbxassetid://10709794486",
    ["ساعة حائط"] = "rbxassetid://10709794572",
    ["ساعة رملية"] = "rbxassetid://10709794658",
    ["مصباح علوي"] = "rbxassetid://10709794744",
    ["قنديل"] = "rbxassetid://10709794830",
    ["فانوس"] = "rbxassetid://10709794916",
    ["بطارية صغيرة"] = "rbxassetid://10709795002",
    ["كابل كهرباء"] = "rbxassetid://10709795088",
    ["محول كهرباء"] = "rbxassetid://10709795174",
    ["لوحة مفاتيح موسيقية"] = "rbxassetid://10709795260",
    ["بيانو"] = "rbxassetid://10709795346",
    ["غيتار"] = "rbxassetid://10709795432",
    ["كمان"] = "rbxassetid://10709795518",
    ["تشيللو"] = "rbxassetid://10709795604",
    ["درامز"] = "rbxassetid://10709795690",
    ["طبلة صغيرة"] = "rbxassetid://10709795776",
    ["ناي"] = "rbxassetid://10709795862",
    ["فلوت"] = "rbxassetid://10709795948",
    ["ساكسفون"] = "rbxassetid://10709796034",
    ["ترومبيت"] = "rbxassetid://10709796120",
    ["هارمونيكا"] = "rbxassetid://10709796206",
    ["ميكروفون غنائي"] = "rbxassetid://10709796292",
    ["سماعة صغيرة"] = "rbxassetid://10709796378",
    ["سماعة كبيرة"] = "rbxassetid://10709796464",
    ["كاسيت"] = "rbxassetid://10709796550",
    ["راديو"] = "rbxassetid://10709796636",
    ["سماعات ستيريو"] = "rbxassetid://10709796722",
    ["مضخم صوت"] = "rbxassetid://10709796808",
    ["ميكسر صوت"] = "rbxassetid://10709796894",
    ["لوحة DJ"] = "rbxassetid://10709796980",
    ["أضواء مسرح"] = "rbxassetid://10709797066",
    ["ستارة مسرح"] = "rbxassetid://10709797152",
    ["منصة"] = "rbxassetid://10709797238",
    ["كرسي"] = "rbxassetid://10709797324",
    ["طاولة"] = "rbxassetid://10709797410",
    ["أريكة"] = "rbxassetid://10709797496",
    ["سرير"] = "rbxassetid://10709797582",
    ["خزانة"] = "rbxassetid://10709797668",
    ["رف كتب"] = "rbxassetid://10709797754",
    ["منضدة صغيرة"] = "rbxassetid://10709797840",
    ["ستارة"] = "rbxassetid://10709797926",
    ["سجادة"] = "rbxassetid://10709798012",
    ["وسادة"] = "rbxassetid://10709798098"
}

local T = Neutron.Theme

local TEXT = {
    ar = {
        welcome = "مرحبا",
        closeQuestion = "هل تريد إغلاق السكربت؟",
        yes = "نعم",
        no = "لا",
        ok = "حسناً",
        chooseImage = "اختر صورة",
        chooseImageTitle = "اختيار صورة",
        pressKey = "اضغط مفتاح...",
        information = "معلومات",
        tab = "تبويب",
        rights = "حقوق",
        playerInfo = "معلومات اللاعب",
        copyName = "نسخ اسم اللاعب",
        copied = "تم النسخ",
        theme = "اللون",
        red = "أحمر",
        black = "أسود",
        blue = "أزرق",
        purple = "بنفسجي",
        green = "أخضر",
        gold = "ذهبي"
    },
    en = {
        welcome = "Welcome",
        closeQuestion = "Do you want to close the script?",
        yes = "Yes",
        no = "No",
        ok = "OK",
        chooseImage = "Choose an image",
        chooseImageTitle = "Choose image",
        pressKey = "Press a key...",
        information = "Information",
        tab = "Tab",
        rights = "Rights",
        playerInfo = "Player information",
        copyName = "Copy player name",
        copied = "Copied",
        theme = "Theme",
        red = "Red",
        black = "Black",
        blue = "Blue",
        purple = "Purple",
        green = "Green",
        gold = "Gold"
    }
}

local DEFAULT_CORNER_RADIUS = 12

local function Create(className, props, parent)
    local object = Instance.new(className)
    for key, value in pairs(props or {}) do
        object[key] = value
    end

    if object:IsA("TextButton") or object:IsA("ImageButton") then
        object.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
        object.AutoButtonColor = true
    end
    if object:IsA("GuiObject") then
        object.BorderSizePixel = 0
        local corner = Instance.new("UICorner")
        corner.Name = "NeutronCorner"
        corner.CornerRadius = UDim.new(0, DEFAULT_CORNER_RADIUS)
        corner.Parent = object
    end

    object.Parent = parent
    return object
end

local function Corner(object, radius)
    local corner = object:FindFirstChild("NeutronCorner") or object:FindFirstChildOfClass("UICorner")
    if not corner then
        corner = Instance.new("UICorner")
        corner.Name = "NeutronCorner"
        corner.Parent = object
    end
    corner.CornerRadius = UDim.new(0, radius or DEFAULT_CORNER_RADIUS)
    return corner
end

local function AddStroke(object, color, thickness)
    Create("UIStroke", {
        Color = color or T.Red,
        Thickness = thickness or 1,
        Transparency = 0.05,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        LineJoinMode = Enum.LineJoinMode.Round
    }, object)
end

local function MakeLabel(parent, text, size, position, textSize, color)
    return Create("TextLabel", {
        Size = size,
        Position = position,
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or T.White,
        TextSize = textSize or 13,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

function Neutron:CreateWindow(config)
    config = config or {}

    local self = setmetatable({}, Neutron)
    self.Tabs = {}
    self.Minimized = false
    self.Closed = false
    self.Language = (config.Language == "en" and "en") or "ar"
    self.Text = function(key)
        return (TEXT[self.Language] and TEXT[self.Language][key]) or key
    end

    local gui = Create("ScreenGui", {
        Name = "NeutronLibrary",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }, Player:WaitForChild("PlayerGui"))
    self.Gui = gui

    local main = Create("Frame", {
        Name = "MainFrame",
        Size = UDim2.fromOffset(config.Width or 900, config.Height or 560),
        Position = UDim2.new(0.5, -(config.Width or 900)/2, 0.5, -(config.Height or 560)/2),
        BackgroundColor3 = T.Background,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 1
    }, gui)
    Corner(main, 22)
    AddStroke(main, T.Red, 1.5)
    self.Main = main
    local windowBackground = Create("ImageLabel", {
        Name = "WindowBackground",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        Image = config.BackgroundImage or "rbxassetid://92143852954748",
        ImageTransparency = config.BackgroundTransparency or 0,
        ScaleType = Enum.ScaleType.Crop,
        ZIndex = 1
    }, main)
    Corner(windowBackground, 22)
    self.Background = windowBackground

    local top = Create("Frame", {
        Name = "TopBar",
        Size = UDim2.new(1, 0, 0, 62),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.10,
        BorderSizePixel = 0,
        ZIndex = 2
    }, main)
    Corner(top, 20)

    local title = MakeLabel(top, config.Name or "NEUTRON HUB",
        UDim2.new(0, 310, 0, 28), UDim2.fromOffset(18, 7), 20, T.Red)
    title.Font = Enum.Font.GothamBlack
    MakeLabel(top, config.Subtitle or "Neutron Hub",
        UDim2.new(0, 310, 0, 17), UDim2.fromOffset(18, 35), 10, T.Gray)

    local dragHandle = Create("TextButton", {
        Name = "DragHandle",
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0.52, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Active = true,
        ZIndex = 3
    }, top)

    local minimize = Create("TextButton", {
        Name = "Minimize",
        Position = UDim2.new(1, -96, 0, 12),
        Size = UDim2.fromOffset(42, 36),
        BackgroundColor3 = T.Panel,
        Text = "-",
        TextColor3 = T.White,
        TextSize = 23,
        Font = Enum.Font.GothamBold,
        ZIndex = 4
    }, top)
    Corner(minimize, 7)

    local close = Create("TextButton", {
        Name = "Close",
        Position = UDim2.new(1, -45, 0, 15),
        Size = UDim2.fromOffset(30, 30),
        BackgroundColor3 = T.Red,
        Text = "X",
        TextColor3 = T.White,
        TextSize = 15,
        Font = Enum.Font.GothamBold,
        ZIndex = 4
    }, top)
    Corner(close, 7)

    local languageButton = Create("TextButton", {
        Name = "Language",
        Position = UDim2.new(1, -151, 0, 15),
        Size = UDim2.fromOffset(45, 30),
        BackgroundColor3 = Color3.fromRGB(10, 10, 12),
        Text = self.Language == "ar" and "AR" or "EN",
        TextColor3 = T.White,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        ZIndex = 4
    }, top)
    Corner(languageButton, 9)

    local themeButton = Create("TextButton", {
        Name = "Theme",
        Position = UDim2.new(1, -210, 0, 15),
        Size = UDim2.fromOffset(50, 30),
        BackgroundColor3 = Color3.fromRGB(10, 10, 12),
        Text = self.Text("theme"),
        TextColor3 = T.White,
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        ZIndex = 4
    }, top)
    Corner(themeButton, 15)

    local themeMenu
    local body = Create("Frame", {
        Name = "Body",
        Position = UDim2.fromOffset(0, 62),
        Size = UDim2.new(1, 0, 1, -62),
        BackgroundTransparency = 1,
        ZIndex = 2
    }, main)
    self.Body = body

    local sidebar = Create("ScrollingFrame", {
        Name = "Sidebar",
        Active = true,
        ScrollingEnabled = true,
        Position = UDim2.fromOffset(10, 10),
        Size = UDim2.new(0, config.SidebarWidth or 285, 1, -20),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.22,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = T.Red,
        CanvasSize = UDim2.new(),
        ZIndex = 3
    }, body)
    Corner(sidebar, 15)

    local tabLayout = Create("UIListLayout", {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, sidebar)
    Create("UIPadding", {
        PaddingTop = UDim.new(0, 10),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8)
    }, sidebar)

    tabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        sidebar.CanvasSize = UDim2.fromOffset(0, tabLayout.AbsoluteContentSize.Y + 20)
    end)

    local pages = Create("Frame", {
        Name = "Pages",
        Position = UDim2.new(0, (config.SidebarWidth or 285) + 20, 0, 10),
        Size = UDim2.new(1, -(config.SidebarWidth or 285) - 30, 1, -20),
        BackgroundColor3 = Color3.fromRGB(3, 5, 14),
        BackgroundTransparency = 0.16,
        BorderSizePixel = 0,
        ZIndex = 3
    }, body)
    Corner(pages, 15)

    self.Sidebar = sidebar
    self.Pages = pages
    local dragging = false
    local dragInput = nil
    local dragStart = nil
    local startPosition = nil

    local function beginDrag(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        dragging = true
        dragInput = input
        dragStart = input.Position
        startPosition = main.Position
    end

    local function finishDrag(input)
        if input == dragInput
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
            dragInput = nil
        end
    end

    dragHandle.InputBegan:Connect(beginDrag)
    title.InputBegan:Connect(beginDrag)
    top.InputBegan:Connect(beginDrag)

    UIS.InputChanged:Connect(function(input)
        if not dragging or not dragInput then return end
        local isMouseMove = input.UserInputType == Enum.UserInputType.MouseMovement
        local isTouchMove = input.UserInputType == Enum.UserInputType.Touch
            and dragInput.UserInputType == Enum.UserInputType.Touch
        if isMouseMove or isTouchMove then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(finishDrag)

    local Minimized, SaveSize, WaitClick = false, main.Size, false

    function self:SetLanguage(language)
        language = tostring(language or "ar"):lower()
        self.Language = (language == "en" or language == "english") and "en" or "ar"
        languageButton.Text = self.Language == "ar" and "AR" or "EN"
        return self.Language
    end

    languageButton.Activated:Connect(function()
        self:SetLanguage(self.Language == "ar" and "en" or "ar")
        themeButton.Text = self.Text("theme")
    end)

    local themes = {
        red = {Red = Color3.fromRGB(210, 25, 48), DarkRed = Color3.fromRGB(105, 12, 27), Background = Color3.fromRGB(8, 8, 11), Secondary = Color3.fromRGB(18, 18, 23), Panel = Color3.fromRGB(28, 28, 34)},
        black = {Red = Color3.fromRGB(105, 105, 115), DarkRed = Color3.fromRGB(42, 42, 48), Background = Color3.fromRGB(0, 0, 0), Secondary = Color3.fromRGB(10, 10, 12), Panel = Color3.fromRGB(20, 20, 23)},
        blue = {Red = Color3.fromRGB(35, 130, 235), DarkRed = Color3.fromRGB(18, 65, 125), Background = Color3.fromRGB(5, 10, 20), Secondary = Color3.fromRGB(12, 22, 38), Panel = Color3.fromRGB(22, 34, 52)},
        purple = {Red = Color3.fromRGB(155, 75, 220), DarkRed = Color3.fromRGB(75, 35, 115), Background = Color3.fromRGB(12, 7, 18), Secondary = Color3.fromRGB(24, 15, 34), Panel = Color3.fromRGB(38, 25, 50)},
        green = {Red = Color3.fromRGB(35, 175, 105), DarkRed = Color3.fromRGB(15, 85, 55), Background = Color3.fromRGB(5, 14, 10), Secondary = Color3.fromRGB(12, 25, 18), Panel = Color3.fromRGB(22, 38, 29)},
        gold = {Red = Color3.fromRGB(205, 155, 45), DarkRed = Color3.fromRGB(105, 75, 20), Background = Color3.fromRGB(14, 12, 7), Secondary = Color3.fromRGB(27, 23, 13), Panel = Color3.fromRGB(42, 35, 20)}
    }

    function self:SetTheme(themeName)
        themeName = tostring(themeName or "red"):lower()
        local palette = themes[themeName]
        if not palette then return false end
        local old = {}
        for key, value in pairs(T) do old[key] = value end
        for key, value in pairs(palette) do T[key] = value end
        for _, object in ipairs(main:GetDescendants()) do
            if object:IsA("GuiObject") then
                for key, oldColor in pairs(old) do
                    if typeof(oldColor) == "Color3" and object.BackgroundColor3 == oldColor then
                        object.BackgroundColor3 = T[key] or oldColor
                    end
                end
                if object:IsA("ScrollingFrame") then object.ScrollBarImageColor3 = T.Red end
            elseif object:IsA("UIStroke") and object.Color == old.Red then
                object.Color = T.Red
            end
        end
        main.BackgroundColor3 = T.Background
        self.ThemeName = themeName
        return true
    end

    themeButton.Activated:Connect(function()
        if themeMenu then
            themeMenu:Destroy()
            themeMenu = nil
            return
        end
        themeMenu = Create("Frame", {
            Name = "ThemeMenu",
            Position = UDim2.new(1, -215, 0, 49),
            Size = UDim2.fromOffset(150, 192),
            BackgroundColor3 = T.Secondary,
            BorderSizePixel = 0,
            ZIndex = 30
        }, top)
        Corner(themeMenu, 12)
        AddStroke(themeMenu, T.Red, 1)
        local menuLayout = Create("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, themeMenu)
        Create("UIPadding", {PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)}, themeMenu)
        local names = {"red", "black", "blue", "purple", "green", "gold"}
        for _, name in ipairs(names) do
            local choice = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, 26),
                BackgroundColor3 = Color3.fromRGB(10, 10, 12),
                Text = self.Text(name),
                TextColor3 = T.White,
                TextSize = 12,
                Font = Enum.Font.GothamBold,
                ZIndex = 31
            }, themeMenu)
            Corner(choice, 14)
            choice.Activated:Connect(function()
                self:SetTheme(name)
                themeMenu:Destroy()
                themeMenu = nil
            end)
        end
    end)

    function self:Dialog(dialogConfig)
        dialogConfig = dialogConfig or {}
        if main:FindFirstChild("NeutronDialog") then return end

        local overlay = Create("Frame", {
            Name = "NeutronDialog",
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 0.30,
            ZIndex = 20
        }, main)

        local panel = Create("Frame", {
            Size = UDim2.fromOffset(330, 165),
            Position = UDim2.new(0.5, -165, 0.5, -82),
            BackgroundColor3 = Color3.fromRGB(7, 7, 9),
            ZIndex = 21
        }, overlay)
        Corner(panel, 12)
        AddStroke(panel, T.Red, 2)

        local heading = Create("TextLabel", {
            Size = UDim2.new(1, -20, 0, 38),
            Position = UDim2.fromOffset(10, 5),
            BackgroundTransparency = 1,
            Text = tostring(dialogConfig.Title or "Neutron"),
            TextColor3 = T.Red,
            TextSize = 19,
            Font = Enum.Font.GothamBold,
            ZIndex = 22
        }, panel)

        Create("TextLabel", {
            Position = UDim2.fromOffset(12, 48),
            Size = UDim2.new(1, -24, 0, 38),
            BackgroundTransparency = 1,
            Text = tostring(dialogConfig.Text or ""),
            TextColor3 = T.White,
            TextSize = 14,
            Font = Enum.Font.Gotham,
            TextWrapped = true,
            ZIndex = 22
        }, panel)

        local options = dialogConfig.Options or {{self.Text("ok")}}
        local count = math.max(1, #options)
        local gap = 8
        local buttonWidth = math.floor((294 - gap * (count - 1)) / count)

        for index, option in ipairs(options) do
            local caption = option[1] or ("Option " .. index)
            local callback = option[2]
            local button = Create("TextButton", {
                Position = UDim2.fromOffset(18 + (index - 1) * (buttonWidth + gap), 109),
                Size = UDim2.fromOffset(buttonWidth, 40),
                BackgroundColor3 = Color3.fromRGB(10, 10, 12),
                Text = tostring(caption),
                TextColor3 = T.White,
                TextSize = 14,
                Font = Enum.Font.GothamBold,
                ZIndex = 22
            }, panel)
            Corner(button, 20)
            AddStroke(button, Color3.fromRGB(45, 45, 50), 1)

            button.Activated:Connect(function()
                overlay:Destroy()
                if typeof(callback) == "function" then
                    task.spawn(callback)
                end
            end)
        end

        return overlay
    end

    function self:CloseBtn()
        self:Dialog({
            Title = self.Text("welcome"),
            Text = self.Text("closeQuestion"),
            Options = {
                {self.Text("yes"), function()
                    self.Closed = true
                    gui:Destroy()
                end},
                {self.Text("no"), function() end}
            }
        })
    end

    function self:MinimizeBtn()
        if WaitClick or self.Closed then return end
        WaitClick = true
        Minimized = not Minimized
        self.Minimized = Minimized

        if Minimized then
            SaveSize = main.Size
            body.Visible = false
            main.Size = UDim2.new(0, config.Width or 900, 0, 62)
            minimize.Text = "+"
        else
            main.Size = SaveSize or UDim2.fromOffset(config.Width or 900, config.Height or 560)
            body.Visible = true
            minimize.Text = "-"
        end

        task.delay(0.18, function()
            WaitClick = false
        end)
    end

    minimize.Activated:Connect(function()
        self:MinimizeBtn()
    end)

    close.Activated:Connect(function()
        self:CloseBtn()
    end)

    local windowObject = self

    function self:CreateTab(name)
        local tabConfig = typeof(name) == "table" and name or {Name = name}
        local tabName = tostring(tabConfig.Name or self.Text("tab"))
        local tabIcon = tabConfig.Icon and (tostring(tabConfig.Icon) .. "  ") or ""
        local tab = {}
        local button = Create("TextButton", {
            Size = UDim2.new(1, 0, 0, 38),
            BackgroundColor3 = Color3.fromRGB(5, 5, 7),
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.new(1, 0, 0, 38),
            LayoutOrder = #self.Tabs + 1,
            Text = "  " .. tabIcon .. tabName,
            TextColor3 = T.Gray,
            TextSize = 13,
            Font = Enum.Font.GothamSemibold,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutoButtonColor = false,
            ZIndex = 4
        }, sidebar)
        Corner(button, 6)

        local page = Create("ScrollingFrame", {
            Size = UDim2.new(1, -10, 1, -10),
            Active = true,
            ScrollingEnabled = true,
            Position = UDim2.fromOffset(5, 5),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = T.Red,
            CanvasSize = UDim2.new(),
            Visible = false,
            ZIndex = 4
        }, pages)

        local layout = Create("UIListLayout", {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder
        }, page)
        Create("UIPadding", {
            PaddingTop = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8)
        }, page)

        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 20)
        end)

        local function addElement(height)
            local frame = Create("Frame", {
                Size = UDim2.new(1, -5, 0, height),
                BackgroundColor3 = T.Panel,
                BackgroundTransparency = 0.05,
                BorderSizePixel = 0,
                ZIndex = 5
            }, page)
            Corner(frame, 7)
            return frame
        end

        local function selectTab()
            for _, item in ipairs(self.Tabs) do
                item.Page.Visible = false
                TweenService:Create(item.Button, TweenInfo.new(0.15), {
                    BackgroundColor3 = Color3.fromRGB(5, 5, 7),
                    TextColor3 = T.Gray
                }):Play()
            end
            page.Visible = true
            TweenService:Create(button, TweenInfo.new(0.15), {
                BackgroundColor3 = Color3.fromRGB(8, 8, 10),
                TextColor3 = T.Red
            }):Play()
        end

        button.Activated:Connect(selectTab)

        local tabRecord = {
            Name = tabName,
            Button = button,
            Page = page,
            Select = selectTab
        }
        table.insert(self.Tabs, tabRecord)
        function tab:Select()
            selectTab()
        end

        function tab:SetVisible(visible)
            button.Visible = visible ~= false
            if visible == false and page.Visible then
                for _, item in ipairs(self.Tabs) do
                    if item ~= tabRecord and item.Button.Visible then
                        item.Select()
                        break
                    end
                end
            end
        end

        function tab:SetName(newName)
            tabName = tostring(newName)
            tabRecord.Name = tabName
            button.Text = "  " .. tabIcon .. tabName
        end

        function tab:SetIcon(newIcon)
            tabIcon = newIcon and (tostring(newIcon) .. "  ") or ""
            button.Text = "  " .. tabIcon .. tabName
        end

        if #self.Tabs == 1 then selectTab() end

        function tab:CreateSection(text)
            local frame = addElement(30)
            frame.BackgroundTransparency = 1
            local label = MakeLabel(frame, "  " .. text,
                UDim2.new(1, -5, 1, 0), UDim2.new(), 14, T.Red)
            label.Font = Enum.Font.GothamBold
        end

        function tab:CreateLabel(text)
            local frame = addElement(36)
            MakeLabel(frame, text, UDim2.new(1, -20, 1, 0),
                UDim2.fromOffset(10, 0), 13, T.White)
        end

        function tab:CreatePlayerCard(cfg)
            cfg = cfg or {}
            local targetPlayer = cfg.Player or Player
            local frame = addElement(104)
            local avatar = Create("ImageLabel", {
                Position = UDim2.fromOffset(10, 10),
                Size = UDim2.fromOffset(76, 76),
                BackgroundColor3 = T.Background,
                BorderSizePixel = 0,
                Image = "",
                ZIndex = 6
            }, frame)
            Corner(avatar, 38)
            local display = MakeLabel(frame, targetPlayer.DisplayName or targetPlayer.Name,
                UDim2.new(1, -110, 0, 24), UDim2.fromOffset(96, 12), 14, T.White)
            display.Font = Enum.Font.GothamBold
            MakeLabel(frame, "@" .. targetPlayer.Name,
                UDim2.new(1, -110, 0, 20), UDim2.fromOffset(96, 37), 11, T.Gray)
            local copy = Create("TextButton", {
                Position = UDim2.fromOffset(96, 62),
                Size = UDim2.new(1, -108, 0, 28),
                BackgroundColor3 = Color3.fromRGB(10, 10, 12),
                Text = windowObject.Text("copyName"),
                TextColor3 = T.White,
                TextSize = 11,
                Font = Enum.Font.GothamBold,
                ZIndex = 7
            }, frame)
            Corner(copy, 14)
            task.spawn(function()
                local ok, image = pcall(function()
                    local content = Players:GetUserThumbnailAsync(targetPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
                    return content
                end)
                if ok then avatar.Image = image end
            end)
            copy.Activated:Connect(function()
                local clipboard = setclipboard or toclipboard
                if typeof(clipboard) == "function" then
                    pcall(clipboard, targetPlayer.Name)
                    copy.Text = windowObject.Text("copied")
                    task.delay(1.2, function()
                        if copy.Parent then copy.Text = windowObject.Text("copyName") end
                    end)
                elseif cfg.Callback then
                    cfg.Callback(targetPlayer.Name)
                end
            end)
            return frame
        end

        function tab:CreateButton(cfg)
            cfg = cfg or {}
            local frame = addElement(43)
            local btn = Create("TextButton", {
                Position = UDim2.fromOffset(5, 4),
                Size = UDim2.new(1, -10, 1, -8),
                BackgroundColor3 = T.Red,
                Text = cfg.Name or "Button",
                TextColor3 = T.White,
                TextSize = 13,
                Font = Enum.Font.GothamBold,
                ZIndex = 6
            }, frame)
            Corner(btn, 6)
            btn.Activated:Connect(function()
                if cfg.Callback then task.spawn(cfg.Callback) end
            end)
            return btn
        end

        function tab:CreateToggle(cfg)
            cfg = cfg or {}
            local frame = addElement(43)
            local state = cfg.CurrentValue == true
            MakeLabel(frame, cfg.Name or "Toggle",
                UDim2.new(1, -65, 1, 0), UDim2.fromOffset(10, 0), 13)

            local toggle = Create("TextButton", {
                Position = UDim2.new(1, -48, 0.5, -11),
                Size = UDim2.fromOffset(38, 22),
                BackgroundColor3 = state and T.Red or T.Background,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 6
            }, frame)
            Corner(toggle, 20)

            local dot = Create("Frame", {
                Position = state and UDim2.fromOffset(19, 3) or UDim2.fromOffset(3, 3),
                Size = UDim2.fromOffset(16, 16),
                BackgroundColor3 = T.White,
                ZIndex = 7
            }, toggle)
            Corner(dot, 20)

            local function set(value, callCallback)
                state = value == true
                toggle.BackgroundColor3 = state and T.Red or T.Background
                dot.Position = state and UDim2.fromOffset(19, 3) or UDim2.fromOffset(3, 3)
                if callCallback and cfg.Callback then task.spawn(cfg.Callback, state) end
            end

            toggle.Activated:Connect(function() set(not state, true) end)
            return {Set = function(_, value) set(value, true) end, Get = function() return state end}
        end

        function tab:CreateTextbox(cfg)
            cfg = cfg or {}
            local frame = addElement(58)
            MakeLabel(frame, cfg.Name or "Textbox",
                UDim2.new(1, -20, 0, 22), UDim2.fromOffset(10, 2), 12)
            local input = Create("TextBox", {
                Position = UDim2.fromOffset(8, 27),
                Size = UDim2.new(1, -16, 0, 25),
                BackgroundColor3 = T.Background,
                Text = cfg.CurrentValue or "",
                PlaceholderText = cfg.Placeholder or "اكتب هنا...",
                TextColor3 = T.White,
                PlaceholderColor3 = T.Gray,
                TextSize = 12,
                Font = Enum.Font.Gotham,
                ClearTextOnFocus = false,
                ZIndex = 6
            }, frame)
            Corner(input, 5)
            input.FocusLost:Connect(function()
                if cfg.Callback then cfg.Callback(input.Text) end
            end)
            return input
        end

        function tab:CreateDropdown(cfg)
            cfg = cfg or {}
            local options = cfg.Options or {}
            local frame = addElement(43)
            frame.ClipsDescendants = false
            local selected = cfg.CurrentOption or options[1] or "اختر"
            local button = Create("TextButton", {
                Position = UDim2.fromOffset(5, 4),
                Size = UDim2.new(1, -10, 1, -8),
                BackgroundColor3 = T.Background,
                Text = (cfg.Name or "Dropdown") .. " : " .. tostring(selected) .. "  ▼",
                TextColor3 = T.White,
                TextSize = 12,
                Font = Enum.Font.Gotham,
                ZIndex = 8
            }, frame)
            Corner(button, 6)

            local menu
            button.Activated:Connect(function()
                if menu then menu:Destroy(); menu = nil; return end
                menu = Create("ScrollingFrame", {
                    Position = UDim2.new(0, 0, 1, 3),
                    Size = UDim2.new(1, 0, 0, math.min(#options * 32, 150)),
                    BackgroundColor3 = T.Secondary,
                    BorderSizePixel = 0,
                    ScrollBarThickness = 3,
                    CanvasSize = UDim2.fromOffset(0, #options * 32),
                    ZIndex = 20
                }, frame)
                Corner(menu, 6)
                AddStroke(menu, T.Red)
                local list = Create("UIListLayout", {Padding = UDim.new(0, 2)}, menu)
                for _, option in ipairs(options) do
                    local choice = Create("TextButton", {
                        Size = UDim2.new(1, -6, 0, 30),
                        BackgroundColor3 = T.Panel,
                        Text = tostring(option),
                        TextColor3 = T.White,
                        TextSize = 12,
                        Font = Enum.Font.Gotham,
                        ZIndex = 21
                    }, menu)
                    choice.Activated:Connect(function()
                        selected = option
                        button.Text = (cfg.Name or "Dropdown") .. " : " .. tostring(option) .. "  ▼"
                        menu:Destroy()
                        menu = nil
                        if cfg.Callback then cfg.Callback(option) end
                    end)
                end
            end)
        end

        function tab:CreateSlider(cfg)
            cfg = cfg or {}
            local frame = addElement(65)
            local min = cfg.Range and cfg.Range[1] or 0
            local max = cfg.Range and cfg.Range[2] or 100
            if max <= min then max = min + 1 end
            local value = math.clamp(cfg.CurrentValue or min, min, max)

            local label = MakeLabel(frame, (cfg.Name or "Slider") .. " : " .. value,
                UDim2.new(1, -20, 0, 22), UDim2.fromOffset(10, 3), 12)

            local bar = Create("Frame", {
                Position = UDim2.fromOffset(10, 39),
                Size = UDim2.new(1, -20, 0, 8),
                BackgroundColor3 = T.Background,
                ZIndex = 6
            }, frame)
            Corner(bar, 8)

            local fill = Create("Frame", {
                Size = UDim2.new((value - min) / (max - min), 0, 1, 0),
                BackgroundColor3 = T.Red,
                ZIndex = 7
            }, bar)
            Corner(fill, 8)

            local hit = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, 25),
                Position = UDim2.new(0, 0, 0.5, -12),
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 8
            }, bar)

            local sliding = false
            local function update(input)
                local ratio = math.clamp(
                    (input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X,
                    0, 1
                )
                value = math.floor(min + (max - min) * ratio)
                fill.Size = UDim2.new(ratio, 0, 1, 0)
                label.Text = (cfg.Name or "Slider") .. " : " .. value
                if cfg.Callback then cfg.Callback(value) end
            end

            hit.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                    sliding = true
                    update(input)
                end
            end)
            UIS.InputChanged:Connect(function(input)
                if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch) then update(input) end
            end)
            UIS.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then sliding = false end
            end)
            return {Get = function() return value end}
        end
        function tab:CreateColorPicker(cfg)
            cfg = cfg or {}
            local frame = addElement(48)
            local chosen = cfg.CurrentColor or T.Red
            local label = MakeLabel(frame, cfg.Name or "Color",
                UDim2.new(1, -90, 1, 0), UDim2.fromOffset(10, 0), 13)
            local preview = Create("TextButton", {
                Position = UDim2.new(1, -66, 0.5, -14),
                Size = UDim2.fromOffset(54, 28),
                BackgroundColor3 = chosen,
                Text = "",
                ZIndex = 7
            }, frame)
            Corner(preview, 6)
            local palette = {
                Color3.fromRGB(220, 35, 55), Color3.fromRGB(35, 125, 235),
                Color3.fromRGB(155, 75, 220), Color3.fromRGB(35, 175, 105),
                Color3.fromRGB(235, 185, 45), Color3.fromRGB(245, 245, 245),
                Color3.fromRGB(15, 15, 18), Color3.fromRGB(110, 110, 120),
                Color3.fromRGB(235, 115, 45), Color3.fromRGB(30, 190, 190)
            }
            local popup
            preview.Activated:Connect(function()
                if popup then popup:Destroy(); popup = nil; return end
                popup = Create("Frame", {
                    Position = UDim2.new(1, -190, 1, 4),
                    Size = UDim2.fromOffset(180, 82),
                    BackgroundColor3 = Color3.fromRGB(5, 5, 7),
                    BorderSizePixel = 0,
                    ZIndex = 30,
                    Active = true
                }, frame)
                Corner(popup, 8)
                AddStroke(popup, T.Red, 1)
                Create("UIGridLayout", {
                    CellSize = UDim2.fromOffset(29, 29),
                    CellPadding = UDim2.fromOffset(5, 5)
                }, popup)
                for _, color in ipairs(palette) do
                    local swatch = Create("TextButton", {
                        BackgroundColor3 = color,
                        Text = "",
                        ZIndex = 31
                    }, popup)
                    Corner(swatch, 5)
                    swatch.Activated:Connect(function()
                        chosen = color
                        preview.BackgroundColor3 = color
                        if popup then popup:Destroy(); popup = nil end
                        if cfg.Callback then cfg.Callback(color) end
                    end)
                end
            end)
            return {
                Get = function() return chosen end,
                Set = function(_, color)
                    if typeof(color) == "Color3" then
                        chosen = color
                        preview.BackgroundColor3 = color
                        if cfg.Callback then cfg.Callback(color) end
                    end
                end
            }
        end

        function tab:CreateCodeEditor(cfg)
            cfg = cfg or {}
            local languages = {"Lua", "Python", "C++"}
            local selectedLanguage = cfg.Language or "Lua"
            local frame = addElement(cfg.Height or 260)
            local languageButton = Create("TextButton", {
                Position = UDim2.fromOffset(8, 7),
                Size = UDim2.fromOffset(115, 28),
                BackgroundColor3 = T.Background,
                Text = selectedLanguage .. "  ▼",
                TextColor3 = T.White,
                TextSize = 12,
                Font = Enum.Font.GothamBold,
                ZIndex = 7
            }, frame)
            Corner(languageButton, 5)
            local editor = Create("TextBox", {
                Position = UDim2.fromOffset(8, 42),
                Size = UDim2.new(1, -16, 1, -50),
                BackgroundColor3 = T.Background,
                Text = cfg.Code or "",
                PlaceholderText = cfg.Placeholder or "-- اكتب الكود هنا",
                TextColor3 = T.White,
                PlaceholderColor3 = T.Gray,
                TextSize = 12,
                Font = Enum.Font.Code,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextWrapped = false,
                MultiLine = true,
                ClearTextOnFocus = false,
                ZIndex = 7
            }, frame)
            Corner(editor, 6)
            local menu
            languageButton.Activated:Connect(function()
                if menu then menu:Destroy(); menu = nil; return end
                menu = Create("Frame", {
                    Position = UDim2.fromOffset(8, 37),
                    Size = UDim2.fromOffset(115, 100),
                    BackgroundColor3 = T.Secondary,
                    ZIndex = 25
                }, frame)
                Corner(menu, 6)
                for index, language in ipairs(languages) do
                    local option = Create("TextButton", {
                        Position = UDim2.fromOffset(4, 4 + (index - 1) * 31),
                        Size = UDim2.new(1, -8, 0, 28),
                        BackgroundColor3 = T.Panel,
                        Text = language,
                        TextColor3 = T.White,
                        TextSize = 12,
                        ZIndex = 26
                    }, menu)
                    option.Activated:Connect(function()
                        selectedLanguage = language
                        languageButton.Text = language .. "  ▼"
                        menu:Destroy()
                        menu = nil
                        if cfg.LanguageChanged then cfg.LanguageChanged(language) end
                    end)
                end
            end)
            editor.FocusLost:Connect(function(enterPressed)
                if cfg.Callback then cfg.Callback(editor.Text, selectedLanguage, enterPressed) end
            end)
            return {
                GetCode = function() return editor.Text end,
                SetCode = function(_, code) editor.Text = tostring(code or "") end,
                GetLanguage = function() return selectedLanguage end,
                SetLanguage = function(_, language)
                    for _, item in ipairs(languages) do
                        if item == language then
                            selectedLanguage = language
                            languageButton.Text = language .. "  ▼"
                            return true
                        end
                    end
                    return false
                end,
                Editor = editor
            }
        end

        function tab:CreateImageDropdown(cfg)
            cfg = cfg or {}
            local assets = cfg.Assets or Neutron.Assets
            local names = {}
            for name in pairs(assets) do table.insert(names, name) end
            table.sort(names)

            local frame = addElement(48)
            local selected = cfg.CurrentOption or self.Text("chooseImage")
            local open = false

            local button = Create("TextButton", {
                Position = UDim2.fromOffset(5, 5),
                Size = UDim2.new(1, -10, 1, -10),
                BackgroundColor3 = T.Background,
                Text = (cfg.Name or self.Text("chooseImageTitle")) .. " : " .. selected .. "  ▼",
                TextColor3 = T.White,
                TextSize = 12,
                Font = Enum.Font.Gotham,
                ZIndex = 8
            }, frame)
            Corner(button, 6)

            local popup
            button.Activated:Connect(function()
                open = not open
                if popup then popup:Destroy(); popup = nil end
                if not open then return end

                popup = Create("ScrollingFrame", {
                    Position = UDim2.new(0, 0, 1, 3),
                    Size = UDim2.new(1, 0, 0, 190),
                    BackgroundColor3 = T.Secondary,
                    BorderSizePixel = 0,
                    ScrollBarThickness = 4,
                    ScrollBarImageColor3 = T.Red,
                    CanvasSize = UDim2.fromOffset(0, math.ceil(#names / 3) * 82),
                    ZIndex = 30
                }, frame)
                Corner(popup, 7)
                AddStroke(popup, T.Red)

                local grid = Create("UIGridLayout", {
                    CellSize = UDim2.new(0, 100, 0, 76),
                    CellPadding = UDim2.fromOffset(5, 5),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }, popup)

                for _, name in ipairs(names) do
                    local card = Create("TextButton", {
                        BackgroundColor3 = T.Panel,
                        Text = "",
                        ZIndex = 31
                    }, popup)
                    Corner(card, 5)

                    Create("ImageLabel", {
                        Size = UDim2.new(1, -8, 0, 45),
                        Position = UDim2.fromOffset(4, 3),
                        BackgroundTransparency = 1,
                        Image = assets[name],
                        ScaleType = Enum.ScaleType.Fit,
                        ZIndex = 32
                    }, card)

                    local caption = Create("TextLabel", {
                        Position = UDim2.new(0, 2, 1, -24),
                        Size = UDim2.new(1, -4, 0, 20),
                        BackgroundTransparency = 1,
                        Text = name,
                        TextColor3 = T.White,
                        TextSize = 10,
                        Font = Enum.Font.Gotham,
                        ZIndex = 32
                    }, card)

                    card.Activated:Connect(function()
                        selected = name
                        button.Text = (cfg.Name or self.Text("chooseImageTitle")) .. " : " .. name .. "  ▼"
                        open = false
                        popup:Destroy()
                        popup = nil
                        if cfg.Callback then cfg.Callback(name, assets[name]) end
                    end)
                end
            end)

            return {
                Get = function() return selected end,
                Set = function(_, name)
                    if assets[name] then
                        selected = name
                        button.Text = (cfg.Name or self.Text("chooseImageTitle")) .. " : " .. name .. "  ▼"
                    end
                end
            }
        end
        tab.CreateParagraph = function(selfTab, cfg)
            cfg = cfg or {}
            local frame = addElement(cfg.Height or 76)
            local title = MakeLabel(frame, cfg.Title or self.Text("information"),
                UDim2.new(1, -20, 0, 22), UDim2.fromOffset(10, 5), 13, T.Red)
            title.Font = Enum.Font.GothamBold
            local content = Create("TextLabel", {
                Position = UDim2.fromOffset(10, 29),
                Size = UDim2.new(1, -20, 1, -34),
                BackgroundTransparency = 1,
                Text = cfg.Content or "",
                TextColor3 = T.Gray,
                TextSize = 12,
                TextWrapped = true,
                TextYAlignment = Enum.TextYAlignment.Top,
                Font = Enum.Font.Gotham,
                ZIndex = 6
            }, frame)
            return {Set = function(_, value) content.Text = tostring(value) end}
        end

        tab.CreateImage = function(selfTab, cfg)
            cfg = cfg or {}
            local frame = addElement(cfg.Height or 145)
            local image = Create("ImageLabel", {
                Position = UDim2.fromOffset(5, 5),
                Size = UDim2.new(1, -10, 1, -10),
                BackgroundTransparency = 1,
                Image = cfg.Image or "",
                ScaleType = cfg.ScaleType or Enum.ScaleType.Fit,
                ZIndex = 6
            }, frame)
            Corner(image, 6)
            return image
        end

        tab.CreateKeybind = function(selfTab, cfg)
            cfg = cfg or {}
            local frame = addElement(43)
            MakeLabel(frame, cfg.Name or "Keybind",
                UDim2.new(1, -115, 1, 0), UDim2.fromOffset(10, 0), 13)
            local currentKey = cfg.CurrentKey or Enum.KeyCode.RightShift
            local listening = false
            local keyButton = Create("TextButton", {
                Position = UDim2.new(1, -105, 0.5, -14),
                Size = UDim2.fromOffset(95, 28),
                BackgroundColor3 = T.Background,
                Text = currentKey.Name,
                TextColor3 = T.White,
                TextSize = 11,
                Font = Enum.Font.Gotham,
                ZIndex = 6
            }, frame)
            Corner(keyButton, 5)
            keyButton.Activated:Connect(function()
                listening = true
                keyButton.Text = self.Text("pressKey")
            end)
            local connection
            connection = UIS.InputBegan:Connect(function(input, processed)
                if processed then return end
                if listening and input.UserInputType == Enum.UserInputType.Keyboard then
                    currentKey = input.KeyCode
                    keyButton.Text = currentKey.Name
                    listening = false
                    if cfg.Changed then cfg.Changed(currentKey) end
                elseif not listening and input.KeyCode == currentKey then
                    if cfg.Callback then cfg.Callback(currentKey) end
                end
            end)
            return {
                Get = function() return currentKey end,
                Set = function(_, key)
                    currentKey = key
                    keyButton.Text = key.Name
                end,
                Disconnect = function() connection:Disconnect() end
            }
        end

        return tab
    end

    function self:SelectTab(tabName)
        for _, item in ipairs(self.Tabs) do
            if item.Name == tabName then
                item.Select()
                return true
            end
        end
        return false
    end

    function self:GetTabs()
        local names = {}
        for _, item in ipairs(self.Tabs) do
            table.insert(names, item.Name)
        end
        return names
    end

    if config.ShowRightsTab ~= false then
        local rights = self:CreateTab({Name = self.Text("rights"), Icon = "©"})
        rights:CreateSection(self.Text("playerInfo"))
        rights:CreatePlayerCard()
        rights:CreateLabel("NEUTRON HUB")
        rights:CreateLabel("© Neutron Team")
    end

    return self
end

return Neutron
