--[[
    MM2 INSPIRED UI
    By Mr.X
    Original UI only
    ----------------
    Loading screen
    Player profile
    Avatar
    TikTok: @dxnverous
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--------------------------------------------------
-- SETTINGS
--------------------------------------------------

local UI_NAME = "MM2 by Mr.X"
local TIKTOK = "@dxnverous"

--------------------------------------------------
-- REMOVE OLD UI
--------------------------------------------------

local Old = PlayerGui:FindFirstChild("MrX_MM2_UI")

if Old then
    Old:Destroy()
end

--------------------------------------------------
-- MAIN GUI
--------------------------------------------------

local Gui = Instance.new("ScreenGui")
Gui.Name = "MrX_MM2_UI"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.Parent = PlayerGui

--------------------------------------------------
-- BACKGROUND
--------------------------------------------------

local Background = Instance.new("Frame")
Background.Size = UDim2.fromScale(1, 1)
Background.BackgroundColor3 = Color3.fromRGB(7, 6, 14)
Background.BorderSizePixel = 0
Background.Parent = Gui

--------------------------------------------------
-- LOADING SCREEN
--------------------------------------------------

local Loading = Instance.new("Frame")
Loading.Size = UDim2.fromScale(1, 1)
Loading.BackgroundColor3 = Color3.fromRGB(7, 6, 14)
Loading.BorderSizePixel = 0
Loading.ZIndex = 20
Loading.Parent = Gui

local LoadingTitle = Instance.new("TextLabel")
LoadingTitle.Size = UDim2.new(1, -40, 0, 60)
LoadingTitle.Position = UDim2.new(0, 20, 0.30, 0)
LoadingTitle.BackgroundTransparency = 1
LoadingTitle.Text = UI_NAME
LoadingTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadingTitle.TextSize = 32
LoadingTitle.Font = Enum.Font.GothamBold
LoadingTitle.ZIndex = 21
LoadingTitle.Parent = Loading

local LoadingSub = Instance.new("TextLabel")
LoadingSub.Size = UDim2.new(1, -40, 0, 30)
LoadingSub.Position = UDim2.new(0, 20, 0.40, 0)
LoadingSub.BackgroundTransparency = 1
LoadingSub.Text = "Preparing your dashboard..."
LoadingSub.TextColor3 = Color3.fromRGB(150, 145, 175)
LoadingSub.TextSize = 14
LoadingSub.Font = Enum.Font.Gotham
LoadingSub.ZIndex = 21
LoadingSub.Parent = Loading

--------------------------------------------------
-- PROGRESS BAR
--------------------------------------------------

local ProgressBack = Instance.new("Frame")
ProgressBack.Size = UDim2.new(0, 300, 0, 7)
ProgressBack.Position = UDim2.new(0.5, -150, 0.50, 0)
ProgressBack.BackgroundColor3 = Color3.fromRGB(28, 24, 43)
ProgressBack.BorderSizePixel = 0
ProgressBack.ZIndex = 21
ProgressBack.Parent = Loading

local ProgressCorner = Instance.new("UICorner")
ProgressCorner.CornerRadius = UDim.new(1, 0)
ProgressCorner.Parent = ProgressBack

local Progress = Instance.new("Frame")
Progress.Size = UDim2.new(0, 0, 1, 0)
Progress.BackgroundColor3 = Color3.fromRGB(145, 80, 255)
Progress.BorderSizePixel = 0
Progress.ZIndex = 22
Progress.Parent = ProgressBack

local ProgressGradient = Instance.new("UIGradient")
ProgressGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 150, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 70, 255))
})
ProgressGradient.Parent = Progress

local Percent = Instance.new("TextLabel")
Percent.Size = UDim2.new(1, 0, 0, 25)
Percent.Position = UDim2.new(0, 0, 0.53, 0)
Percent.BackgroundTransparency = 1
Percent.Text = "0%"
Percent.TextColor3 = Color3.fromRGB(170, 165, 190)
Percent.TextSize = 12
Percent.Font = Enum.Font.GothamBold
Percent.ZIndex = 21
Percent.Parent = Loading

