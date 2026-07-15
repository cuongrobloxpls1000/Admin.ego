-- HỆ THỐNG MENU ADMIN EGO KHỞI TẠO TỰ ĐỘNG BẰNG 1 SCRIPT TỔNG
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- Đợi cho đến khi giao diện của người chơi sẵn sàng
local playerGui = player:WaitForChild("PlayerGui")

-- 1. TẠO SCREEN GUI CHÍNH
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AdminEgoSystem"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- 2. TẠO NÚT BẤM ADMIN HÌNH TRÒN (MÀU VÀNG, CHỮ ĐỎ)
local adminButton = Instance.new("TextButton")
adminButton.Name = "AdminButton"
adminButton.Size = UDim2.new(0, 70, 0, 70) -- Kích thước nút hình tròn
adminButton.Position = UDim2.new(0, 20, 0.5, -35) -- Nằm bên cạnh trái màn hình
adminButton.BackgroundColor3 = Color3.fromRGB(255, 215, 0) -- Màu vàng
adminButton.Text = "Admin"
adminButton.TextColor3 = Color3.fromRGB(255, 0, 0) -- Chữ màu đỏ
adminButton.Font = Enum.Font.SourceSansBold
adminButton.TextSize = 22
adminButton.Parent = screenGui

-- Bo tròn nút bấm thành hình tròn tuyệt đối
local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(1, 0)
buttonCorner.Parent = adminButton

-- 3. TẠO KHUNG MENU CHÍNH (HÌNH VUÔNG CHÍNH GIỮA MÀN HÌNH)
local adminFrame = Instance.new("Frame")
adminFrame.Name = "AdminFrame"
adminFrame.Size = UDim2.new(0, 350, 0, 350) -- Kích thước hình vuông đẹp
adminFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
adminFrame.AnchorPoint = Vector2.new(0.5, 0.5) -- Căn giữa màn hình hoàn hảo
adminFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25) -- Nền xám đen hiện đại để tôn viền 7 màu
adminFrame.BorderSizePixel = 0
adminFrame.Visible = false -- Mặc định ẩn đi khi mới vào game
adminFrame.Parent = screenGui

-- Bo góc nhẹ cho khung menu trông sang trọng hơn
local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = adminFrame

-- 4. TẠO VIỀN 7 MÀU (CẦU VỒNG PHÁT SÁNG CHẠY LIÊN TỤC)
local uiStroke = Instance.new("UIStroke")
uiStroke.Thickness = 4.5 -- Độ dày viền trang trí
uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
uiStroke.Parent = adminFrame

local uiGradient = Instance.new("UIGradient")
uiGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),     -- Đỏ
	ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 165, 0)), -- Cam
	ColorSequenceKeypoint.new(0.33, Color3.fromRGB(255, 255, 0)), -- Vàng
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 0)),   -- Lục
	ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),   -- Lam
	ColorSequenceKeypoint.new(0.83, Color3.fromRGB(75, 0, 130)),  -- Chàm
	ColorSequenceKeypoint.new(1, Color3.fromRGB(238, 130, 238))   -- Tím
})
uiGradient.Parent = uiStroke

-- Hiệu ứng xoay viền cầu vồng mượt mà
local tweenInfo = TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false)
local rainbowTween = TweenService:Create(uiGradient, tweenInfo, {Rotation = 360})
rainbowTween:Play()

-- 5. TIÊU ĐỀ KHUNG "Quyền admin ego"
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -50, 0, 40)
titleLabel.Position = UDim2.new(0, 15, 0, 10)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "quyền admin ego"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 20
titleLabel.Parent = adminFrame

-- 6. NÚT TẮT KHUNG (DẤU X MÀU ĐỎ KẾ BÊN TIÊU ĐỀ)
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -40, 0, 15)
closeButton.BackgroundTransparency = 1
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 0, 0) -- Màu đỏ
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 24
closeButton.Parent = adminFrame

-- 7. MỤC/NÚT ẤN CỘNG 999999999999999999999999 EGO (CÓ TRANG TRÍ)
local addEgoButton = Instance.new("TextButton")
addEgoButton.Size = UDim2.new(0.85, 0, 0, 55)
addEgoButton.Position = UDim2.new(0.5, 0, 0.5, 0)
addEgoButton.AnchorPoint = Vector2.new(0.5, 0.5) -- Nằm chính giữa lòng khung vuông
addEgoButton.BackgroundColor3 = Color3.fromRGB(230, 50, 50) -- Màu đỏ đậm quyền lực
addEgoButton.Text = "CỘNG VÔ HẠN EGO"
addEgoButton.TextColor3 = Color3.fromRGB(255, 255, 255)
addEgoButton.Font = Enum.Font.GothamBold
addEgoButton.TextSize = 18
addEgoButton.Parent = adminFrame

-- Bo góc nút bấm cộng tiền
local buttonCorner2 = Instance.new("UICorner")
buttonCorner2.CornerRadius = UDim.new(0, 8)
buttonCorner2.Parent = addEgoButton

-- Thêm hiệu ứng viền nhẹ cho nút bấm cộng tiền trông đẹp mắt hơn
local innerStroke = Instance.new("UIStroke")
innerStroke.Thickness = 2
innerStroke.Color = Color3.fromRGB(255, 255, 255)
innerStroke.Parent = addEgoButton


-- ==================== CHỨC NĂNG HOẠT ĐỘNG ====================

-- Chức năng: Bấm nút Admin để Mở/Đóng khung
adminButton.MouseButton1Click:Connect(function()
	adminFrame.Visible = not adminFrame.Visible
end)

-- Chức năng: Bấm nút X màu đỏ để tắt khung
closeButton.MouseButton1Click:Connect(function()
	adminFrame.Visible = false
end)

-- Chức năng: Bấm mục cộng tiền EGO siêu khủng
addEgoButton.MouseButton1Click:Connect(function()
	local leaderstats = player:FindFirstChild("leaderstats")
	if leaderstats then
		local Ego = leaderstats:FindFirstChild("EGO")
		if Ego then
			-- Cộng số điểm siêu to khổng lồ theo yêu cầu
			Ego.Value = Ego.Value + 999999999999999999999999
		else
		
		end
	end
end)