--------------------------------------------------
-- TIKTOK PROMO
--------------------------------------------------

local TikTokBox = Instance.new("Frame")
TikTokBox.Size = UDim2.new(0, 320, 0, 75)
TikTokBox.Position = UDim2.new(0.5, -160, 0.64, 0)
TikTokBox.BackgroundColor3 = Color3.fromRGB(18, 15, 28)
TikTokBox.BorderSizePixel = 0
TikTokBox.ZIndex = 21
TikTokBox.Parent = Loading

local TikTokCorner = Instance.new("UICorner")
TikTokCorner.CornerRadius = UDim.new(0, 14)
TikTokCorner.Parent = TikTokBox

local TikTokStroke = Instance.new("UIStroke")
TikTokStroke.Color = Color3.fromRGB(70, 55, 100)
TikTokStroke.Thickness = 1
TikTokStroke.Parent = TikTokBox

local TikTokIcon = Instance.new("TextLabel")
TikTokIcon.Size = UDim2.new(0, 50, 1, 0)
TikTokIcon.Position = UDim2.new(0, 10, 0, 0)
TikTokIcon.BackgroundTransparency = 1
TikTokIcon.Text = "♪"
TikTokIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
TikTokIcon.TextSize = 30
TikTokIcon.Font = Enum.Font.GothamBold
TikTokIcon.ZIndex = 22
TikTokIcon.Parent = TikTokBox

local TikTokText = Instance.new("TextLabel")
TikTokText.Size = UDim2.new(1, -125, 0, 25)
TikTokText.Position = UDim2.new(0, 60, 0, 12)
TikTokText.BackgroundTransparency = 1
TikTokText.Text = "Follow me on TikTok"
TikTokText.TextColor3 = Color3.fromRGB(230, 225, 240)
TikTokText.TextSize = 12
TikTokText.Font = Enum.Font.GothamBold
TikTokText.TextXAlignment = Enum.TextXAlignment.Left
TikTokText.ZIndex = 22
TikTokText.Parent = TikTokBox

local TikTokName = Instance.new("TextLabel")
TikTokName.Size = UDim2.new(1, -125, 0, 22)
TikTokName.Position = UDim2.new(0, 60, 0, 35)
TikTokName.BackgroundTransparency = 1
TikTokName.Text = TIKTOK
TikTokName.TextColor3 = Color3.fromRGB(170, 100, 255)
TikTokName.TextSize = 12
TikTokName.Font = Enum.Font.GothamBold
TikTokName.TextXAlignment = Enum.TextXAlignment.Left
TikTokName.ZIndex = 22
TikTokName.Parent = TikTokBox

local FollowButton = Instance.new("TextButton")
FollowButton.Size = UDim2.new(0, 80, 0, 34)
FollowButton.Position = UDim2.new(1, -90, 0.5, -17)
FollowButton.BackgroundColor3 = Color3.fromRGB(145, 65, 220)
FollowButton.BorderSizePixel = 0
FollowButton.Text = "FOLLOW"
FollowButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FollowButton.TextSize = 10
FollowButton.Font = Enum.Font.GothamBold
FollowButton.ZIndex = 22
FollowButton.Parent = TikTokBox

local FollowCorner = Instance.new("UICorner")
FollowCorner.CornerRadius = UDim.new(0, 8)
FollowCorner.Parent = FollowButton

FollowButton.MouseButton1Click:Connect(function()

    -- Roblox may restrict opening external links depending
    -- on the environment and experience settings.
    TikTokName.Text = "@" .. string.gsub(TIKTOK, "@", "")
    FollowButton.Text = "THANKS!"

end)

--------------------------------------------------
-- MAIN DASHBOARD
--------------------------------------------------

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 440, 0, 500)
Main.Position = UDim2.new(0.5, -220, 0.5, -250)
Main.BackgroundColor3 = Color3.fromRGB(12, 10, 21)
Main.BorderSizePixel = 0
Main.Visible = false
Main.Parent = Background

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 18)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(65, 45, 95)
MainStroke.Thickness = 1
MainStroke.Parent = Main

--------------------------------------------------
-- HEADER
--------------------------------------------------

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 70)
Header.BackgroundTransparency = 1
Header.Parent = Main

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(1, -30, 0, 35)
Logo.Position = UDim2.new(0, 15, 0, 10)
Logo.BackgroundTransparency = 1
Logo.Text = "🔪 " .. UI_NAME
Logo.TextColor3 = Color3.fromRGB(255, 255, 255)
Logo.TextSize = 21
Logo.Font = Enum.Font.GothamBold
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.Parent = Header

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -30, 0, 20)
Status.Position = UDim2.new(0, 15, 0, 42)
Status.BackgroundTransparency = 1
Status.Text = "● ONLINE  •  LOCAL UI"
Status.TextColor3 = Color3.fromRGB(90, 220, 150)
Status.TextSize = 9
Status.Font = Enum.Font.GothamBold
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Header

--------------------------------------------------
-- PROFILE
--------------------------------------------------

local Profile = Instance.new("Frame")
Profile.Size = UDim2.new(1, -30, 0, 90)
Profile.Position = UDim2.new(0, 15, 0, 78)
Profile.BackgroundColor3 = Color3.fromRGB(20, 16, 31)
Profile.BorderSizePixel = 0
Profile.Parent = Main

local ProfileCorner = Instance.new("UICorner")
ProfileCorner.CornerRadius = UDim.new(0, 13)
ProfileCorner.Parent = Profile

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.new(0, 65, 0, 65)
Avatar.Position = UDim2.new(0, 12, 0.5, -32)
Avatar.BackgroundColor3 = Color3.fromRGB(35, 28, 50)
Avatar.BorderSizePixel = 0
Avatar.Parent = Profile

local AvatarCorner = Instance.new("UICorner")
AvatarCorner.CornerRadius = UDim.new(1, 0)
AvatarCorner.Parent = Avatar

local AvatarImage = Players:GetUserThumbnailAsync(
    Player.UserId,
    Enum.ThumbnailType.HeadShot,
    Enum.ThumbnailSize.Size150x150
)

Avatar.Image = AvatarImage

local DisplayName = Instance.new("TextLabel")
DisplayName.Size = UDim2.new(1, -100, 0, 25)
DisplayName.Position = UDim2.new(0, 90, 0, 18)
DisplayName.BackgroundTransparency = 1
DisplayName.Text = Player.DisplayName
DisplayName.TextColor3 = Color3.fromRGB(255, 255, 255)
DisplayName.TextSize = 16
DisplayName.Font = Enum.Font.GothamBold
DisplayName.TextXAlignment = Enum.TextXAlignment.Left
DisplayName.Parent = Profile

local Username = Instance.new("TextLabel")
Username.Size = UDim2.new(1, -100, 0, 20)
Username.Position = UDim2.new(0, 90, 0, 43)
Username.BackgroundTransparency = 1
Username.Text = "@" .. Player.Name
Username.TextColor3 = Color3.fromRGB(145, 135, 165)
Username.TextSize = 11
Username.Font = Enum.Font.Gotham
Username.TextXAlignment = Enum.TextXAlignment.Left
Username.Parent = Profile

--------------------------------------------------
-- BUTTONS
--------------------------------------------------

local Buttons = Instance.new("Frame")
Buttons.Size = UDim2.new(1, -30, 0, 190)
Buttons.Position = UDim2.new(0, 15, 0, 185)
Buttons.BackgroundTransparency = 1
Buttons.Parent = Main

local Layout = Instance.new("UIGridLayout")
Layout.CellSize = UDim2.new(0, 195, 0, 55)
Layout.CellPadding = UDim2.new(0, 10, 0, 10)
Layout.Parent = Buttons

local function CreateButton(text, emoji)

    local Button = Instance.new("TextButton")

    Button.BackgroundColor3 = Color3.fromRGB(22, 18, 35)
    Button.BorderSizePixel = 0
    Button.Text = emoji .. "  " .. text
    Button.TextColor3 = Color3.fromRGB(235, 230, 245)
    Button.TextSize = 12
    Button.Font = Enum.Font.GothamBold
    Button.Parent = Buttons

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 11)
    Corner.Parent = Button

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(55, 42, 75)
    Stroke.Thickness = 1
    Stroke.Parent = Button

    Button.MouseEnter:Connect(function()

        TweenService:Create(
            Button,
            TweenInfo.new(0.15),
            {
                BackgroundColor3 =
                    Color3.fromRGB(40, 27, 60)
            }
        ):Play()

    end)

    Button.MouseLeave:Connect(function()

        TweenService:Create(
            Button,
            TweenInfo.new(0.15),
            {
                BackgroundColor3 =
                    Color3.fromRGB(22, 18, 35)
            }
        ):Play()

    end)

    return Button

end

local InventoryButton =
    CreateButton("Inventory", "🎒")

local ProfileButton =
    CreateButton("Profile", "👤")

local SettingsButton =
    CreateButton("Settings", "⚙️")

local InfoButton =
    CreateButton("About", "✨")

--------------------------------------------------
-- FOOTER
--------------------------------------------------

local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, -30, 0, 35)
Footer.Position = UDim2.new(0, 15, 1, -45)
Footer.BackgroundTransparency = 1
Footer.Text = "Follow " .. TIKTOK .. " • MM2 by Mr.X"
Footer.TextColor3 = Color3.fromRGB(105, 95, 125)
Footer.TextSize = 10
Footer.Font = Enum.Font.Gotham
Footer.Parent = Main

--------------------------------------------------
-- LOADING ANIMATION
--------------------------------------------------

task.spawn(function()

    for i = 0, 100 do

        Progress.Size =
            UDim2.new(i / 100, 0, 1, 0)

        Percent.Text =
            tostring(i) .. "%"

        if i < 30 then
            LoadingSub.Text =
                "Initializing interface..."
        elseif i < 60 then
            LoadingSub.Text =
                "Loading player profile..."
        elseif i < 85 then
            LoadingSub.Text =
                "Preparing dashboard..."
        else
            LoadingSub.Text =
                "Almost ready..."
        end

        task.wait(0.025)

    end

    task.wait(0.5)

    Main.Visible = true

    Main.Size = UDim2.new(0, 400, 0, 450)

    TweenService:Create(
        Main,
        TweenInfo.new(
            0.45,
            Enum.EasingStyle.Back,
            Enum.EasingDirection.Out
        ),
        {
            Size = UDim2.new(0, 440, 0, 500)
        }
    ):Play()

    task.wait(0.4)

    TweenService:Create(
        Loading,
        TweenInfo.new(0.4),
        {
            BackgroundTransparency = 1
        }
    ):Play()

    for _, Object in ipairs(Loading:GetDescendants()) do

        if Object:IsA("TextLabel")
            or Object:IsA("TextButton")
            or Object:IsA("Frame")
            or Object:IsA("ImageLabel") then

            pcall(function()

                TweenService:Create(
                    Object,
                    TweenInfo.new(0.3),
                    {
                        BackgroundTransparency = 1,
                        TextTransparency = 1,
                        ImageTransparency = 1
                    }
                ):Play()

            end)

        end

    end

    task.wait(0.5)

    Loading:Destroy()

end)

--------------------------------------------------
-- BUTTON DEMOS
--------------------------------------------------

InventoryButton.MouseButton1Click:Connect(function()

    print("Inventory selected")

end)

ProfileButton.MouseButton1Click:Connect(function()

    print(
        "Player: " ..
        Player.Name
    )

end)

SettingsButton.MouseButton1Click:Connect(function()

    print("Settings selected")

end)

InfoButton.MouseButton1Click:Connect(function()

    print(
        "MM2 by Mr.X | TikTok: " ..
        TIKTOK
    )

end)
