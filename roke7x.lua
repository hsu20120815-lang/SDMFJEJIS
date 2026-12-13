	if _G.UI_DEMO_UNLOAD then pcall(_G.UI_DEMO_UNLOAD) end
-- [[ // Libraries // ]]
local library = {
	Renders = {},
	Connections = {},
	Folder = "PuppyWare", -- Change if wanted
	Assets = "Assets", -- Change if wanted
	Configs = "Configs" -- Change if wanted
}
local utility = {}
-- [[ // Tables // ]]
local pages = {}
local sections = {}
-- [[ // Indexes // ]]
do
	library.__index = library
	pages.__index = pages
	sections.__index = sections
end
-- [[ // Variables // ]] 
local tws = game:GetService("TweenService")
local uis = game:GetService("UserInputService")
local cre = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") -- 在自己的遊戲中掛到 PlayerGui
-- [[ // Functions // ]]
function utility:RenderObject(RenderType, RenderProperties, RenderHidden)
	local Render = Instance.new(RenderType)
	--
	if RenderProperties and typeof(RenderProperties) == "table" then
		for Property, Value in pairs(RenderProperties) do
			if Property ~= "RenderTime" then
				Render[Property] = Value
			end
		end
	end
	--
	library.Renders[#library.Renders + 1] = {Render, RenderProperties, RenderHidden, RenderProperties["RenderTime"] or nil}
	--
	return Render
end
--
function utility:CreateConnection(ConnectionType, ConnectionCallback)
	local Connection = ConnectionType:Connect(ConnectionCallback)
	--
	library.Connections[#library.Connections + 1] = Connection
	--
	return Connection
end
--
function utility:MouseLocation()
	local m = uis:GetMouseLocation()
	local inset = game:GetService("GuiService"):GetGuiInset()
	return Vector2.new(m.X - inset.X, m.Y - inset.Y) -- 換成跟 AbsolutePosition 一樣的座標
end
--
function utility:Serialise(Table)
	local Serialised = ""
	--
	for Index, Value in pairs(Table) do
		Serialised = Serialised .. Value .. ", "
	end
	--
	return Serialised:sub(0, #Serialised - 2)
end
--
function utility:Sort(Table1, Table2)
	local Table3 = {}
	--
	for Index, Value in pairs(Table2) do
		if table.find(Table1, Index) then
			Table3[#Table3 + 1] = Value
		end
	end
	--
	return Table3
end
-- [[ // UI Functions // ]]
function library:CreateWindow(Properties)
	Properties = Properties or {}
	--
	local Window = {
		Pages = {},
		Accent = Color3.fromRGB(255, 120, 30), -- Color3.fromRGB(136, 180, 57) -- Change if wanted
		Enabled = true,
		Key = Enum.KeyCode.Z -- Change if wanted
	}
	--
	do
		local ScreenGui = utility:RenderObject("ScreenGui", {
			DisplayOrder = 9999,
			Enabled = true,
			IgnoreGuiInset = true,
			Parent = cre,
			ResetOnSpawn = false,
			ZIndexBehavior = "Global"
		})
		-- //
		local ScreenGui_MainFrame = utility:RenderObject("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(25, 25, 25),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(12, 12, 12),
			BorderMode = "Inset",
			BorderSizePixel = 1,
			Parent = ScreenGui,
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 660, 0, 560),
			Active = true,
			Draggable = true
		})
		-- //
		local ScreenGui_MainFrame_InnerBorder = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = ScreenGui_MainFrame,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2)
		})
		-- //
		local MainFrame_InnerBorder_InnerFrame = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(60, 60, 60),
			BorderMode = "Inset",
			BorderSizePixel = 1,
			Parent = ScreenGui_MainFrame,
			Position = UDim2.new(0, 3, 0, 3),
			Size = UDim2.new(1, -6, 1, -6)
		})
		-- //
		local InnerBorder_InnerFrame_Tabs = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = MainFrame_InnerBorder_InnerFrame,
			Position = UDim2.new(0, 0, 0, 4),
			Size = UDim2.new(0, 74, 1, -4)
		})
		--
		local InnerBorder_InnerFrame_Pages = utility:RenderObject("Frame", {
			AnchorPoint = Vector2.new(1, 0),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = MainFrame_InnerBorder_InnerFrame,
			Position = UDim2.new(1, 0, 0, 4),
			Size = UDim2.new(1, -73, 1, -4)
		})
		--
		local InnerBorder_InnerFrame_TopGradient = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = MainFrame_InnerBorder_InnerFrame,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 0, 4)
		})
		-- //
		local InnerFrame_Tabs_List = utility:RenderObject("UIListLayout", {
			Padding = UDim.new(0, 4),
			Parent = InnerBorder_InnerFrame_Tabs,
			FillDirection = "Vertical",
			HorizontalAlignment = "Left",
			VerticalAlignment = "Top"
		})
		--
		local InnerFrame_Tabs_Padding = utility:RenderObject("UIPadding", {
			Parent = InnerBorder_InnerFrame_Tabs,
			PaddingTop = UDim.new(0, 9)
		})
		--
		local InnerFrame_Pages_InnerBorder = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(45, 45, 45),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = InnerBorder_InnerFrame_Pages,
			Position = UDim2.new(0, 1, 0, 0),
			Size = UDim2.new(1, -1, 1, 0)
		})
		--
		local InnerFrame_TopGradient_Gradient = utility:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = InnerBorder_InnerFrame_TopGradient,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			Image = "rbxassetid://8508019876",
			ImageColor3 = Color3.fromRGB(255, 255, 255)
		})
		-- //
		local Pages_InnerBorder_InnerFrame = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = InnerFrame_Pages_InnerBorder,
			Position = UDim2.new(0, 1, 0, 0),
			Size = UDim2.new(1, -1, 1, 0)
		})
		-- //
		local InnerBorder_InnerFrame_Folder = utility:RenderObject("Folder", {
			Parent = Pages_InnerBorder_InnerFrame
		})
		--
		local InnerBorder_InnerFrame_Pattern = utility:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Pages_InnerBorder_InnerFrame,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			Image = "rbxassetid://8547666218",
			ImageColor3 = Color3.fromRGB(12, 12, 12),
			ScaleType = "Tile",
			TileSize = UDim2.new(0, 8, 0, 8)
		})
		--
		do -- // Functions
			function Window:SetPage(Page)
				for index, page in pairs(Window.Pages) do
					if page.Open and page ~= Page then
						page:Set(false)
					end
				end
			end
			--
			function Window:Fade(state)
				for index, render in pairs(library.Renders) do
					if not render[3] then
						if render[1].ClassName == "Frame" and (render[2]["BackgroundTransparency"] or 0) ~= 1 then
							tws:Create(render[1], TweenInfo.new(render[4] or 0.25, Enum.EasingStyle["Linear"], state and Enum.EasingDirection["Out"] or Enum.EasingDirection["In"]), {BackgroundTransparency = state and (render[2]["BackgroundTransparency"] or 0) or 1}):Play()
						elseif render[1].ClassName == "ImageLabel" then
							if (render[2]["BackgroundTransparency"] or 0) ~= 1 then
								tws:Create(render[1], TweenInfo.new(render[4] or 0.25, Enum.EasingStyle["Linear"], state and Enum.EasingDirection["Out"] or Enum.EasingDirection["In"]), {BackgroundTransparency = state and (render[2]["BackgroundTransparency"] or 0) or 1}):Play()
							end
							--
							if (render[2]["ImageTransparency"] or 0) ~= 1 then
								tws:Create(render[1], TweenInfo.new(render[4] or 0.25, Enum.EasingStyle["Linear"], state and Enum.EasingDirection["Out"] or Enum.EasingDirection["In"]), {ImageTransparency = state and (render[2]["ImageTransparency"] or 0) or 1}):Play()
							end
						elseif render[1].ClassName == "TextLabel" then
							if (render[2]["BackgroundTransparency"] or 0) ~= 1 then
								tws:Create(render[1], TweenInfo.new(render[4] or 0.25, Enum.EasingStyle["Linear"], state and Enum.EasingDirection["Out"] or Enum.EasingDirection["In"]), {BackgroundTransparency = state and (render[2]["BackgroundTransparency"] or 0) or 1}):Play()
							end
							--
							if (render[2]["TextTransparency"] or 0) ~= 1 then
								tws:Create(render[1], TweenInfo.new(render[4] or 0.25, Enum.EasingStyle["Linear"], state and Enum.EasingDirection["Out"] or Enum.EasingDirection["In"]), {TextTransparency = state and (render[2]["TextTransparency"] or 0) or 1}):Play()
							end
						elseif render[1].ClassName == "ScrollingFrame" then
							if (render[2]["BackgroundTransparency"] or 0) ~= 1 then
								tws:Create(render[1], TweenInfo.new(render[4] or 0.25, Enum.EasingStyle["Linear"], state and Enum.EasingDirection["Out"] or Enum.EasingDirection["In"]), {BackgroundTransparency = state and (render[2]["BackgroundTransparency"] or 0) or 1}):Play()
							end
							--
							if (render[2]["ScrollBarImageTransparency"] or 0) ~= 1 then
								tws:Create(render[1], TweenInfo.new(render[4] or 0.25, Enum.EasingStyle["Linear"], state and Enum.EasingDirection["Out"] or Enum.EasingDirection["In"]), {ScrollBarImageTransparency = state and (render[2]["ScrollBarImageTransparency"] or 0) or 1}):Play()
							end
						end
					end
				end
			end
			--
			function Window:Unload()
				ScreenGui:Remove()
				--
				for index, connection in pairs(library.Connections) do
					connection:Disconnect()
				end
				--
				library = nil
				utility = nil
			end
		end
		--
		do -- // Index Setting
			Window["TabsHolder"] = InnerBorder_InnerFrame_Tabs
			Window["PagesHolder"] = InnerBorder_InnerFrame_Folder
			Window["ScreenGui"] = ScreenGui
		end
		--
		-- 右下角調整把手：寬、高可分開拖曳，文字跟著放大縮小；拖曳時只顯示外框，放開滑鼠才套用
		do
			local main = ScreenGui_MainFrame
			local MIN = Vector2.new(360, 330) -- 再小的話控制項會超出視窗
			local MAX = Vector2.new(1200, 900)
			local BASE = Vector2.new(main.Size.X.Offset, main.Size.Y.Offset) -- 原始大小 = 1 倍
			library.Scale = 1
			local scaler = Instance.new("UIScale")
			scaler.Parent = main
			--
			local grip = Instance.new("TextButton")
			grip.AnchorPoint = Vector2.new(1, 1)
			grip.Position = UDim2.new(1, -1, 1, -1)
			grip.Size = UDim2.fromOffset(16, 16)
			grip.BackgroundTransparency = 1
			grip.AutoButtonColor = false
			grip.Font = Enum.Font.Code
			grip.Text = "◢"
			grip.TextSize = 14
			grip.TextColor3 = Window.Accent
			grip.ZIndex = 50
			grip.Parent = main
			--
			local outline = Instance.new("Frame")
			outline.BackgroundTransparency = 1
			outline.Visible = false
			outline.ZIndex = 100
			outline.Parent = ScreenGui
			local stroke = Instance.new("UIStroke")
			stroke.Thickness = 2
			stroke.Color = Color3.fromRGB(200, 200, 200)
			stroke.Parent = outline
			--
			-- 分區高度是固定像素，改視窗高度時要跟著縮放，不然會超出視窗
			local function fitSections()
				local column
				for _, page in ipairs(Window.Pages) do
					if page.Open then column = page.Left end
				end
				if not column then return end
				local chrome = (main.AbsoluteSize.Y - column.AbsoluteSize.Y) / library.Scale
				local height, design = main.Size.Y.Offset - chrome, BASE.Y - chrome
				for _, page in ipairs(Window.Pages) do
					for _, side in ipairs({ page.Left, page.Right }) do
						local sections, total = {}, 0
						for _, child in ipairs(side:GetChildren()) do
							local size = child:GetAttribute("DesignHeight")
							if size then
								sections[child] = size
								total += size
							end
						end
						if total > 0 then
							local count = 0
							for _ in pairs(sections) do count += 1 end
							local padding = 18 * (count - 1)
							-- 原始大小時不變；變高跟著拉長，變矮就縮小（分區內可捲動）
							local factor = (height - padding) / math.max(total, design - padding)
							for child, size in pairs(sections) do
								child.Size = UDim2.new(1, 0, 0, math.floor(size * factor))
							end
						end
					end
				end
			end
			--
			utility:CreateConnection(main:GetPropertyChangedSignal("Size"), fitSections)
			--
			local startMouse, startSize, newSize
			utility:CreateConnection(grip.InputBegan, function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
				main.Draggable = false
				startMouse, startSize, newSize = input.Position, main.AbsoluteSize, main.AbsoluteSize
				local origin = main.AbsolutePosition - ScreenGui.AbsolutePosition
				outline.Position = UDim2.fromOffset(origin.X, origin.Y)
				outline.Size = UDim2.fromOffset(startSize.X, startSize.Y)
				outline.Visible = true
			end)
			utility:CreateConnection(uis.InputChanged, function(input)
				if not startMouse or (input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch) then return end
				local d = input.Position - startMouse
				newSize = Vector2.new(
					math.clamp(startSize.X + d.X, MIN.X, MAX.X),
					math.clamp(startSize.Y + d.Y, MIN.Y, MAX.Y))
				outline.Size = UDim2.fromOffset(newSize.X, newSize.Y)
			end)
			utility:CreateConnection(uis.InputEnded, function(input)
				if not startMouse or (input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch) then return end
				-- 左上角保持不動（主視窗的 AnchorPoint 在中心，需要補位移）
				local grow = newSize - startSize
				main.Position = main.Position + UDim2.fromOffset(grow.X / 2, grow.Y / 2)
				-- 文字倍率取寬、高倍率的幾何平均，拉任一邊都會變；並保留控制項需要的最小版面
				local scale = math.clamp(math.sqrt((newSize.X / BASE.X) * (newSize.Y / BASE.Y)), 0.6, 2)
				scale = math.min(scale, newSize.X / MIN.X, newSize.Y / MIN.Y)
				library.Scale = scale
				scaler.Scale = scale
				main.Size = UDim2.fromOffset(newSize.X / scale, newSize.Y / scale)
				startMouse = nil
				outline.Visible = false
				main.Draggable = true
			end)
		end
		--
		-- built-in toggle/unload shortcuts removed; use Settings > Menu key
	end
	--
	return setmetatable(Window, library)
end	--
function library:CreatePage(Properties)
	Properties = Properties or {}
	--
	local Page = {
		Image = (Properties.image or Properties.Image or Properties.icon or Properties.Icon),
		Size = (Properties.size or Properties.Size or UDim2.new(0, 50, 0, 50)),
		Open = false,
		Window = self
	}
	--
	do
		local Page_Tab = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Page.Window["TabsHolder"],
			Size = UDim2.new(1, 0, 0, 72)
		})
		-- //
		local Page_Tab_Border = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Page_Tab,
			Size = UDim2.new(1, 0, 1, 0),
			Visible = false,
			ZIndex = 2,
			RenderTime = 0.15
		})
		--
		local Page_Tab_Image = utility:RenderObject("ImageLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Page_Tab,
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = Page.Size,
			ZIndex = 2,
			Image = Page.Image,
			ImageColor3 = Color3.fromRGB(100, 100, 100)
		})
		--
		local Page_Tab_Button = utility:RenderObject("TextButton", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Page_Tab,
			Size = UDim2.new(1, 0, 1, 0),
			Text = ""
		})
		-- //
		local Tab_Border_Inner = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Page_Tab_Border,
			Position = UDim2.new(0, 0, 0, 1),
			Size = UDim2.new(1, 1, 1, -2),
			ZIndex = 2,
			RenderTime = 0.15
		})
		-- //
		local Border_Inner_Inner = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Tab_Border_Inner,
			Position = UDim2.new(0, 0, 0, 1),
			Size = UDim2.new(1, 0, 1, -2),
			ZIndex = 2,
			RenderTime = 0.15
		})
		--
		local Inner_Inner_Pattern = utility:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Border_Inner_Inner,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			Image = "rbxassetid://8509210785",
			ImageColor3 = Color3.fromRGB(12, 12, 12),
			ScaleType = "Tile",
			TileSize = UDim2.new(0, 8, 0, 8),
			ZIndex = 2
		})
		-- //
		local Page_Page = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Page.Window["PagesHolder"],
			Position = UDim2.new(0, 20, 0, 20),
			Size = UDim2.new(1, -40, 1, -40),
			Visible = false
		})
		-- //
		local Page_Page_Left = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Page_Page,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(0.5, -10, 1, 0)
		})
		--
		local Page_Page_Right = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Page_Page,
			Position = UDim2.new(0.5, 10, 0, 0),
			Size = UDim2.new(0.5, -10, 1, 0)
		})
		-- //
		local Page_Left_List = utility:RenderObject("UIListLayout", {
			Padding = UDim.new(0, 18),
			Parent = Page_Page_Left,
			FillDirection = "Vertical",
			HorizontalAlignment = "Left",
			VerticalAlignment = "Top"
		})
		--
		local Page_Right_List = utility:RenderObject("UIListLayout", {
			Padding = UDim.new(0, 18),
			Parent = Page_Page_Right,
			FillDirection = "Vertical",
			HorizontalAlignment = "Left",
			VerticalAlignment = "Top"
		})
		--
		do -- // Index Setting
			Page["Page"] = Page_Page
			Page["Left"] = Page_Page_Left
			Page["Right"] = Page_Page_Right
		end
		--
		do -- // Functions
			function Page:Set(state)
				Page.Open = state
				--
				Page_Page.Visible = Page.Open
				Page_Tab_Border.Visible = Page.Open
				Page_Tab_Image.ImageColor3 = Page.Open and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(90, 90, 90)
				--
				if Page.Open then
					Page.Window:SetPage(Page)
				end
			end
		end
		--
		do -- // Connections
			utility:CreateConnection(Page_Tab_Button.MouseButton1Click, function(Input)
				if not Page.Open then
					Page:Set(true)
				end
			end)
			--
			utility:CreateConnection(Page_Tab_Button.MouseEnter, function(Input)
				Page_Tab_Image.ImageColor3 = Color3.fromRGB(172, 172, 172)
			end)
			--
			utility:CreateConnection(Page_Tab_Button.MouseLeave, function(Input)
				Page_Tab_Image.ImageColor3 = Page.Open and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(90, 90, 90)
			end)
		end
	end
	--
	if #Page.Window.Pages == 0 then Page:Set(true) end
	Page.Window.Pages[#Page.Window.Pages + 1] = Page
	return setmetatable(Page, pages)
end
--
function pages:CreateSection(Properties)
	Properties = Properties or {}
	--
	local Section = {
		Name = (Properties.name or Properties.Name or Properties.title or Properties.Title or "New Section"),
		Size = (Properties.size or Properties.Size or 150),
		Side = (Properties.side or Properties.Side or "Left"),
		Content = {},
		Window = self.Window,
		Page = self
	}
	--
	do
		local Section_Holder = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(12, 12, 12),
			BorderMode = "Inset",
			BorderSizePixel = 1,
			Parent = Section.Page[Section.Side],
			Size = UDim2.new(1, 0, 0, Section.Size),
			ZIndex = 2
		})
		Section_Holder:SetAttribute("DesignHeight", Section.Size)
		-- //
		local Section_Holder_Extra = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 2
		})
		--
		local Section_Holder_Frame = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(23, 23, 23),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder,
			Position = UDim2.new(0, 1, 0, 1),
			Size = UDim2.new(1, -2, 1, -2),
			ZIndex = 2
		})
		--
		local Section_Holder_TitleInline = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(23, 23, 23),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder,
			Position = UDim2.new(0, 9, 0, -1),
			Size = UDim2.new(0, 0, 0, 2),
			ZIndex = 5
		})
		--
		local Section_Holder_Title = utility:RenderObject("TextLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder,
			Position = UDim2.new(0, 12, 0, 0),
			Size = UDim2.new(1, -26, 0, 15),
			ZIndex = 5,
			Font = "Code",
			RichText = true,
			Text = "<b>" .. Section.Name .. "</b>",
			TextColor3 = Color3.fromRGB(205, 205, 205),
			TextSize = 11,
			TextStrokeTransparency = 1,
			TextXAlignment = "Left"
		})
		-- //
		local Holder_Extra_Gradient1 = utility:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder_Extra,
			Position = UDim2.new(0, 1, 0, 1),
			Rotation = 180,
			Size = UDim2.new(1, -2, 0, 20),
			Visible = false,
			ZIndex = 4,
			Image = "rbxassetid://7783533907",
			ImageColor3 = Color3.fromRGB(23, 23, 23)
		})
		--
		local Holder_Extra_Gradient2 = utility:RenderObject("ImageLabel", {
			AnchorPoint = Vector2.new(0, 1),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder_Extra,
			Position = UDim2.new(0, 0, 1, 0),
			Size = UDim2.new(1, -2, 0, 20),
			Visible = false,
			ZIndex = 4,
			Image = "rbxassetid://7783533907",
			ImageColor3 = Color3.fromRGB(23, 23, 23)
		})
		--
		local Holder_Extra_ArrowUp = utility:RenderObject("TextButton", {
			BackgroundColor3 = Color3.fromRGB(255, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder_Extra,
			Position = UDim2.new(1, -21, 0, 0),
			Size = UDim2.new(0, 7 + 8, 0, 6 + 8),
			Text = "",
                Visible = false,
			ZIndex = 4
		})
		--
		local Holder_Extra_ArrowDown = utility:RenderObject("TextButton", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder_Extra,
			Position = UDim2.new(1, -21, 1, -(6 + 8)),
			Size = UDim2.new(0, 7 + 8, 0, 6 + 8),
			Text = "",
                Visible = false,
			ZIndex = 4
		})
		-- //
		local Extra_ArrowUp_Image = utility:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Holder_Extra_ArrowUp,
			Position = UDim2.new(0, 4, 0, 4),
			Size = UDim2.new(0, 7, 0, 6),
			Visible = true,
			ZIndex = 4,
			Image = "rbxassetid://8548757311",
			ImageColor3 = Color3.fromRGB(205, 205, 205)
		})
		--
		local Extra_ArrowDown_Image = utility:RenderObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Holder_Extra_ArrowDown,
			Position = UDim2.new(0, 4, 0, 4),
			Size = UDim2.new(0, 7, 0, 6),
			Visible = true,
			ZIndex = 4,
			Image = "rbxassetid://8548723563",
			ImageColor3 = Color3.fromRGB(205, 205, 205)
		})
		--
		local Holder_Extra_Bar = utility:RenderObject("Frame", {
			AnchorPoint = Vector2.new(1, 0),
			BackgroundColor3 = Color3.fromRGB(45, 45, 45),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder_Extra,
			Position = UDim2.new(1, 0, 0, 0),
			Size = UDim2.new(0, 6, 1, 0),
			Visible = false,
			ZIndex = 4
		})
		--
		local Holder_Extra_Line = utility:RenderObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(45, 45, 45),
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder_Extra,
			Position = UDim2.new(0, 0, 0, -1),
			Size = UDim2.new(1, 0, 0, 1),
			ZIndex = 4
		})
		--
		local Holder_Frame_ContentHolder = utility:RenderObject("ScrollingFrame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Parent = Section_Holder_Frame,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 4,
			AutomaticCanvasSize = "Y",
			BottomImage = "rbxassetid://7783554086",
			CanvasSize = UDim2.new(0, 0, 0, 0),
			MidImage = "rbxassetid://7783554086",
			ScrollBarImageColor3 = Color3.fromRGB(65, 65, 65),
			ScrollBarImageTransparency = 0,
			ScrollBarThickness = 5,
			TopImage = "rbxassetid://7783554086",
			VerticalScrollBarInset = "None"
		})
		-- //
		local Frame_ContentHolder_List = utility:RenderObject("UIListLayout", {
			Padding = UDim.new(0, 0),
			Parent = Holder_Frame_ContentHolder,
			FillDirection = "Vertical",
			HorizontalAlignment = "Center",
			VerticalAlignment = "Top"
		})
		--
		local Frame_ContentHolder_Padding = utility:RenderObject("UIPadding", {
			Parent = Holder_Frame_ContentHolder,
			PaddingTop = UDim.new(0, 15),
			PaddingBottom = UDim.new(0, 15)
		})
		--
		do -- // Section Init
			Section_Holder_TitleInline.Size = UDim2.new(0, Section_Holder_Title.TextBounds.X + 6, 0, 2)
			-- 換語言或字體大小時，標題底線跟著改長度
			utility:CreateConnection(Section_Holder_Title:GetPropertyChangedSignal("TextBounds"), function()
				Section_Holder_TitleInline.Size = UDim2.new(0, Section_Holder_Title.TextBounds.X + 6, 0, 2)
			end)
		end
		--
		do -- // Index Setting
			Section["Holder"] = Holder_Frame_ContentHolder
			Section["Extra"] = Section_Holder_Extra
		end
		--
		do -- // Functions
			function Section:CloseContent()
				if Section.Content.Open then
					Section.Content:Close()
					--
					Section.Content = {}
				end
			end
		end
		--
		do -- // Connections
			utility:CreateConnection(Holder_Frame_ContentHolder:GetPropertyChangedSignal("AbsoluteCanvasSize"), function()
				Holder_Extra_Gradient1.Visible = Holder_Frame_ContentHolder.AbsoluteCanvasSize.Y > Holder_Frame_ContentHolder.AbsoluteWindowSize.Y
				Holder_Extra_Gradient2.Visible = Holder_Frame_ContentHolder.AbsoluteCanvasSize.Y > Holder_Frame_ContentHolder.AbsoluteWindowSize.Y
				Holder_Extra_Bar.Visible = Holder_Frame_ContentHolder.AbsoluteCanvasSize.Y > Holder_Frame_ContentHolder.AbsoluteWindowSize.Y
                    --
                    if (Holder_Frame_ContentHolder.AbsoluteCanvasSize.Y > Holder_Frame_ContentHolder.AbsoluteWindowSize.Y) then
                        Holder_Extra_ArrowUp.Visible = (Holder_Frame_ContentHolder.CanvasPosition.Y > 5)
                        Holder_Extra_ArrowDown.Visible = (Holder_Frame_ContentHolder.CanvasPosition.Y + 5 < (Holder_Frame_ContentHolder.AbsoluteCanvasSize.Y - Holder_Frame_ContentHolder.AbsoluteSize.Y))
                    end
			end)
			--
			utility:CreateConnection(Holder_Frame_ContentHolder:GetPropertyChangedSignal("CanvasPosition"), function()
				if Section.Content.Open then
					Section.Content:Close()
					--
					Section.Content = {}
				end
                    --
                    Holder_Extra_ArrowUp.Visible = (Holder_Frame_ContentHolder.CanvasPosition.Y > 1)
                    Holder_Extra_ArrowDown.Visible = (Holder_Frame_ContentHolder.CanvasPosition.Y + 1 < (Holder_Frame_ContentHolder.AbsoluteCanvasSize.Y - Holder_Frame_ContentHolder.AbsoluteSize.Y))
			end)
                --
                utility:CreateConnection(Holder_Extra_ArrowUp.MouseButton1Click, function()
				Holder_Frame_ContentHolder.CanvasPosition = Vector2.new(0, math.clamp(Holder_Frame_ContentHolder.CanvasPosition.Y - 10, 0, Holder_Frame_ContentHolder.AbsoluteCanvasSize.Y - Holder_Frame_ContentHolder.AbsoluteSize.Y))
			end)
                --
                utility:CreateConnection(Holder_Extra_ArrowDown.MouseButton1Click, function()
				Holder_Frame_ContentHolder.CanvasPosition = Vector2.new(0, math.clamp(Holder_Frame_ContentHolder.CanvasPosition.Y + 10, 0, Holder_Frame_ContentHolder.AbsoluteCanvasSize.Y - Holder_Frame_ContentHolder.AbsoluteSize.Y))
			end)
		end
	end
	--
	return setmetatable(Section, sections)
end
--
do -- // Content
	-- 發光（照 lilac 的 Check 樣式：UIShadow、比主題色淡一點）。外擴用外框大小做
	-- 亮度和大小可在設定裡調，所有發光共用這份樣式
	local glows = {}
	local glowStyle = { Enabled = true, Strength = 0.95, Size = 1 }
	local function styleGlow(glow)
		-- 一項一項設，某項失敗才不會連累其他項
		pcall(function() glow.shadow.Enabled = glowStyle.Enabled end)
		pcall(function() glow.shadow.Transparency = 1 - glowStyle.Strength end)
		pcall(function() glow.shadow.BlurRadius = UDim.new(0, 10 * glowStyle.Size) end)
		glow.place(glow.frame, 3 * glowStyle.Size)
	end
	function library:SetGlow(key, value)
		glowStyle[key] = value
		for _, glow in ipairs(glows) do styleGlow(glow) end
	end
	-- place(frame, spread) 依外擴量擺好外框；回傳 frame、上色函式、重新擺放函式
	local function newGlow(parent, place)
		local frame = Instance.new("Frame")
		frame.Name = "Glow"
		frame.BackgroundColor3 = Color3.new(0, 0, 0)
		frame.BackgroundTransparency = 0.99
		frame.BorderSizePixel = 0
		frame.ZIndex = 3
		frame.Visible = false
		frame.Parent = parent
		local ok, shadow = pcall(Instance.new, "UIShadow")
		if not ok then
			-- 舊版用戶端沒有 UIShadow 就整個不顯示
			frame.BackgroundTransparency = 1
			return frame, function() end, function() end
		end
		shadow.Parent = frame
		local glow = { frame = frame, shadow = shadow, place = place }
		glows[#glows + 1] = glow
		styleGlow(glow)
		return frame, function(accent)
			local h, sat, value = accent:ToHSV()
			pcall(function() shadow.Color = Color3.fromHSV(h, sat * 0.67, math.min(1, value * 1.07)) end)
		end, function() place(frame, 3 * glowStyle.Size) end
	end
	--
	function sections:CreateToggle(Properties)
		Properties = Properties or {}
		--
		local Content = {
			Name = (Properties.name or Properties.Name or Properties.title or Properties.Title or "New Toggle"),
			State = (Properties.state or Properties.State or Properties.def or Properties.Def or Properties.default or Properties.Default or false),
			Callback = (Properties.callback or Properties.Callback or Properties.callBack or Properties.CallBack or function() end),
			Window = self.Window,
			Page = self.Page,
			Section = self
		}
		--
		do
			local Content_Holder = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content.Section.Holder,
				Size = UDim2.new(1, 0, 0, 8 + 10),
				ZIndex = 3
			})
			-- 開啟時的發光。要建在方框之前，才會畫在它後面
			local Content_Holder_Glow, tintGlow = newGlow(Content_Holder, function(frame, spread)
				frame.Position = UDim2.new(0, 20 - spread, 0, 5 - spread)
				frame.Size = UDim2.new(0, 8 + spread * 2, 0, 8 + spread * 2)
			end)
			-- //
			local Content_Holder_Outline = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 20, 0, 5),
				Size = UDim2.new(0, 8, 0, 8),
				ZIndex = 3
			})
			--
			local Content_Holder_Title = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 0),
				Size = UDim2.new(1, -41, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Title2 = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 0),
				Size = UDim2.new(1, -41, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextTransparency = 0.5,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Button = utility:RenderObject("TextButton", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Size = UDim2.new(1, 0, 1, 0),
				Text = ""
			})
			-- //
			local Holder_Outline_Frame = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(77, 77, 77),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder_Outline,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 3
			})
			-- //
			local Outline_Frame_Gradient = utility:RenderObject("UIGradient", {
				Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(140, 140, 140)),
				Enabled = true,
				Rotation = 90,
				Parent = Holder_Outline_Frame
			})
			--
			-- 發光顏色跟著主題色（比主題色淡一點），只有開啟時顯示
			local function paintGlow()
				Content_Holder_Glow.Visible = Content.State == true
				tintGlow(Content.Window.Accent)
			end
			utility:CreateConnection(Holder_Outline_Frame:GetPropertyChangedSignal("BackgroundColor3"), paintGlow)
			--
			do -- // Functions
				function Content:Set(state)
					Content.State = state
					--
					Holder_Outline_Frame.BackgroundColor3 = Content.State and Content.Window.Accent or Color3.fromRGB(77, 77, 77)
					paintGlow()
					--
					Content.Callback(Content:Get())
				end
				--
				function Content:Get()
					return Content.State
				end
			end
			--
			do -- // Connections
				utility:CreateConnection(Content_Holder_Button.MouseButton1Click, function(Input)
					Content:Set(not Content:Get())
				end)
				--
				utility:CreateConnection(Content_Holder_Button.MouseEnter, function(Input)
					Outline_Frame_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(180, 180, 180))
				end)
				--
				utility:CreateConnection(Content_Holder_Button.MouseLeave, function(Input)
					Outline_Frame_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(140, 140, 140))
				end)
			end
			--
			Content:Set(Content.State)
			Content.Holder = Content_Holder
		end
		--
		return Content
	end
	--
	function sections:CreateSlider(Properties)
		Properties = Properties or {}
		--
		local Content = {
			Name = (Properties.name or Properties.Name or Properties.title or Properties.Title or nil),
			State = (Properties.state or Properties.State or Properties.def or Properties.Def or Properties.default or Properties.Default or false),
			Min = (Properties.min or Properties.Min or Properties.minimum or Properties.Minimum or 0),
			Max = (Properties.max or Properties.Max or Properties.maxmimum or Properties.Maximum or 100),
			Ending = (Properties.ending or Properties.Ending or Properties.suffix or Properties.Suffix or ""),
			Decimals = (1 / (Properties.decimals or Properties.Decimals or Properties.tick or Properties.Tick or 1)),
			Callback = (Properties.callback or Properties.Callback or Properties.callBack or Properties.CallBack or function() end),
			Holding = false,
			Window = self.Window,
			Page = self.Page,
			Section = self
		}
		--
		do
			local Content_Holder = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content.Section.Holder,
				Size = UDim2.new(1, 0, 0, (Content.Name and 24 or 13) + 5),
				ZIndex = 3
			})
			-- 填滿那段的發光，跟著長度走
			local filled = 0
			local Content_Holder_Glow, tintGlow, placeGlow = newGlow(Content_Holder, function(frame, spread)
				-- 滑桿內寬是列寬 - 101，發光比填滿段四邊各多 spread
				frame.Position = UDim2.new(0, 41 - spread, 0, (Content.Name and 19 or 6) - spread)
				frame.Size = UDim2.new(filled, -101 * filled + spread * 2, 0, 5 + spread * 2)
			end)
			-- //
			local Content_Holder_Outline = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 40, 0, Content.Name and 18 or 5),
				Size = UDim2.new(1, -99, 0, 7),
				ZIndex = 3
			})
			--
			if Content.Name then
				local Content_Holder_Title = utility:RenderObject("TextLabel", {
					AnchorPoint = Vector2.new(0, 0),
					BackgroundColor3 = Color3.fromRGB(0, 0, 0),
					BackgroundTransparency = 1,
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 0,
					Parent = Content_Holder,
					Position = UDim2.new(0, 41, 0, 4),
					Size = UDim2.new(1, -41, 0, 10),
					ZIndex = 3,
					Font = "Code",
					RichText = true,
					Text = Content.Name,
					TextColor3 = Color3.fromRGB(205, 205, 205),
					TextSize = 9,
					TextStrokeTransparency = 1,
					TextXAlignment = "Left"
				})
				--
				local Content_Holder_Title2 = utility:RenderObject("TextLabel", {
					AnchorPoint = Vector2.new(0, 0),
					BackgroundColor3 = Color3.fromRGB(0, 0, 0),
					BackgroundTransparency = 1,
					BorderColor3 = Color3.fromRGB(0, 0, 0),
					BorderSizePixel = 0,
					Parent = Content_Holder,
					Position = UDim2.new(0, 41, 0, 4),
					Size = UDim2.new(1, -41, 0, 10),
					ZIndex = 3,
					Font = "Code",
					RichText = true,
					Text = Content.Name,
					TextColor3 = Color3.fromRGB(205, 205, 205),
					TextSize = 9,
					TextStrokeTransparency = 1,
					TextTransparency = 0.5,
					TextXAlignment = "Left"
				})
			end
			--
			local Content_Holder_Button = utility:RenderObject("TextButton", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Size = UDim2.new(1, 0, 1, 0),
				Text = ""
			})
			-- //
			local Holder_Outline_Frame = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(71, 71, 71),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder_Outline,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 3
			})
			-- //
			local Outline_Frame_Slider = utility:RenderObject("Frame", {
				BackgroundColor3 = Content.Window.Accent,
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Holder_Outline_Frame,
				Position = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(0, 0, 1, 0),
				ZIndex = 3
			})
			--
			local Outline_Frame_Gradient = utility:RenderObject("UIGradient", {
				Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(175, 175, 175)),
				Enabled = true,
				Rotation = 270,
				Parent = Holder_Outline_Frame
			})
                -- //
                local Frame_Slider_Gradient = utility:RenderObject("UIGradient", {
				Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(175, 175, 175)),
				Enabled = true,
				Rotation = 90,
				Parent = Outline_Frame_Slider
			})
			-- //
			local Frame_Slider_Title = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0.5, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Outline_Frame_Slider,
				Position = UDim2.new(1, 0, 0.5, 1),
				Size = UDim2.new(0, 2, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = "",
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextSize = 11,
				TextStrokeTransparency = 0.5,
				TextXAlignment = "Center",
				RenderTime = 0.15
			})
			--
			local Frame_Slider_Title2 = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0.5, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Outline_Frame_Slider,
				Position = UDim2.new(1, 0, 0.5, 1),
				Size = UDim2.new(0, 2, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = "",
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextSize = 11,
				TextStrokeTransparency = 0.5,
				TextTransparency = 0,
				TextXAlignment = "Center",
				RenderTime = 0.15
			})
			--
			utility:CreateConnection(Outline_Frame_Slider:GetPropertyChangedSignal("BackgroundColor3"), function()
				tintGlow(Content.Window.Accent)
			end)
			--
			do -- // Functions
				function Content:Set(state)
					Content.State = math.clamp(math.round(state * Content.Decimals) / Content.Decimals, Content.Min, Content.Max)
					--
					Frame_Slider_Title.Text = "<b>" .. Content.State .. Content.Ending .. "</b>"
					Outline_Frame_Slider.Size = UDim2.new((1 - ((Content.Max - Content.State) / (Content.Max - Content.Min))), 0, 1, 0)
					filled = Outline_Frame_Slider.Size.X.Scale
					placeGlow()
					Content_Holder_Glow.Visible = filled > 0
					tintGlow(Content.Window.Accent)
					--
					Content.Callback(Content:Get())
				end
				--
				function Content:Refresh()
					local Mouse = utility:MouseLocation()
					--
					Content:Set(math.clamp(math.floor((Content.Min + (Content.Max - Content.Min) * math.clamp(Mouse.X - Outline_Frame_Slider.AbsolutePosition.X, 0, Holder_Outline_Frame.AbsoluteSize.X) / Holder_Outline_Frame.AbsoluteSize.X) * Content.Decimals) / Content.Decimals, Content.Min, Content.Max))
				end
				--
				function Content:Get()
					return Content.State
				end
			end
			--
			do -- // Connections
				utility:CreateConnection(Content_Holder_Button.MouseButton1Down, function(Input)
					Content:Refresh()
					--
					Content.Holding = true
                        --
                        Outline_Frame_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(215, 215, 215))
                        Frame_Slider_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(215, 215, 215))
				end)
                    --
				utility:CreateConnection(Content_Holder_Button.MouseEnter, function(Input)
					Outline_Frame_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(215, 215, 215))
                        Frame_Slider_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(215, 215, 215))
				end)
				--
				utility:CreateConnection(Content_Holder_Button.MouseLeave, function(Input)
					Outline_Frame_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Content.Holding and Color3.fromRGB(215, 215, 215) or Color3.fromRGB(175, 175, 175))
                        Frame_Slider_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Content.Holding and Color3.fromRGB(215, 215, 215) or Color3.fromRGB(175, 175, 175))
				end)
				--
				utility:CreateConnection(uis.InputChanged, function(Input)
					if Content.Holding then
						Content:Refresh()
					end
				end)
				--
				utility:CreateConnection(uis.InputEnded, function(Input)
					if Content.Holding and Input.UserInputType == Enum.UserInputType.MouseButton1 then
						Content.Holding = false
                            --
                            Outline_Frame_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(175, 175, 175))
                        	Frame_Slider_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(175, 175, 175))
					end
				end)
			end
			--
			Content:Set(Content.State)
		end
		--
		return Content
	end
	--
	function sections:CreateDropdown(Properties)
		Properties = Properties or {}
		--
		local Content = {
			Name = (Properties.name or Properties.Name or Properties.title or Properties.Title or "New Dropdown"),
			State = (Properties.state or Properties.State or Properties.def or Properties.Def or Properties.default or Properties.Default or 1),
			Options = (Properties.options or Properties.Options or Properties.list or Properties.List or {1, 2, 3}),
			Callback = (Properties.callback or Properties.Callback or Properties.callBack or Properties.CallBack or function() end),
			Content = {
				Open = false
			},
			Window = self.Window,
			Page = self.Page,
			Section = self
		}
		--
		do
			local Content_Holder = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content.Section.Holder,
				Size = UDim2.new(1, 0, 0, 34 + 5),
				ZIndex = 3
			})
			-- //
			local Content_Holder_Outline = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 40, 0, 15),
				Size = UDim2.new(1, -98, 0, 20),
				ZIndex = 3
			})
			--
			local Content_Holder_Title = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 4),
				Size = UDim2.new(1, -41, 0, 10),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Title2 = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 4),
				Size = UDim2.new(1, -41, 0, 10),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextTransparency = 0.5,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Button = utility:RenderObject("TextButton", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Size = UDim2.new(1, 0, 1, 0),
				Text = ""
			})
			-- //
			local Holder_Outline_Frame = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(36, 36, 36),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder_Outline,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 3
			})
			-- //
			local Outline_Frame_Gradient = utility:RenderObject("UIGradient", {
				Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(220, 220, 220)),
				Enabled = true,
				Rotation = 270,
				Parent = Holder_Outline_Frame
			})
			--
			local Outline_Frame_Title = utility:RenderObject("TextLabel", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Holder_Outline_Frame,
				Position = UDim2.new(0, 8, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = "",
				TextColor3 = Color3.fromRGB(155, 155, 155),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextXAlignment = "Left"
			})
			--
			local Outline_Frame_Title2 = utility:RenderObject("TextLabel", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Holder_Outline_Frame,
				Position = UDim2.new(0, 8, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = "",
				TextColor3 = Color3.fromRGB(155, 155, 155),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextTransparency = 0,
				TextXAlignment = "Left"
			})
			--
			local Outline_Frame_Arrow = utility:RenderObject("ImageLabel", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Holder_Outline_Frame,
				Position = UDim2.new(1, -11, 0.5, -4),
				Size = UDim2.new(0, 7, 0, 6),
				Image = "rbxassetid://8532000591",
				ImageColor3 = Color3.fromRGB(255, 255, 255),
				ZIndex = 3
			})
			--
			do -- // Functions
				function Content:Set(state)
					Content.State = state
					--
					Outline_Frame_Title.Text = Content.Options[Content:Get()]
					Outline_Frame_Title2.Text = Content.Options[Content:Get()]
					--
					Content.Callback(Content:Get())
					--
					if Content.Content.Open then
						Content.Content:Refresh(Content:Get())
					end
				end
				--
				function Content:Get()
					return Content.State
				end
				--
				function Content:Open()
					Content.Section:CloseContent()
					--
					local Open = {}
					local Connections = {}
					--
					local InputCheck
					--
					local Content_Open_Holder = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(0, 0, 0),
						BackgroundTransparency = 1,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Content.Section.Extra,
						Position = UDim2.new(0, (Content_Holder_Outline.AbsolutePosition.X - Content.Section.Extra.AbsolutePosition.X) / (library.Scale or 1), 0, (Content_Holder_Outline.AbsolutePosition.Y - Content.Section.Extra.AbsolutePosition.Y) / (library.Scale or 1) + 21),
						Size = UDim2.new(1, -98, 0, (18 * math.min(#Content.Options, 10)) + 2), -- 超過 10 項改用捲動
						ZIndex = 6
					})
					-- //
					local Open_Holder_Outline = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(12, 12, 12),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Content_Open_Holder,
						Position = UDim2.new(0, 0, 0, 0),
						Size = UDim2.new(1, 0, 1, 0),
						ZIndex = 6
					})
					-- //
					local Open_Holder_Outline_Frame = utility:RenderObject("ScrollingFrame", {
						CanvasSize = UDim2.new(0, 0, 0, 18 * #Content.Options),
						ScrollBarThickness = #Content.Options > 10 and 4 or 0,
						ScrollingDirection = Enum.ScrollingDirection.Y,
						BorderSizePixel = 0,
						BackgroundColor3 = Color3.fromRGB(35, 35, 35),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Open_Holder_Outline,
						Position = UDim2.new(0, 1, 0, 1),
						Size = UDim2.new(1, -2, 1, -2),
						ZIndex = 6
					})
					-- //
					for Index, Option in pairs(Content.Options) do
						local Outline_Frame_Option = utility:RenderObject("Frame", {
							BackgroundColor3 = Color3.fromRGB(35, 35, 35),
							BackgroundTransparency = 0,
							BorderColor3 = Color3.fromRGB(0, 0, 0),
							BorderSizePixel = 0,
							Parent = Open_Holder_Outline_Frame,
							Position = UDim2.new(0, 0, 0, 18 * (Index - 1)),
							Size = UDim2.new(1, 0, 0, 18),
							ZIndex = 6
						})
						-- //
						local Frame_Option_Title = utility:RenderObject("TextLabel", {
							BackgroundColor3 = Color3.fromRGB(0, 0, 0),
							BackgroundTransparency = 1,
							BorderColor3 = Color3.fromRGB(0, 0, 0),
							BorderSizePixel = 0,
							Parent = Outline_Frame_Option,
							Position = UDim2.new(0, 8, 0, 0),
							Size = UDim2.new(1, 0, 1, 0),
							ZIndex = 6,
							Font = "Code",
							RichText = true,
							Text = tostring(Option),
							TextColor3 = Index == Content.State and Content.Window.Accent or Color3.fromRGB(205, 205, 205),
							TextSize = 9,
							TextStrokeTransparency = 1,
							TextXAlignment = "Left"
						})
						--
						local Frame_Option_Title2 = utility:RenderObject("TextLabel", {
							BackgroundColor3 = Color3.fromRGB(0, 0, 0),
							BackgroundTransparency = 1,
							BorderColor3 = Color3.fromRGB(0, 0, 0),
							BorderSizePixel = 0,
							Parent = Outline_Frame_Option,
							Position = UDim2.new(0, 8, 0, 0),
							Size = UDim2.new(1, 0, 1, 0),
							ZIndex = 6,
							Font = "Code",
							RichText = true,
							Text = tostring(Option),
							TextColor3 = Index == Content.State and Content.Window.Accent or Color3.fromRGB(205, 205, 205),
							TextSize = 9,
							TextStrokeTransparency = 1,
							TextTransparency = 0.5,
							TextXAlignment = "Left"
						})
						--
						local Frame_Option_Button = utility:RenderObject("TextButton", {
							BackgroundColor3 = Color3.fromRGB(0, 0, 0),
							BackgroundTransparency = 1,
							BorderColor3 = Color3.fromRGB(0, 0, 0),
							BorderSizePixel = 0,
							Parent = Outline_Frame_Option,
							Size = UDim2.new(1, 0, 1, 0),
							Text = "",
							ZIndex = 6
						})
						--
						do -- // Connections
							local Clicked = utility:CreateConnection(Frame_Option_Button.MouseButton1Click, function(Input)
								Content:Set(Index)
							end)
							--
							local Entered = utility:CreateConnection(Frame_Option_Button.MouseEnter, function(Input)
								Outline_Frame_Option.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
							end)
							--
							local Left = utility:CreateConnection(Frame_Option_Button.MouseLeave, function(Input)
								Outline_Frame_Option.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
							end)
							--
							Connections[#Connections + 1] = Clicked
							Connections[#Connections + 1] = Entered
							Connections[#Connections + 1] = Left
						end
						--
						Open[#Open + 1] = {Index, Frame_Option_Title, Frame_Option_Title2, Outline_Frame_Option, Frame_Option_Button}
					end
					-- 打開時捲到目前選的那一項
					Open_Holder_Outline_Frame.CanvasPosition = Vector2.new(0, math.max(0, (Content.State - 5) * 18))
					--
					do -- // Functions
						function Content.Content:Close()
							Content.Content.Open = false
							--
							Holder_Outline_Frame.BackgroundColor3 = Color3.fromRGB(36, 36, 36)
							--
							for Index, Value in pairs(Connections) do
								Value:Disconnect()
							end
							--
							InputCheck:Disconnect()
							--
							for Index, Value in pairs(Open) do
								Value[2]:Remove()
								Value[3]:Remove()
								Value[4]:Remove()
								Value[5]:Remove()
							end
							--
							Content_Open_Holder:Remove()
							Open_Holder_Outline:Remove()
							Open_Holder_Outline_Frame:Remove()
							--
							function Content.Content:Refresh() end
							--
							InputCheck = nil
							Connections = nil
							Open = nil
						end
						--
						function Content.Content:Refresh(state)
							for Index, Value in pairs(Open) do
								Value[2].TextColor3 = Value[1] == Content.State and Content.Window.Accent or Color3.fromRGB(205, 205, 205)
								Value[3].TextColor3 = Value[1] == Content.State and Content.Window.Accent or Color3.fromRGB(205, 205, 205)
							end
						end
					end
					--
					Content.Content.Open = true
					Content.Section.Content = Content.Content
					--
					Holder_Outline_Frame.BackgroundColor3 = Color3.fromRGB(46, 46, 46)
					--
					do -- // Connections
						task.wait()
						--
						InputCheck = utility:CreateConnection(uis.InputBegan, function(Input)
							if Content.Content.Open and Input.UserInputType == Enum.UserInputType.MouseButton1 then
								local Mouse = utility:MouseLocation()
								--
								if not (Mouse.X > Content_Open_Holder.AbsolutePosition.X  and Mouse.Y > (Content_Open_Holder.AbsolutePosition.Y) and Mouse.X < (Content_Open_Holder.AbsolutePosition.X + Content_Open_Holder.AbsoluteSize.X) and Mouse.Y < (Content_Open_Holder.AbsolutePosition.Y + Content_Open_Holder.AbsoluteSize.Y)) then
									Content.Section:CloseContent()
								end
							end
						end)
					end
				end
			end
			--
			do -- // Connections
				utility:CreateConnection(Content_Holder_Button.MouseButton1Down, function(Input)
					if Content.Content.Open then
						Content.Section:CloseContent()
					else
						Content:Open()
					end
				end)
				--
				utility:CreateConnection(Content_Holder_Button.MouseEnter, function(Input)
					Holder_Outline_Frame.BackgroundColor3 = Color3.fromRGB(46, 46, 46)
				end)
				--
				utility:CreateConnection(Content_Holder_Button.MouseLeave, function(Input)
					Holder_Outline_Frame.BackgroundColor3 = Content.Content.Open and Color3.fromRGB(46, 46, 46) or Color3.fromRGB(36, 36, 36)
				end)
			end
			--
			Content:Set(Content.State)
		end
		--
		return Content
	end
	--
	function sections:CreateMultibox(Properties)
		Properties = Properties or {}
		--
		local Content = {
			Name = (Properties.name or Properties.Name or Properties.title or Properties.Title or "New Dropdown"),
			State = (Properties.state or Properties.State or Properties.def or Properties.Def or Properties.default or Properties.Default or {1}),
			Options = (Properties.options or Properties.Options or Properties.list or Properties.List or {1, 2, 3}),
			Minimum = (Properties.min or Properties.Min or Properties.minimum or Properties.Minimum or 0),
			Maximum = (Properties.max or Properties.Max or Properties.maximum or Properties.Maximum or 1000),
			Callback = (Properties.callback or Properties.Callback or Properties.callBack or Properties.CallBack or function() end),
			Content = {
				Open = false
			},
			Window = self.Window,
			Page = self.Page,
			Section = self
		}
		--
		do
			local Content_Holder = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content.Section.Holder,
				Size = UDim2.new(1, 0, 0, 34 + 5),
				ZIndex = 3
			})
			-- //
			local Content_Holder_Outline = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 40, 0, 15),
				Size = UDim2.new(1, -98, 0, 20),
				ZIndex = 3
			})
			--
			local Content_Holder_Title = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 4),
				Size = UDim2.new(1, -41, 0, 10),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Title2 = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 4),
				Size = UDim2.new(1, -41, 0, 10),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextTransparency = 0.5,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Button = utility:RenderObject("TextButton", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Size = UDim2.new(1, 0, 1, 0),
				Text = ""
			})
			-- //
			local Holder_Outline_Frame = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(36, 36, 36),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder_Outline,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 3
			})
			-- //
			local Outline_Frame_Gradient = utility:RenderObject("UIGradient", {
				Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(220, 220, 220)),
				Enabled = true,
				Rotation = 270,
				Parent = Holder_Outline_Frame
			})
			--
			local Outline_Frame_Title = utility:RenderObject("TextLabel", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Holder_Outline_Frame,
				Position = UDim2.new(0, 8, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = "",
				TextColor3 = Color3.fromRGB(155, 155, 155),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextXAlignment = "Left"
			})
			--
			local Outline_Frame_Title2 = utility:RenderObject("TextLabel", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Holder_Outline_Frame,
				Position = UDim2.new(0, 8, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = "",
				TextColor3 = Color3.fromRGB(155, 155, 155),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextTransparency = 0,
				TextXAlignment = "Left"
			})
			--
			local Outline_Frame_Arrow = utility:RenderObject("ImageLabel", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Holder_Outline_Frame,
				Position = UDim2.new(1, -11, 0.5, -4),
				Size = UDim2.new(0, 7, 0, 6),
				Image = "rbxassetid://8532000591",
				ImageColor3 = Color3.fromRGB(255, 255, 255),
				ZIndex = 3
			})
			--
			do -- // Functions
				function Content:Set(state)
					table.sort(state)
					Content.State = state
					--
					local Serialised = utility:Serialise(utility:Sort(Content:Get(), Content.Options))
					--
					Serialised = Serialised == "" and "-" or Serialised
					--
					Outline_Frame_Title.Text = Serialised
					Outline_Frame_Title2.Text = Serialised
					--
					Content.Callback(Content:Get())
					--
					if Content.Content.Open then
						Content.Content:Refresh(Content:Get())
					end
				end
				--
				function Content:Get()
					return Content.State
				end
				--
				function Content:Open()
					Content.Section:CloseContent()
					--
					local Open = {}
					local Connections = {}
					--
					local InputCheck
					--
					local Content_Open_Holder = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(0, 0, 0),
						BackgroundTransparency = 1,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Content.Section.Extra,
						Position = UDim2.new(0, (Content_Holder_Outline.AbsolutePosition.X - Content.Section.Extra.AbsolutePosition.X) / (library.Scale or 1), 0, (Content_Holder_Outline.AbsolutePosition.Y - Content.Section.Extra.AbsolutePosition.Y) / (library.Scale or 1) + 21),
						Size = UDim2.new(1, -98, 0, (18 * #Content.Options) + 2),
						ZIndex = 6
					})
					-- //
					local Open_Holder_Outline = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(12, 12, 12),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Content_Open_Holder,
						Position = UDim2.new(0, 0, 0, 0),
						Size = UDim2.new(1, 0, 1, 0),
						ZIndex = 6
					})
					-- //
					local Open_Holder_Outline_Frame = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(21, 21, 21),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Open_Holder_Outline,
						Position = UDim2.new(0, 1, 0, 1),
						Size = UDim2.new(1, -2, 1, -2),
						ZIndex = 6
					})
					-- //
					for Index, Option in pairs(Content.Options) do
						local Outline_Frame_Option = utility:RenderObject("Frame", {
							BackgroundColor3 = Color3.fromRGB(35, 35, 35),
							BackgroundTransparency = 0,
							BorderColor3 = Color3.fromRGB(0, 0, 0),
							BorderSizePixel = 0,
							Parent = Open_Holder_Outline_Frame,
							Position = UDim2.new(0, 0, 0, 18 * (Index - 1)),
							Size = UDim2.new(1, 0, 1 / #Content.Options, 0),
							ZIndex = 6
						})
						-- //
						local Frame_Option_Title = utility:RenderObject("TextLabel", {
							BackgroundColor3 = Color3.fromRGB(0, 0, 0),
							BackgroundTransparency = 1,
							BorderColor3 = Color3.fromRGB(0, 0, 0),
							BorderSizePixel = 0,
							Parent = Outline_Frame_Option,
							Position = UDim2.new(0, 8, 0, 0),
							Size = UDim2.new(1, 0, 1, 0),
							ZIndex = 6,
							Font = "Code",
							RichText = true,
							Text = tostring(Option),
							TextColor3 = table.find(Content.State, Index) and Content.Window.Accent or Color3.fromRGB(205, 205, 205),
							TextSize = 9,
							TextStrokeTransparency = 1,
							TextXAlignment = "Left"
						})
						--
						local Frame_Option_Title2 = utility:RenderObject("TextLabel", {
							BackgroundColor3 = Color3.fromRGB(0, 0, 0),
							BackgroundTransparency = 1,
							BorderColor3 = Color3.fromRGB(0, 0, 0),
							BorderSizePixel = 0,
							Parent = Outline_Frame_Option,
							Position = UDim2.new(0, 8, 0, 0),
							Size = UDim2.new(1, 0, 1, 0),
							ZIndex = 6,
							Font = "Code",
							RichText = true,
							Text = tostring(Option),
							TextColor3 = table.find(Content.State, Index) and Content.Window.Accent or Color3.fromRGB(205, 205, 205),
							TextSize = 9,
							TextStrokeTransparency = 1,
							TextTransparency = 0.5,
							TextXAlignment = "Left"
						})
						--
						local Frame_Option_Button = utility:RenderObject("TextButton", {
							BackgroundColor3 = Color3.fromRGB(0, 0, 0),
							BackgroundTransparency = 1,
							BorderColor3 = Color3.fromRGB(0, 0, 0),
							BorderSizePixel = 0,
							Parent = Outline_Frame_Option,
							Size = UDim2.new(1, 0, 1, 0),
							Text = "",
							ZIndex = 6
						})
						--
						do -- // Connections
							local Clicked = utility:CreateConnection(Frame_Option_Button.MouseButton1Click, function(Input)
								local NewTable = Content:Get()
								--
								if table.find(NewTable, Index) then
									if (#NewTable - 1) >= Content.Minimum then
										table.remove(NewTable, table.find(NewTable, Index))
									end
								else
									if (#NewTable + 1) <= Content.Maximum then
										table.insert(NewTable, Index)
									end
								end
								--
								Content:Set(NewTable)
							end)
							--
							local Entered = utility:CreateConnection(Frame_Option_Button.MouseEnter, function(Input)
								Outline_Frame_Option.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
							end)
							--
							local Left = utility:CreateConnection(Frame_Option_Button.MouseLeave, function(Input)
								Outline_Frame_Option.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
							end)
							--
							Connections[#Connections + 1] = Clicked
							Connections[#Connections + 1] = Entered
							Connections[#Connections + 1] = Left
						end
						--
						Open[#Open + 1] = {Index, Frame_Option_Title, Frame_Option_Title2, Outline_Frame_Option, Frame_Option_Button}
					end
					--
					do -- // Functions
						function Content.Content:Close()
							Content.Content.Open = false
                                --
							Holder_Outline_Frame.BackgroundColor3 = Color3.fromRGB(36, 36, 36)
							--
							for Index, Value in pairs(Connections) do
								Value:Disconnect()
							end
							--
							InputCheck:Disconnect()
							--
							for Index, Value in pairs(Open) do
								Value[2]:Remove()
								Value[3]:Remove()
								Value[4]:Remove()
								Value[5]:Remove()
							end
							--
							Content_Open_Holder:Remove()
							Open_Holder_Outline:Remove()
							Open_Holder_Outline_Frame:Remove()
							--
							function Content.Content:Refresh() end
							--
							InputCheck = nil
							Connections = nil
							Open = nil
						end
						--
						function Content.Content:Refresh(state)
							for Index, Value in pairs(Open) do
								Value[2].TextColor3 = table.find(Content.State, Value[1]) and Content.Window.Accent or Color3.fromRGB(205, 205, 205)
								Value[3].TextColor3 = table.find(Content.State, Value[1]) and Content.Window.Accent or Color3.fromRGB(205, 205, 205)
							end
						end
					end
					--
					Content.Content.Open = true
					Content.Section.Content = Content.Content
                        --
					Holder_Outline_Frame.BackgroundColor3 = Color3.fromRGB(46, 46, 46)
					--
					do -- // Connections
						task.wait()
						--
						InputCheck = utility:CreateConnection(uis.InputBegan, function(Input)
							if Content.Content.Open and Input.UserInputType == Enum.UserInputType.MouseButton1 then
								local Mouse = utility:MouseLocation()
								--
								if not (Mouse.X > Content_Open_Holder.AbsolutePosition.X and Mouse.Y > (Content_Open_Holder.AbsolutePosition.Y) and Mouse.X < (Content_Open_Holder.AbsolutePosition.X + Content_Open_Holder.AbsoluteSize.X) and Mouse.Y < (Content_Open_Holder.AbsolutePosition.Y + Content_Open_Holder.AbsoluteSize.Y)) then
									Content.Section:CloseContent()
								end
							end
						end)
					end
				end
			end
			--
			do -- // Connections
				utility:CreateConnection(Content_Holder_Button.MouseButton1Down, function(Input)
					if Content.Content.Open then
						Content.Section:CloseContent()
					else
						Content:Open()
					end
				end)
                    --
				utility:CreateConnection(Content_Holder_Button.MouseEnter, function(Input)
					Holder_Outline_Frame.BackgroundColor3 = Color3.fromRGB(46, 46, 46)
				end)
				--
				utility:CreateConnection(Content_Holder_Button.MouseLeave, function(Input)
					Holder_Outline_Frame.BackgroundColor3 = Content.Content.Open and Color3.fromRGB(46, 46, 46) or Color3.fromRGB(36, 36, 36)
				end)
			end
			--
			Content:Set(Content.State)
		end
		--
		return Content
	end
	--
	function sections:CreateKeybind(Properties)
		Properties = Properties or {}
		--
		local Content = {
			Name = (Properties.name or Properties.Name or Properties.title or Properties.Title or "New Toggle"),
			State = (Properties.state or Properties.State or Properties.def or Properties.Def or Properties.default or Properties.Default or nil),
                Mode = (Properties.mode or Properties.Mode or "Hold"),
			Callback = (Properties.callback or Properties.Callback or Properties.callBack or Properties.CallBack or function() end),
                Active = false,
                Holding = false,
			Window = self.Window,
			Page = self.Page,
			Section = self
		}
            --
            local Keys = {
                KeyCodes = {"Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P", "A", "S", "D", "F", "G", "H", "J", "K", "L", "Z", "X", "C", "V", "B", "N", "M", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "0", "Insert", "Tab", "Home", "End", "LeftAlt", "LeftControl", "LeftShift", "RightAlt", "RightControl", "RightShift", "CapsLock"},
                Inputs = {"MouseButton1", "MouseButton2", "MouseButton3"},
                Shortened = {["MouseButton1"] = "M1", ["MouseButton2"] = "M2", ["MouseButton3"] = "M3", ["Insert"] = "INS", ["LeftAlt"] = "LA", ["LeftControl"] = "LC", ["LeftShift"] = "LS", ["RightAlt"] = "RA", ["RightControl"] = "RC", ["RightShift"] = "RS", ["CapsLock"] = "CL"}
            }
		--
		do
			local Content_Holder = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content.Section.Holder,
				Size = UDim2.new(1, 0, 0, 8 + 10),
				ZIndex = 3
			})
			-- //
			local Content_Holder_Title = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 0),
				Size = UDim2.new(1, -41, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Title2 = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 0),
				Size = UDim2.new(1, -41, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextTransparency = 0.5,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Button = utility:RenderObject("TextButton", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Size = UDim2.new(1, 0, 1, 0),
				Text = ""
			})
                -- //
                local Content_Holder_Value = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 0),
				Size = UDim2.new(1, -61, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text =  "",
				TextColor3 = Color3.fromRGB(114, 114, 114),
                    TextStrokeColor3 = Color3.fromRGB(15, 15, 15),
				TextSize = 9,
				TextStrokeTransparency = 0,
				TextXAlignment = "Right"
			})
			--
			do -- // Functions
				function Content:Set(state)
					Content.State = state or {}
                        Content.Active = false
                        --
                        Content_Holder_Value.Text = "[" .. (#Content:Get() > 0 and Content:Shorten(Content:Get()[2]) or "-") .. "]"
					--
					Content.Callback(Content:Get())
				end
				--
				function Content:Get()
					return Content.State
				end
                    --
                    function Content:Shorten(Str)
                        for Index, Value in pairs(Keys.Shortened) do
                            Str = string.gsub(Str, Index, Value)
                        end
                        --
                        return Str
                    end
                    --
                    function Content:Change(Key)
                        if Key.EnumType then
                            if Key.EnumType == Enum.KeyCode or Key.EnumType == Enum.UserInputType then
                                if table.find(Keys.KeyCodes, Key.Name) or table.find(Keys.Inputs, Key.Name) then
                                    Content:Set({Key.EnumType == Enum.KeyCode and "KeyCode" or "UserInputType", Key.Name})
                                    return true
                                end
                            end
                        end
                    end
			end
			--
			do -- // Connections
				utility:CreateConnection(Content_Holder_Button.MouseButton1Click, function(Input)
					Content.Holding = true
                        --
                        Content_Holder_Value.TextColor3 = Color3.fromRGB(255, 0, 0)
				end)
                    --
                    utility:CreateConnection(Content_Holder_Button.MouseButton2Click, function(Input)
					Content:Set()
				end)
                    --
				utility:CreateConnection(Content_Holder_Button.MouseEnter, function(Input)
					Content_Holder_Value.TextColor3 = Color3.fromRGB(164, 164, 164)
				end)
				--
				utility:CreateConnection(Content_Holder_Button.MouseLeave, function(Input)
					Content_Holder_Value.TextColor3 = Content.Holding and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(114, 114, 114)
				end)
                    --
                    utility:CreateConnection(uis.InputBegan, function(Input)
                        if Content.Holding then
                            local Success = Content:Change(Input.KeyCode.Name ~= "Unknown" and Input.KeyCode or Input.UserInputType)
                            --
                            if Success then
                                Content.Holding = false
                                --
                                Content_Holder_Value.TextColor3 = Color3.fromRGB(114, 114, 114)
                            end
                        end
                        --
                        if Content:Get()[1] and Content:Get()[2] then
                            if Input.KeyCode == Enum[Content:Get()[1]][Content:Get()[2]] or Input.UserInputType == Enum[Content:Get()[1]][Content:Get()[2]] then
                                if Content.Mode == "Hold" then
                                    Content.Active = true
                                elseif Content.Mode == "Toggle" then
                                    Content.Active = not Content.Active
                                end
                            end
                        end
                    end)
                    --
                    utility:CreateConnection(uis.InputEnded, function(Input)
                        if Content:Get()[1] and Content:Get()[2] then
                            if Input.KeyCode == Enum[Content:Get()[1]][Content:Get()[2]] or Input.UserInputType == Enum[Content:Get()[1]][Content:Get()[2]] then
                                if Content.Mode == "Hold" then
                                    Content.Active = false
                                end
                            end
                        end
                    end)
			end
			--
			Content:Set(Content.State)
		end
		--
		return Content
	end
	--
	function sections:CreateColorpicker(Properties)
		Properties = Properties or {}
		--
		local Content = {
			Name = (Properties.name or Properties.Name or Properties.title or Properties.Title or "New Toggle"),
			State = (Properties.state or Properties.State or Properties.def or Properties.Def or Properties.default or Properties.Default or Color3.fromRGB(255, 255, 255)),
			Callback = (Properties.callback or Properties.Callback or Properties.callBack or Properties.CallBack or function() end),
			Content = {
				Open = false
			},
			Window = self.Window,
			Page = self.Page,
			Section = self
		}
		--
		do
			local Content_Holder = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content.Section.Holder,
				Size = UDim2.new(1, 0, 0, 8 + 10),
				ZIndex = 3
			})
			-- //
			local Content_Holder_Outline = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(12, 12, 12),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(1, -38, 0, 4),
				Size = UDim2.new(0, 17, 0, 9),
				ZIndex = 3
			})
			--
			local Content_Holder_Title = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 0),
				Size = UDim2.new(1, -41, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Title2 = utility:RenderObject("TextLabel", {
				AnchorPoint = Vector2.new(0, 0),
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Position = UDim2.new(0, 41, 0, 0),
				Size = UDim2.new(1, -41, 1, 0),
				ZIndex = 3,
				Font = "Code",
				RichText = true,
				Text = Content.Name,
				TextColor3 = Color3.fromRGB(205, 205, 205),
				TextSize = 9,
				TextStrokeTransparency = 1,
				TextTransparency = 0.5,
				TextXAlignment = "Left"
			})
			--
			local Content_Holder_Button = utility:RenderObject("TextButton", {
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder,
				Size = UDim2.new(1, 0, 1, 0),
				Text = ""
			})
			-- //
			local Holder_Outline_Frame = utility:RenderObject("Frame", {
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BackgroundTransparency = 0,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				Parent = Content_Holder_Outline,
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 1, -2),
				ZIndex = 3
			})
			-- //
			local Outline_Frame_Gradient = utility:RenderObject("UIGradient", {
				Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(140, 140, 140)),
				Enabled = true,
				Rotation = 90,
				Parent = Holder_Outline_Frame
			})
			--
			do -- // Functions
				function Content:Set(state)
					Content.State = state
					--
					Holder_Outline_Frame.BackgroundColor3 = Content.State
					--
					Content.Callback(Content:Get())
				end
				--
				function Content:Get()
					return Content.State
				end
				--
				function Content:Open()
					Content.Section:CloseContent()
					--
					local Connections = {}
					--
					local InputCheck
					--
					local Content_Open_Holder = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(0, 0, 0),
						BackgroundTransparency = 1,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Content.Section.Extra,
						Position = UDim2.new(0, (Content_Holder_Outline.AbsolutePosition.X - Content.Section.Extra.AbsolutePosition.X) / (library.Scale or 1), 0, (Content_Holder_Outline.AbsolutePosition.Y - Content.Section.Extra.AbsolutePosition.Y) / (library.Scale or 1) + 10),
						Size = UDim2.new(0, 180, 0, 195),
						ZIndex = 6
					})
					-- //
					local Open_Holder_Button = utility:RenderObject("TextButton", {
						BackgroundColor3 = Color3.fromRGB(0, 0, 0),
						BackgroundTransparency = 1,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Content_Open_Holder,
						Position = UDim2.new(0, -1, 0, -1),
						Size = UDim2.new(1, 2, 1, 2),
						Text = ""
					})
					-- //
					local Open_Holder_Outline = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(60, 60, 60),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(12, 12, 12),
						BorderMode = "Inset",
						BorderSizePixel = 1,
						Parent = Content_Open_Holder,
						Position = UDim2.new(0, 0, 0, 0),
						Size = UDim2.new(1, 0, 1, 0),
						ZIndex = 6
					})
					-- //
					local Open_Outline_Frame = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(40, 40, 40),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Open_Holder_Outline,
						Position = UDim2.new(0, 1, 0, 1),
						Size = UDim2.new(1, -2, 1, -2),
						ZIndex = 6
					})
					-- //
					local ValSat_Picker_Outline = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(12, 12, 12),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Open_Outline_Frame,
						Position = UDim2.new(0, 2, 0, 2),
						Size = UDim2.new(0, 152, 0, 152),
						ZIndex = 6
					})
					--
					local Hue_Picker_Outline = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(12, 12, 12),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Open_Outline_Frame,
						Position = UDim2.new(1, -19, 0, 2),
						Size = UDim2.new(0, 17, 0, 152),
						ZIndex = 6
					})
					--
					local Transparency_Picker_Outline = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(12, 12, 12),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = Open_Outline_Frame,
						Position = UDim2.new(0, 2, 0, 157),
						Size = UDim2.new(0, 172, 0, 14),
						ZIndex = 6
					})
					-- //
					local ValSat_Picker_Color = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(255, 0, 0),
						BackgroundTransparency = 0,
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = ValSat_Picker_Outline,
						Position = UDim2.new(0, 1, 0, 1),
						Size = UDim2.new(1, -2, 1, -2),
						ZIndex = 6
					})
					--
					local SV_White = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BorderSizePixel = 0,
						Parent = ValSat_Picker_Color,
						Size = UDim2.new(1, 0, 1, 0),
						ZIndex = 6
					})
					local SV_White_Grad = utility:RenderObject("UIGradient", {
						Parent = SV_White,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0),
							NumberSequenceKeypoint.new(1, 1)
						})
					})
					local SV_Black = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 0,
						Parent = ValSat_Picker_Color,
						Size = UDim2.new(1, 0, 1, 0),
						ZIndex = 7
					})
					local SV_Black_Grad = utility:RenderObject("UIGradient", {
						Parent = SV_Black,
						Rotation = 90,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(1, 0)
						})
					})
					local SV_Cursor = utility:RenderObject("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 1,
						Parent = ValSat_Picker_Color,
						Size = UDim2.new(0, 4, 0, 4),
						ZIndex = 8
					})
					local SV_Button = utility:RenderObject("TextButton", {
						BackgroundTransparency = 1,
						Parent = ValSat_Picker_Color,
						Size = UDim2.new(1, 0, 1, 0),
						Text = "",
						ZIndex = 9
					})
					--
					local Hue_Bar = utility:RenderObject("Frame", {
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BorderSizePixel = 0,
						Parent = Hue_Picker_Outline,
						Position = UDim2.new(0, 1, 0, 1),
						Size = UDim2.new(1, -2, 1, -2),
						ZIndex = 6
					})
					local Hue_Grad = utility:RenderObject("UIGradient", {
						Parent = Hue_Bar,
						Rotation = 90,
						Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0, 1, 1)),
							ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
							ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
							ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.50, 1, 1)),
							ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)),
							ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
							ColorSequenceKeypoint.new(1.00, Color3.fromHSV(0.999, 1, 1))
						})
					})
					local Hue_Cursor = utility:RenderObject("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BorderColor3 = Color3.fromRGB(0, 0, 0),
						BorderSizePixel = 1,
						Parent = Hue_Bar,
						Position = UDim2.new(0.5, 0, 0, 0),
						Size = UDim2.new(1, 2, 0, 3),
						ZIndex = 8
					})
					local Hue_Button = utility:RenderObject("TextButton", {
						BackgroundTransparency = 1,
						Parent = Hue_Bar,
						Size = UDim2.new(1, 0, 1, 0),
						Text = "",
						ZIndex = 9
					})
					--
					local h, s, v = Color3.toHSV(Content.State)
					local draggingSV, draggingHue = false, false
					--
					local function popupItem(class, parent, x, y, w, ht)
						local item = Instance.new(class)
						item.Position = UDim2.fromOffset(x, y)
						item.Size = UDim2.fromOffset(w, ht)
						item.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
						item.BorderColor3 = Color3.fromRGB(0, 0, 0)
						item.Font = Enum.Font.Code
						item.TextSize = 11
						item.TextColor3 = Color3.fromRGB(205, 205, 205)
						item.ZIndex = 9
						item.Parent = parent
						return item
					end
					local function infoBox(x, w)
						local box = popupItem("TextBox", Transparency_Picker_Outline, x, 1, w, 12)
						box.ClearTextOnFocus = false
						return box
					end
					local X_Box, Y_Box, Hex_Box = infoBox(1, 40), infoBox(43, 40), infoBox(85, 86)
					local Rainbow_Button = popupItem("TextButton", Open_Outline_Frame, 2, 174, 172, 15)
					--
					local function refreshInfo(col)
						-- X = 飽和度、Y = 明度 (0-100)，原點在左下角
						if not X_Box:IsFocused() then X_Box.Text = "X " .. math.floor(s * 100 + 0.5) end
						if not Y_Box:IsFocused() then Y_Box.Text = "Y " .. math.floor(v * 100 + 0.5) end
						if not Hex_Box:IsFocused() then Hex_Box.Text = "#" .. col:ToHex():upper() end
						Rainbow_Button.Text = "彩虹：" .. (Content.Rainbow and "開" or "關")
						Rainbow_Button.TextColor3 = Content.Rainbow and col or Color3.fromRGB(205, 205, 205)
					end
					--
					local function redraw(col)
						ValSat_Picker_Color.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
						SV_Cursor.Position = UDim2.new(s, 0, 1 - v, 0)
						Hue_Cursor.Position = UDim2.new(0.5, 0, h, 0)
						refreshInfo(col)
					end
					--
					local function apply()
						local col = Color3.fromHSV(h, s, v)
						redraw(col)
						Content:Set(col)
					end
					apply()
					--
					local function commitXY(box, setter)
						local n = tonumber(box.Text:match("%d+"))
						if n then setter(math.clamp(n / 100, 0, 1)) end
						apply()
					end
					Connections[#Connections + 1] = X_Box.FocusLost:Connect(function() commitXY(X_Box, function(n) s = n end) end)
					Connections[#Connections + 1] = Y_Box.FocusLost:Connect(function() commitXY(Y_Box, function(n) v = n end) end)
					Connections[#Connections + 1] = Hex_Box.FocusLost:Connect(function()
						local hex = Hex_Box.Text:gsub("[#%s]", "")
						if #hex == 6 and not hex:find("%X") then
							Content.Rainbow = false
							h, s, v = Color3.fromHex(hex):ToHSV()
						end
						apply()
					end)
					Connections[#Connections + 1] = Rainbow_Button.MouseButton1Click:Connect(function()
						Content.Rainbow = not Content.Rainbow
						apply()
					end)
					--
					local function updSV(M)
						local ap = ValSat_Picker_Color.AbsolutePosition
						local sz = ValSat_Picker_Color.AbsoluteSize
						s = math.clamp((M.X - ap.X) / sz.X, 0, 1)
						v = 1 - math.clamp((M.Y - ap.Y) / sz.Y, 0, 1)
						apply()
					end
					local function updHue(M)
						local ap = Hue_Bar.AbsolutePosition
						local sz = Hue_Bar.AbsoluteSize
						Content.Rainbow = false -- 手動選色相就停止彩虹
						h = math.clamp((M.Y - ap.Y) / sz.Y, 0, 0.999)
						apply()
					end
					--
					Connections[#Connections + 1] = SV_Button.InputBegan:Connect(function(Input) if Input.UserInputType == Enum.UserInputType.MouseButton1 then draggingSV = true; updSV(Input.Position) end end)
					Connections[#Connections + 1] = Hue_Button.InputBegan:Connect(function(Input) if Input.UserInputType == Enum.UserInputType.MouseButton1 then draggingHue = true; updHue(Input.Position) end end)
					Connections[#Connections + 1] = uis.InputChanged:Connect(function(Input)
						if Input.UserInputType == Enum.UserInputType.MouseMovement then
							if draggingSV then updSV(Input.Position) end
							if draggingHue then updHue(Input.Position) end
						end
					end)
					Connections[#Connections + 1] = uis.InputEnded:Connect(function(Input)
						if Input.UserInputType == Enum.UserInputType.MouseButton1 then
							draggingSV = false; draggingHue = false
						end
					end)
					--
					do -- // Functions
						function Content.Content:Close()
							Content.Content.Open = false
							--
							for Index, Value in pairs(Connections) do
								Value:Disconnect()
							end
							--
							InputCheck:Disconnect()
							--
							Content_Open_Holder:Remove()
							--
							function Content.Content:Refresh() end
							--
							InputCheck = nil
							Connections = nil
						end
						--
						-- 彩虹執行中讓游標和數字跟著動
						function Content.Content:Refresh(col)
							h = col:ToHSV()
							redraw(col)
						end
					end
					--
					Content.Content.Open = true
					Content.Section.Content = Content.Content
					--
					do -- // Connections
						InputCheck = utility:CreateConnection(uis.InputBegan, function(Input)
							if Content.Content.Open and Input.UserInputType == Enum.UserInputType.MouseButton1 then
								local Mouse = Input.Position
								local sp, ss = Content_Holder_Outline.AbsolutePosition, Content_Holder_Outline.AbsoluteSize
								local op, os_ = Content_Open_Holder.AbsolutePosition, Content_Open_Holder.AbsoluteSize
								local inPopup = (Mouse.X >= op.X and Mouse.X <= op.X + os_.X and Mouse.Y >= op.Y and Mouse.Y <= op.Y + os_.Y)
								local inSwatch = (Mouse.X >= sp.X - 3 and Mouse.X <= sp.X + ss.X + 3 and Mouse.Y >= sp.Y - 3 and Mouse.Y <= sp.Y + ss.Y + 3)
								if not inPopup and not inSwatch then
									Content.Section:CloseContent()
								end
							end
						end)
					end
				end
			end
			--
			-- 彩虹：面板關閉後也持續，6 秒轉一圈
			Content.Rainbow = false
			utility:CreateConnection(game:GetService("RunService").Heartbeat, function()
				if not Content.Rainbow then return end
				local _, sat, val = Content.State:ToHSV()
				local col = Color3.fromHSV((os.clock() / 6) % 1, math.max(sat, 0.4), math.max(val, 0.4))
				Content:Set(col)
				if Content.Content.Open then Content.Content:Refresh(col) end
			end)
			--
			do -- // Connections
				utility:CreateConnection(Content_Holder_Button.MouseButton1Click, function(Input)
					if Content.Content.Open then
						Content.Section:CloseContent()
					else
						Content:Open()
					end
				end)
				--
				utility:CreateConnection(Content_Holder_Button.MouseEnter, function(Input)
					Outline_Frame_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(180, 180, 180))
				end)
				--
				utility:CreateConnection(Content_Holder_Button.MouseLeave, function(Input)
					Outline_Frame_Gradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(140, 140, 140))
				end)
			end
			--
			Content:Set(Content.State)
			Content.Holder = Content_Holder
			Content.Swatch = Content_Holder_Outline
			Content.Button = Content_Holder_Button
		end
		--
		return Content
	end
end

-- [[ // 文字框、按鈕與控制項登記（給設定檔存讀用） // ]]
local function smallText(class, parent, x, y, w, h)
	local item = Instance.new(class)
	item.Position = UDim2.new(0, x, 0, y)
	item.Size = UDim2.new(1, w, 0, h)
	item.Font = Enum.Font.Code
	item.TextSize = 11
	item.TextColor3 = Color3.fromRGB(205, 205, 205)
	item.ZIndex = 4
	item.Parent = parent
	return item
end

local function row(section, height)
	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.Size = UDim2.new(1, 0, 0, height)
	frame.ZIndex = 3
	frame.Parent = section.Holder
	return frame
end

function sections:CreateTextbox(Properties)
	local Content = { Name = Properties.Name, State = Properties.State or "", Callback = Properties.Callback or function() end }
	local frame = row(self, 34)
	local label = smallText("TextLabel", frame, 41, 0, -61, 14)
	label.BackgroundTransparency = 1
	label.TextSize = 9
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Text = Content.Name
	local box = smallText("TextBox", frame, 41, 15, -61, 16)
	box.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	box.BorderColor3 = Color3.fromRGB(0, 0, 0)
	box.ClearTextOnFocus = false
	box.ClipsDescendants = true
	function Content:Set(value)
		Content.State = tostring(value)
		box.Text = Content.State
		Content.Callback(Content.State)
	end
	function Content:Get() return Content.State end
	utility:CreateConnection(box.FocusLost, function() Content:Set(box.Text) end)
	Content:Set(Content.State)
	return Content
end

-- Confirm = true 時要連按兩次
function sections:CreateButton(Properties)
	local name, callback = Properties.Name, Properties.Callback or function() end
	local button = smallText("TextButton", row(self, 22), 41, 3, -61, 16)
	button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	button.BorderColor3 = Color3.fromRGB(0, 0, 0)
	button.Text = name
	local armed = 0
	utility:CreateConnection(button.MouseButton1Click, function()
		if Properties.Confirm and os.clock() - armed > 3 then
			armed = os.clock()
			button.Text = "再按一次確認"
			task.delay(3, function() if os.clock() - armed >= 3 then button.Text = name end end)
			return
		end
		armed = 0
		button.Text = name
		callback()
	end)
	return { Name = name }
end

library.Registry = {}
for _, kind in ipairs({ "Toggle", "Slider", "Dropdown", "Colorpicker", "Textbox", "Keybind", "Multibox" }) do
	local original = sections["Create" .. kind]
	sections["Create" .. kind] = function(self, Properties)
		local content = original(self, Properties)
		if not Properties.NoSave then
			local base = self.Name .. "/" .. kind .. "/" .. tostring(Properties.Name)
			local key, n = base, 1
			while library.Registry[key] do n += 1 key = base .. "#" .. n end
			library.Registry[key] = { kind = kind, content = content }
		end
		return content
	end
end

-- UI 使用範例（需先有上面的 UI.lua 內容）
-- 把 UI.lua 放進 ModuleScript，在 LocalScript 裡 require

local window = library:CreateWindow({})
-- 視覺分類：天使光環（只在自己的畫面上顯示的裝飾特效）
local aura = (function()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local AuraEngine = {}

local state = {
    loaded = false,
    tree = nil,         
    instances = {},      
    baseValues = {},     
    roots = {},      
    rig = nil,       
    currentName = nil,
    connections = {},
}

local BONE_MAP = {
    Head = { "Head" },
    UpperTorso = { "UpperTorso", "Torso" },
    LowerTorso = { "LowerTorso" },
    RightUpperArm = { "RightUpperArm", "Right Arm" },
    RightLowerArm = { "RightLowerArm", "Right Arm" },
    RightHand = { "RightHand", "Right Arm" },
    LeftUpperArm = { "LeftUpperArm", "Left Arm" },
    LeftLowerArm = { "LeftLowerArm", "Left Arm" },
    LeftHand = { "LeftHand", "Left Arm" },
    RightUpperLeg = { "RightUpperLeg", "Right Leg" },
    RightLowerLeg = { "RightLowerLeg", "Right Leg" },
    LeftUpperLeg = { "LeftUpperLeg", "Left Leg" },
    LeftLowerLeg = { "LeftLowerLeg", "Left Leg" },
    HumanoidRootPart = { "HumanoidRootPart" },
    Torso = { "Torso", "UpperTorso" },
}

local function newInstance(className)
    local ok, inst = pcall(function() return Instance.new(className) end)
    if not ok or not inst then return nil end
    return inst
end

local function resolveEnum(value, enumType)
    if type(value) ~= "string" then return value end
    local short = value:match("^Enum%.[^.]+%.(.+)$")
    if not short then return value end
    local enum = enumType
    if not enum then
        enum = Enum
        for part in value:gmatch("Enum%.([^.]+)") do
            enum = enum[part]
            if not enum then break end
        end
    end
    if type(enum) == "table" then
        local v = enum[short]
        if v ~= nil then return v end
    end
    return value
end

local function applyProp(inst, key, value)
    local enumType
    if key == "Material" then
        enumType = Enum.Material
    elseif key == "Shape" and inst:IsA("BasePart") then
        enumType = Enum.PartType
    elseif key == "Shape" and inst:IsA("ParticleEmitter") then
        enumType = Enum.ParticleEmitterShape
    elseif key == "ShapeInOut" then
        enumType = Enum.ParticleEmitterShapeInOut
    elseif key == "ShapeStyle" then
        enumType = Enum.ParticleEmitterShapeStyle
    elseif key == "EmissionDirection" then
        enumType = Enum.NormalId
    elseif key == "Orientation" then
        enumType = Enum.ParticleOrientation
    elseif key == "FlipbookLayout" then
        enumType = Enum.ParticleFlipbookLayout
    elseif key == "FlipbookMode" then
        enumType = Enum.ParticleFlipbookMode
    elseif key == "TextureMode" then
        enumType = Enum.TextureMode
    end

    local resolved = resolveEnum(value, enumType)
    local ok = pcall(function() inst[key] = resolved end)
    return ok
end

local function resolveBone(node)
    local candidates = BONE_MAP[node.name]
    if not candidates then return nil end
    for _, name in ipairs(candidates) do
        local found = state.rig:FindFirstChild(name)
        if found and found:IsA("BasePart") then return found end
    end
    return nil
end

local function weldToBone(part, bone)
    if not (part and bone) then return false end

    if not part.Parent then
        part.Parent = bone
    end

    local weld = Instance.new("WeldConstraint")
    weld.Part0 = part
    weld.Part1 = bone
    weld.Parent = part

    return true
end

function AuraEngine.Load(tree, character)
    AuraEngine.Unload()

    if type(tree) ~= "table" then
        warn("[aura] invalid tree")
        return false
    end

    state.tree = tree
    state.rig = character or (Players.LocalPlayer and Players.LocalPlayer.Character)
    if not state.rig then
        warn("[aura] no character available")
        return false
    end

    local nodes = tree.nodes or {}

    local byId = {}
    for _, node in ipairs(nodes) do
        byId[node.id] = node
    end

    for _, node in ipairs(nodes) do
        local inst = newInstance(node.class)
        if not inst then
            warn("[aura] could not create " .. node.class .. " id=" .. tostring(node.id))
            continue
        end

        local props = node.props or {}
        local base = {}
        for key, value in pairs(props) do
            if key ~= "CFrame" then
                applyProp(inst, key, value)
                if type(value) == "number" then
                    base[key] = value
                elseif type(value) == "table" and value.Min and value.Max then
                    base[key] = { Min = value.Min, Max = value.Max }
                end
            end
        end

        state.instances[node.id] = inst
        state.baseValues[inst] = base
    end

    for _, node in ipairs(nodes) do
        local inst = state.instances[node.id]
        if not inst then continue end

        if node.parent == 0 then

            local bone = resolveBone(node)
            if bone then
                inst.Name = "AuraRoot_" .. node.name

                inst.CanCollide = false
                inst.CanTouch = false
                inst.CanQuery = false
                inst.Massless = true
                inst.CastShadow = false
                inst.Transparency = 1

                inst.CFrame = bone.CFrame
                inst.Parent = bone
                weldToBone(inst, bone)

                state.roots[node.id] = inst
            end
        else
            local parentNode = byId[node.parent]
            local parentInst = state.instances[node.parent]

            if inst:IsA("Attachment") and parentNode and parentNode.class == "Attachment" then
            
                local topNode = parentNode
                while topNode do
                    local up = byId[topNode.parent]
                    if not up or up.class ~= "Attachment" then break end
                    topNode = up
                end

              
                local partNode = topNode and byId[topNode.parent]
                if partNode and partNode.class ~= "Attachment" then
                    parentInst = state.instances[partNode.id]
                    state.lifted = (state.lifted or 0) + 1
                end
            end

            if parentInst then
                inst.Parent = parentInst
            end
        end
    end


    for _, link in ipairs(tree.links or {}) do
        local beam = state.instances[link[1]]
        local a0 = state.instances[link[2]]
        local a1 = state.instances[link[3]]
        if beam and a0 and a1 then
            local ok = pcall(function()
                beam.Attachment0 = a0
                beam.Attachment1 = a1
            end)
            if not ok then warn("[aura] link failed: " .. tostring(link[1])) end
        end
    end

    for _, node in ipairs(nodes) do
        local inst = state.instances[node.id]
        if inst and inst:IsA("Attachment") then
            local props = node.props or {}
            if props.CFrame then
                pcall(function() inst.CFrame = props.CFrame end)
            end
        end
    end

    state.loaded = true
    state.currentName = tree.name

    local live = 0
    for _, inst in pairs(state.instances) do
        if inst and inst.Parent then live = live + 1 end
    end
    local rootCount = 0
    for _ in pairs(state.roots) do rootCount = rootCount + 1 end

    print(("[aura] loaded: %s | nodes=%d | live=%d | roots=%d | lifted=%d"):format(
        tostring(tree.name), #nodes, live, rootCount, state.lifted or 0))

    if rootCount == 0 then
        warn("[aura] no root could be attached to a bone (check the character rig)")
    end

    return true
end

function AuraEngine.Unload()
    for _, inst in pairs(state.instances) do
        if inst and inst.Parent then pcall(function() inst:Destroy() end) end
    end
    for _, anchor in pairs(state.roots) do
        if anchor and anchor.Parent then pcall(function() anchor:Destroy() end) end
    end
    for _, c in pairs(state.connections) do
        pcall(function() c:Disconnect() end)
    end

    state.instances = {}
    state.baseValues = {}
    state.roots = {}
    state.connections = {}
    state.tree = nil
    state.loaded = false
    state.currentName = nil
end

function AuraEngine.IsLoaded() return state.loaded end
function AuraEngine.Current() return state.currentName end

function AuraEngine.GetInstances()
    local out = {}
    for _, inst in pairs(state.instances) do
        if inst and inst.Parent then out[#out + 1] = inst end
    end
    return out
end

function AuraEngine.GetBase(inst, prop)
    if not inst then return nil end
    local entry = state.baseValues[inst]
    if entry and entry[prop] ~= nil then return entry[prop] end
    local current = inst[prop]
    if type(current) == "table" and current.Min and current.Max then
        return { Min = current.Min, Max = current.Max }
    end
    if type(current) == "number" then return current end
    return nil
end

function AuraEngine.ScaleProp(inst, prop, factor)
    if not inst then return end
    local base = state.baseValues[inst]
    local original = base and base[prop]
    if original == nil then return end
    pcall(function() inst[prop] = original * factor end)
end

function AuraEngine.AutoLoad(tree)
    local function onChar(char)
        if not char then return end
        char:WaitForChild("HumanoidRootPart", 10)
        task.wait(0.3)
        AuraEngine.Load(tree, char)
    end

    local player = Players.LocalPlayer
    if not player then return end
    if player.Character then onChar(player.Character) end

    local conn = player.CharacterAdded:Connect(onChar)
    state.connections[#state.connections + 1] = conn
end

local TREE = {
name = "angel",
nodes = {
{ id = 1, parent = 0, class = "Part", name = "Head", props = {
Size = Vector3.new(2, 1, 1),
Color = Color3.fromRGB(127, 127, 127),
Material = Enum.Material.Plastic,
Transparency = 1,
Reflectance = 0,
CastShadow = true,
Shape = Enum.PartType.Block,
Anchored = false,
CanCollide = true,
CanQuery = true,
CanTouch = true,
Massless = false,
CFrame = CFrame.new(158.375, -210.449, 49.5779, -1, 0, 0, 0, 1, 0, 0, 0, -1),
} },
{ id = 2, parent = 1, class = "Attachment", name = "Halo", props = {
CFrame = CFrame.new(-0.25, 0.933013, 0.25882, 0.965932, -0.249973, 0.0670034, 0.258797, 0.933026, -0.249973, -2.93739e-05, 0.258797, 0.965932),
Visible = false,
} },
{ id = 3, parent = 2, class = "ParticleEmitter", name = "Ring2", props = {
Acceleration = Vector3.new(0, 0, 0),
Brightness = 2,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
Drag = 0,
EmissionDirection = Enum.NormalId.Top,
Enabled = true,
FlipbookFramerate = NumberRange.new(1, 1),
FlipbookLayout = Enum.ParticleFlipbookLayout.None,
FlipbookMode = Enum.ParticleFlipbookMode.Loop,
FlipbookStartRandom = false,
Lifetime = NumberRange.new(1, 1),
LightEmission = 1,
LightInfluence = 0,
LockedToPart = true,
Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
Rate = 7,
RotSpeed = NumberRange.new(-400, 400),
Rotation = NumberRange.new(0, 360),
Shape = Enum.ParticleEmitterShape.Box,
ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
ShapePartial = 1,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 3, 0) }),
SpreadAngle = Vector2.new(5, 5),
Speed = NumberRange.new(0.001, 0.001),
Squash = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0, 0) }),
Texture = "rbxassetid://8819682608",
TimeScale = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.2, 0, 0), NumberSequenceKeypoint.new(0.8, 0, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
VelocityInheritance = 0,
VelocitySpread = 5,
WindAffectsDrag = false,
ZOffset = 0,
} },
{ id = 4, parent = 2, class = "ParticleEmitter", name = "Ring1", props = {
Acceleration = Vector3.new(0, 0, 0),
Brightness = 2,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
Drag = 0,
EmissionDirection = Enum.NormalId.Top,
Enabled = true,
FlipbookFramerate = NumberRange.new(1, 1),
FlipbookLayout = Enum.ParticleFlipbookLayout.None,
FlipbookMode = Enum.ParticleFlipbookMode.Loop,
FlipbookStartRandom = false,
Lifetime = NumberRange.new(1, 1),
LightEmission = 1,
LightInfluence = 0,
LockedToPart = true,
Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
Rate = 7,
RotSpeed = NumberRange.new(-400, 400),
Rotation = NumberRange.new(0, 360),
Shape = Enum.ParticleEmitterShape.Box,
ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
ShapePartial = 1,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 3, 0) }),
SpreadAngle = Vector2.new(5, 5),
Speed = NumberRange.new(0.001, 0.001),
Squash = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0, 0) }),
Texture = "rbxassetid://8819682608",
TimeScale = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.2, 0, 0), NumberSequenceKeypoint.new(0.8, 0, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
VelocityInheritance = 0,
VelocitySpread = 5,
WindAffectsDrag = false,
ZOffset = 0,
} },
{ id = 5, parent = 0, class = "Part", name = "RightUpperArm", props = {
Size = Vector3.new(1, 2, 1),
Color = Color3.fromRGB(127, 127, 127),
Material = Enum.Material.Plastic,
Transparency = 1,
Reflectance = 0,
CastShadow = true,
Shape = Enum.PartType.Block,
Anchored = false,
CanCollide = false,
CanQuery = true,
CanTouch = true,
Massless = false,
CFrame = CFrame.new(156.875, -211.949, 49.5779, -1, 0, 0, 0, 1, 0, 0, 0, -1),
} },
{ id = 6, parent = 5, class = "Attachment", name = "Beam1", props = {
CFrame = CFrame.new(0.5, -1, 0, 1, 0, -0, 0, 0, 1, 0, -1, 0),
Visible = false,
} },
{ id = 7, parent = 6, class = "Beam", name = "Beam", props = {
Brightness = 10,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
CurveSize0 = 0,
CurveSize1 = 0,
Enabled = true,
FaceCamera = false,
LightEmission = 1,
LightInfluence = 0,
Segments = 10,
Texture = "http://www.roblox.com/asset/?id=5059527230",
TextureLength = 0.1,
TextureMode = Enum.TextureMode.Stretch,
TextureSpeed = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
Width0 = 2,
Width1 = 2,
ZOffset = 0.1,
} },
{ id = 8, parent = 6, class = "Attachment", name = "Attachment", props = {
CFrame = CFrame.new(0, 0, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 9, parent = 5, class = "Attachment", name = "Beam3", props = {
CFrame = CFrame.new(0, -1, -0.5, 0, -1, 0, 0, 0, 1, -1, 0, 0),
Visible = false,
} },
{ id = 10, parent = 9, class = "Beam", name = "Beam", props = {
Brightness = 10,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
CurveSize0 = 0,
CurveSize1 = 0,
Enabled = true,
FaceCamera = false,
LightEmission = 1,
LightInfluence = 0,
Segments = 10,
Texture = "http://www.roblox.com/asset/?id=5059527230",
TextureLength = 0.1,
TextureMode = Enum.TextureMode.Stretch,
TextureSpeed = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
Width0 = 2,
Width1 = 2,
ZOffset = 0.1,
} },
{ id = 11, parent = 9, class = "Attachment", name = "Attachment", props = {
CFrame = CFrame.new(0, 0, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 12, parent = 5, class = "Attachment", name = "Beam2", props = {
CFrame = CFrame.new(-0.5, -1, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0),
Visible = false,
} },
{ id = 13, parent = 12, class = "Beam", name = "Beam", props = {
Brightness = 10,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
CurveSize0 = 0,
CurveSize1 = 0,
Enabled = true,
FaceCamera = false,
LightEmission = 1,
LightInfluence = 0,
Segments = 10,
Texture = "http://www.roblox.com/asset/?id=5059527230",
TextureLength = 0.1,
TextureMode = Enum.TextureMode.Stretch,
TextureSpeed = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
Width0 = 2,
Width1 = 2,
ZOffset = 0.1,
} },
{ id = 14, parent = 12, class = "Attachment", name = "Attachment", props = {
CFrame = CFrame.new(0, 0, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 15, parent = 5, class = "Attachment", name = "Beam4", props = {
CFrame = CFrame.new(0, -1, 0.5, 0, 1, 0, 0, 0, 1, 1, 0, 0),
Visible = false,
} },
{ id = 16, parent = 15, class = "Attachment", name = "Attachment", props = {
CFrame = CFrame.new(0, 0, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 17, parent = 15, class = "Beam", name = "Beam", props = {
Brightness = 10,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
CurveSize0 = 0,
CurveSize1 = 0,
Enabled = true,
FaceCamera = false,
LightEmission = 1,
LightInfluence = 0,
Segments = 10,
Texture = "http://www.roblox.com/asset/?id=5059527230",
TextureLength = 0.1,
TextureMode = Enum.TextureMode.Stretch,
TextureSpeed = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
Width0 = 2,
Width1 = 2,
ZOffset = 0.1,
} },
{ id = 18, parent = 0, class = "Part", name = "UpperTorso", props = {
Size = Vector3.new(2, 2, 1),
Color = Color3.fromRGB(127, 127, 127),
Material = Enum.Material.Plastic,
Transparency = 1,
Reflectance = 0,
CastShadow = true,
Shape = Enum.PartType.Block,
Anchored = false,
CanCollide = true,
CanQuery = true,
CanTouch = true,
Massless = false,
CFrame = CFrame.new(158.375, -211.949, 49.5779, -1, 0, 0, 0, 1, 0, 0, 0, -1),
} },
{ id = 19, parent = 18, class = "Attachment", name = "Center", props = {
CFrame = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 20, parent = 19, class = "ParticleEmitter", name = "Ambient", props = {
Acceleration = Vector3.new(0, 0, 0),
Brightness = 2,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
Drag = 0,
EmissionDirection = Enum.NormalId.Top,
Enabled = true,
FlipbookFramerate = NumberRange.new(1, 1),
FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
FlipbookStartRandom = false,
Lifetime = NumberRange.new(2, 2),
LightEmission = 1,
LightInfluence = 0,
LockedToPart = true,
Orientation = Enum.ParticleOrientation.FacingCamera,
Rate = 5,
RotSpeed = NumberRange.new(0, 0),
Rotation = NumberRange.new(0, 360),
Shape = Enum.ParticleEmitterShape.Box,
ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
ShapePartial = 1,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 4, 0) }),
SpreadAngle = Vector2.new(180, 180),
Speed = NumberRange.new(0.5, 0.5),
Squash = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0, 0) }),
Texture = "rbxassetid://11402221943",
TimeScale = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
VelocityInheritance = 0,
VelocitySpread = 180,
WindAffectsDrag = false,
ZOffset = 0,
} },
{ id = 21, parent = 18, class = "Attachment", name = "LeftWing", props = {
CFrame = CFrame.new(-2, 0.5, 1, 0.96593, 0, 0.258805, 0, 1, -0, -0.258805, 0, 0.96593),
Visible = false,
} },
{ id = 22, parent = 21, class = "ParticleEmitter", name = "Wing", props = {
Acceleration = Vector3.new(0, 0, 0),
Brightness = 1,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
Drag = 0,
EmissionDirection = Enum.NormalId.Back,
Enabled = true,
FlipbookFramerate = NumberRange.new(1, 1),
FlipbookLayout = Enum.ParticleFlipbookLayout.None,
FlipbookMode = Enum.ParticleFlipbookMode.Loop,
FlipbookStartRandom = false,
Lifetime = NumberRange.new(1, 1),
LightEmission = 1,
LightInfluence = 0,
LockedToPart = true,
Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
Rate = 4,
RotSpeed = NumberRange.new(0, 0),
Rotation = NumberRange.new(-15, -15),
Shape = Enum.ParticleEmitterShape.Box,
ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
ShapePartial = 1,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2.75, 0), NumberSequenceKeypoint.new(1, 3.5, 0) }),
SpreadAngle = Vector2.new(0, 0),
Speed = NumberRange.new(0.05, 0.05),
Squash = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0, 0) }),
Texture = "http://www.roblox.com/asset/?id=13267054240",
TimeScale = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.944444, 0), NumberSequenceKeypoint.new(0.2, 0, 0), NumberSequenceKeypoint.new(0.8, 0, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
VelocityInheritance = 0,
VelocitySpread = 0,
WindAffectsDrag = false,
ZOffset = 0,
} },
{ id = 23, parent = 18, class = "Attachment", name = "RightWing", props = {
CFrame = CFrame.new(2, 0.5, 1, 0.96593, 0, -0.258805, 0, 1, 0, 0.258805, 0, 0.96593),
Visible = false,
} },
{ id = 24, parent = 23, class = "ParticleEmitter", name = "Wing", props = {
Acceleration = Vector3.new(0, 0, 0),
Brightness = 1,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
Drag = 0,
EmissionDirection = Enum.NormalId.Front,
Enabled = true,
FlipbookFramerate = NumberRange.new(1, 1),
FlipbookLayout = Enum.ParticleFlipbookLayout.None,
FlipbookMode = Enum.ParticleFlipbookMode.Loop,
FlipbookStartRandom = false,
Lifetime = NumberRange.new(1, 1),
LightEmission = 1,
LightInfluence = 0,
LockedToPart = true,
Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
Rate = 4,
RotSpeed = NumberRange.new(0, 0),
Rotation = NumberRange.new(-15, -15),
Shape = Enum.ParticleEmitterShape.Box,
ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
ShapePartial = 1,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2.75, 0), NumberSequenceKeypoint.new(1, 3.5, 0) }),
SpreadAngle = Vector2.new(0, 0),
Speed = NumberRange.new(0.05, 0.05),
Squash = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0, 0) }),
Texture = "http://www.roblox.com/asset/?id=13267054240",
TimeScale = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.944444, 0), NumberSequenceKeypoint.new(0.2, 0, 0), NumberSequenceKeypoint.new(0.8, 0, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
VelocityInheritance = 0,
VelocitySpread = 0,
WindAffectsDrag = false,
ZOffset = 0,
} },
{ id = 25, parent = 0, class = "Part", name = "LeftUpperArm", props = {
Size = Vector3.new(1, 2, 1),
Color = Color3.fromRGB(127, 127, 127),
Material = Enum.Material.Plastic,
Transparency = 1,
Reflectance = 0,
CastShadow = true,
Shape = Enum.PartType.Block,
Anchored = false,
CanCollide = false,
CanQuery = true,
CanTouch = true,
Massless = false,
CFrame = CFrame.new(159.875, -211.949, 49.5779, -1, 0, 0, 0, 1, 0, 0, 0, -1),
} },
{ id = 26, parent = 25, class = "Attachment", name = "Beam3", props = {
CFrame = CFrame.new(0, -1, -0.5, 0, -1, 0, 0, 0, 1, -1, 0, 0),
Visible = false,
} },
{ id = 27, parent = 26, class = "Attachment", name = "Attachment", props = {
CFrame = CFrame.new(0, 0, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 28, parent = 26, class = "Beam", name = "Beam", props = {
Brightness = 10,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
CurveSize0 = 0,
CurveSize1 = 0,
Enabled = true,
FaceCamera = false,
LightEmission = 1,
LightInfluence = 0,
Segments = 10,
Texture = "http://www.roblox.com/asset/?id=5059527230",
TextureLength = 0.1,
TextureMode = Enum.TextureMode.Stretch,
TextureSpeed = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
Width0 = 2,
Width1 = 2,
ZOffset = 0.1,
} },
{ id = 29, parent = 25, class = "Attachment", name = "Beam4", props = {
CFrame = CFrame.new(0, -1, 0.5, 0, 1, 0, 0, 0, 1, 1, 0, 0),
Visible = false,
} },
{ id = 30, parent = 29, class = "Beam", name = "Beam", props = {
Brightness = 10,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
CurveSize0 = 0,
CurveSize1 = 0,
Enabled = true,
FaceCamera = false,
LightEmission = 1,
LightInfluence = 0,
Segments = 10,
Texture = "http://www.roblox.com/asset/?id=5059527230",
TextureLength = 0.1,
TextureMode = Enum.TextureMode.Stretch,
TextureSpeed = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
Width0 = 2,
Width1 = 2,
ZOffset = 0.1,
} },
{ id = 31, parent = 29, class = "Attachment", name = "Attachment", props = {
CFrame = CFrame.new(0, 0, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 32, parent = 25, class = "Attachment", name = "Beam2", props = {
CFrame = CFrame.new(-0.5, -1, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0),
Visible = false,
} },
{ id = 33, parent = 32, class = "Attachment", name = "Attachment", props = {
CFrame = CFrame.new(0, 0, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 34, parent = 32, class = "Beam", name = "Beam", props = {
Brightness = 10,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
CurveSize0 = 0,
CurveSize1 = 0,
Enabled = true,
FaceCamera = false,
LightEmission = 1,
LightInfluence = 0,
Segments = 10,
Texture = "http://www.roblox.com/asset/?id=5059527230",
TextureLength = 0.1,
TextureMode = Enum.TextureMode.Stretch,
TextureSpeed = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
Width0 = 2,
Width1 = 2,
ZOffset = 0.1,
} },
{ id = 35, parent = 25, class = "Attachment", name = "Beam1", props = {
CFrame = CFrame.new(0.5, -1, 0, 1, 0, -0, 0, 0, 1, 0, -1, 0),
Visible = false,
} },
{ id = 36, parent = 35, class = "Beam", name = "Beam", props = {
Brightness = 10,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
CurveSize0 = 0,
CurveSize1 = 0,
Enabled = true,
FaceCamera = false,
LightEmission = 1,
LightInfluence = 0,
Segments = 10,
Texture = "http://www.roblox.com/asset/?id=5059527230",
TextureLength = 0.1,
TextureMode = Enum.TextureMode.Stretch,
TextureSpeed = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
Width0 = 2,
Width1 = 2,
ZOffset = 0.1,
} },
{ id = 37, parent = 35, class = "Attachment", name = "Attachment", props = {
CFrame = CFrame.new(0, 0, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 38, parent = 0, class = "Part", name = "RightUpperLeg", props = {
Size = Vector3.new(1, 2, 1),
Color = Color3.fromRGB(127, 127, 127),
Material = Enum.Material.Plastic,
Transparency = 1,
Reflectance = 0,
CastShadow = true,
Shape = Enum.PartType.Block,
Anchored = false,
CanCollide = false,
CanQuery = true,
CanTouch = true,
Massless = false,
CFrame = CFrame.new(157.875, -213.949, 49.5779, -1, 0, 0, 0, 1, 0, 0, 0, -1),
} },
{ id = 39, parent = 0, class = "Part", name = "HumanoidRootPart", props = {
Size = Vector3.new(2, 2, 1),
Color = Color3.fromRGB(163, 162, 165),
Material = Enum.Material.Plastic,
Transparency = 1,
Reflectance = 0,
CastShadow = true,
Shape = Enum.PartType.Block,
Anchored = false,
CanCollide = false,
CanQuery = true,
CanTouch = true,
Massless = false,
CFrame = CFrame.new(158.375, -211.949, 49.5779, -1, 0, 0, 0, 1, 0, 0, 0, -1),
} },
{ id = 40, parent = 39, class = "Attachment", name = "Floor", props = {
CFrame = CFrame.new(0, -2.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
Visible = false,
} },
{ id = 41, parent = 40, class = "ParticleEmitter", name = "Ambient1", props = {
Acceleration = Vector3.new(0, 0, 0),
Brightness = 2,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
Drag = 0,
EmissionDirection = Enum.NormalId.Top,
Enabled = true,
FlipbookFramerate = NumberRange.new(1, 1),
FlipbookLayout = Enum.ParticleFlipbookLayout.None,
FlipbookMode = Enum.ParticleFlipbookMode.Loop,
FlipbookStartRandom = false,
Lifetime = NumberRange.new(2, 2),
LightEmission = 1,
LightInfluence = 0,
LockedToPart = true,
Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
Rate = 20,
RotSpeed = NumberRange.new(-40, 40),
Rotation = NumberRange.new(0, 360),
Shape = Enum.ParticleEmitterShape.Box,
ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
ShapePartial = 1,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.3, 2, 0), NumberSequenceKeypoint.new(0.6, 5, 0), NumberSequenceKeypoint.new(0.8, 8, 0), NumberSequenceKeypoint.new(1, 12, 0) }),
SpreadAngle = Vector2.new(0.001, 0.001),
Speed = NumberRange.new(0.001, 0.001),
Squash = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0, 0.2) }),
Texture = "rbxassetid://7216855136",
TimeScale = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.2, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
VelocityInheritance = 0,
VelocitySpread = 0.001,
WindAffectsDrag = false,
ZOffset = 0,
} },
{ id = 42, parent = 40, class = "ParticleEmitter", name = "Ambient2", props = {
Acceleration = Vector3.new(0, 0, 0),
Brightness = 2,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
Drag = 0,
EmissionDirection = Enum.NormalId.Top,
Enabled = true,
FlipbookFramerate = NumberRange.new(1, 1),
FlipbookLayout = Enum.ParticleFlipbookLayout.None,
FlipbookMode = Enum.ParticleFlipbookMode.Loop,
FlipbookStartRandom = false,
Lifetime = NumberRange.new(2, 2),
LightEmission = 1,
LightInfluence = 0,
LockedToPart = true,
Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
Rate = 20,
RotSpeed = NumberRange.new(-600, 600),
Rotation = NumberRange.new(0, 360),
Shape = Enum.ParticleEmitterShape.Box,
ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
ShapePartial = 1,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.3, 1, 0), NumberSequenceKeypoint.new(0.6, 2.5, 0), NumberSequenceKeypoint.new(0.8, 4, 0), NumberSequenceKeypoint.new(1, 6, 0) }),
SpreadAngle = Vector2.new(0.001, 0.001),
Speed = NumberRange.new(0.001, 0.001),
Squash = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0, 0.2) }),
Texture = "https://assetgame.roblox.com/asset/?id=12713358087&assetName=crescent",
TimeScale = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
VelocityInheritance = 0,
VelocitySpread = 0.001,
WindAffectsDrag = false,
ZOffset = 0,
} },
{ id = 43, parent = 40, class = "ParticleEmitter", name = "Stars", props = {
Acceleration = Vector3.new(0, 0, 0),
Brightness = 2,
Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(133, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)) }),
Drag = 0,
EmissionDirection = Enum.NormalId.Top,
Enabled = true,
FlipbookFramerate = NumberRange.new(1, 1),
FlipbookLayout = Enum.ParticleFlipbookLayout.None,
FlipbookMode = Enum.ParticleFlipbookMode.Loop,
FlipbookStartRandom = false,
Lifetime = NumberRange.new(2, 2),
LightEmission = 1,
LightInfluence = 0,
LockedToPart = true,
Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
Rate = 20,
RotSpeed = NumberRange.new(-30, 30),
Rotation = NumberRange.new(0, 360),
Shape = Enum.ParticleEmitterShape.Box,
ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
ShapePartial = 1,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.3, 1, 0), NumberSequenceKeypoint.new(0.6, 2.5, 0), NumberSequenceKeypoint.new(0.8, 4, 0), NumberSequenceKeypoint.new(1, 6, 0) }),
SpreadAngle = Vector2.new(0.001, 0.001),
Speed = NumberRange.new(0.001, 0.001),
Squash = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 2, 0) }),
Texture = "rbxassetid://7216849325",
TimeScale = 1,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.6, 0.2, 0), NumberSequenceKeypoint.new(1, 1, 0) }),
VelocityInheritance = 0,
VelocitySpread = 0.001,
WindAffectsDrag = false,
ZOffset = 0,
} },
{ id = 44, parent = 0, class = "Part", name = "LeftUpperLeg", props = {
Size = Vector3.new(1, 2, 1),
Color = Color3.fromRGB(127, 127, 127),
Material = Enum.Material.Plastic,
Transparency = 1,
Reflectance = 0,
CastShadow = true,
Shape = Enum.PartType.Block,
Anchored = false,
CanCollide = false,
CanQuery = true,
CanTouch = true,
Massless = false,
CFrame = CFrame.new(158.875, -213.949, 49.5779, -1, 0, 0, 0, 1, 0, 0, 0, -1),
} },
},
links = {
{ 7, 6, 8 },
{ 10, 9, 11 },
{ 13, 12, 14 },
{ 17, 15, 16 },
{ 28, 26, 27 },
{ 30, 29, 31 },
{ 34, 32, 33 },
{ 36, 35, 37 },
},
}

return { Engine = AuraEngine, Tree = TREE }
end)()
local player = game:GetService("Players").LocalPlayer
local auraOn, auraConn = false, nil
local auraColor = Color3.fromRGB(133, 220, 255) -- 原本的淡藍色

-- 漸變：光環顏色 → 第二色 → 光環顏色，一個週期幾秒
local auraFade, auraColor2, auraPeriod, fadeConn = false, Color3.new(1, 1, 1), 3, nil

-- 腳下的地面光暈（三個平鋪在地上的粒子）。深色時用一般混色會疊成一塊黑、邊緣一格一格，
-- 所以深色時調淡（黑色剩四分之一）
local GROUND = { ["7216855136"] = true, ["12713358087"] = true, ["7216849325"] = true }
local groundOriginal = setmetatable({}, { __mode = "k" })

local function fadeGround(emitter, strength)
	groundOriginal[emitter] = groundOriginal[emitter] or emitter.Transparency
	local keypoints = {}
	for i, k in ipairs(groundOriginal[emitter].Keypoints) do
		keypoints[i] = NumberSequenceKeypoint.new(k.Time, 1 - (1 - k.Value) * strength, k.Envelope * strength)
	end
	emitter.Transparency = NumberSequence.new(keypoints)
end

-- 整體配色：光環、尾流、頭部尾線共用兩個顏色和同一個節拍，一起在主色和副色間流動
local syncOn, syncStart, syncPeriod, syncConn = false, 0, 4, nil
local syncA, syncB = Color3.fromRGB(133, 220, 255), Color3.fromRGB(190, 120, 255)

local function syncColor(time)
	return syncA:Lerp(syncB, (1 - math.cos((time - syncStart) / syncPeriod * math.pi * 2)) / 2)
end

-- 尾流上每一段沿用它產生那一刻的顏色，看起來是顏色順著尾巴往後流
local function syncSequence(lifetime)
	local now, keys = os.clock(), {}
	for i = 0, 6 do
		keys[i + 1] = ColorSequenceKeypoint.new(i / 6, syncColor(now - i / 6 * lifetime))
	end
	return ColorSequence.new(keys)
end

local function paintAura()
	local color = auraColor
	if syncOn then
		color = syncColor(os.clock())
	elseif auraFade then
		color = auraColor:Lerp(auraColor2, (1 - math.cos(os.clock() / auraPeriod * math.pi * 2)) / 2)
	end
	for _, inst in ipairs(aura.Engine.GetInstances()) do
		if inst:IsA("ParticleEmitter") or inst:IsA("Beam") then
			inst.Color = ColorSequence.new(color)
			-- 原特效是加色發光，黑色會變透明；顏色越暗就越改用一般混色
			local _, _, value = color:ToHSV()
			inst.LightEmission = value
			if inst:IsA("ParticleEmitter") and GROUND[inst.Texture:match("%d+")] then fadeGround(inst, math.max(value, 0.25)) end
		end
	end
end

local function loadAura(character)
	task.spawn(function()
		if not character:WaitForChild("HumanoidRootPart", 10) then return end
		task.wait(0.25)
		-- 等待期間可能已經關掉或又重生了
		if auraOn and player.Character == character then
			aura.Engine.Load(aura.Tree, character)
			paintAura()
		end
	end)
end

-- 開了偽裝骨架時本尊藏起來了，光環的掛點改跟著假身體走；關掉偽裝再焊回本尊
local R6_PART = { UpperTorso = "Torso", LeftUpperArm = "Left Arm", RightUpperArm = "Right Arm", LeftUpperLeg = "Left Leg", RightUpperLeg = "Right Leg" }

local function followRig()
	local holder = workspace.CurrentCamera:FindFirstChild("PW_RigLook")
	local model = holder and holder:FindFirstChildOfClass("Model")
	for _, inst in ipairs(aura.Engine.GetInstances()) do
		local name = inst:IsA("BasePart") and inst.Name:match("^AuraRoot_(.+)")
		if name then
			local shown = model and (model:FindFirstChild(name) or model:FindFirstChild(R6_PART[name] or name))
			if shown then
				if not inst.Anchored then
					-- 一定要先拆焊接再固定，不然整個角色會被定住
					for _, child in ipairs(inst:GetChildren()) do
						if child:IsA("WeldConstraint") then child:Destroy() end
					end
					inst.Anchored = true
				end
				inst.CFrame = shown.CFrame
			elseif inst.Anchored then
				inst.Anchored = false
				inst.CFrame = inst.Parent.CFrame
				local weld = Instance.new("WeldConstraint")
				weld.Part0, weld.Part1 = inst, inst.Parent
				weld.Parent = inst
			end
		end
	end
end

local function setAura(on)
	local RunService = game:GetService("RunService")
	RunService:UnbindFromRenderStep("PW_AuraFollow")
	if on then RunService:BindToRenderStep("PW_AuraFollow", Enum.RenderPriority.Last.Value + 2, followRig) end
	auraOn = on
	if auraConn then auraConn:Disconnect() auraConn = nil end
	if not on then aura.Engine.Unload() return end
	auraConn = player.CharacterAdded:Connect(loadAura)
	if player.Character then loadAura(player.Character) end
end

local function setFade(on)
	auraFade = on
	if fadeConn then fadeConn:Disconnect() fadeConn = nil end
	if on then
		fadeConn = game:GetService("RunService").Heartbeat:Connect(function()
			if auraOn then paintAura() end
		end)
	end
	paintAura()
end

-- 移動尾流：角色身上掛兩個點，Trail 只有移動時才畫得出來（只在自己的畫面上）
local function newTrail(partName, paint)
	local on, conn, parts = false, nil, {}
	local function clear()
		for _, inst in pairs(parts) do inst:Destroy() end
		table.clear(parts)
	end
	local function repaint()
		if parts.trail then paint(parts.top, parts.bottom, parts.trail) end
	end
	local function load(character)
		task.spawn(function()
			local part = character:WaitForChild(partName, 10)
			if not part or not on or player.Character ~= character then return end
			clear()
			local top, bottom, trail = Instance.new("Attachment"), Instance.new("Attachment"), Instance.new("Trail")
			parts.top, parts.bottom, parts.trail = top, bottom, trail
			trail.Attachment0, trail.Attachment1 = top, bottom
			trail.FaceCamera = true
			trail.LightInfluence = 0
			trail.MinLength = 0.05
			repaint()
			top.Parent, bottom.Parent, trail.Parent = part, part, part
		end)
	end
	local function set(value)
		on = value
		if conn then conn:Disconnect() conn = nil end
		clear()
		if not on then return end
		conn = player.CharacterAdded:Connect(load)
		if player.Character then load(player.Character) end
	end
	return set, repaint
end

-- 身體的寬尾流
local trailColor, trailEndColor = Color3.fromRGB(133, 220, 255), Color3.fromRGB(190, 120, 255)
local trailLength, trailWidth = 1, 1
local setTrail, paintTrail = newTrail("HumanoidRootPart", function(top, bottom, trail)
	top.Position = Vector3.new(0, 1.2 * trailWidth, 0)
	bottom.Position = Vector3.new(0, -1.6 * trailWidth, 0)
	trail.Color = syncOn and syncSequence(trailLength) or ColorSequence.new(trailColor, trailEndColor)
	trail.Lifetime = trailLength
	trail.Transparency = NumberSequence.new(0.25, 1)
	trail.WidthScale = NumberSequence.new(1, 0)
	-- 和光環一樣：亮色用發光疊加，暗色改用一般混色才看得到
	local _, _, head = (syncOn and syncA or trailColor):ToHSV()
	local _, _, tail = (syncOn and syncB or trailEndColor):ToHSV()
	trail.LightEmission = math.max(head, tail)
end)

-- 頭部的細線
local lineColor, lineEndColor = Color3.fromRGB(255, 255, 255), Color3.fromRGB(190, 120, 255)
local lineBrightness, lineLength, lineWidth = 3, 1, 1
-- 線要從「看得到的那顆頭」出發：開了偽裝骨架時本尊的頭是隱藏的，位置也和假身體對不上
local function lineOffset()
	local holder = workspace.CurrentCamera:FindFirstChild("PW_RigLook")
	local model = holder and holder:FindFirstChildOfClass("Model")
	local shown = model and model:FindFirstChild("Head")
	local real = player.Character and player.Character:FindFirstChild("Head")
	if shown and real then return real.CFrame:PointToObjectSpace(shown.Position) end
	return Vector3.new()
end
local setLineTrail, paintLine = newTrail("Head", function(top, bottom, trail)
	local half = 0.22 * lineWidth
	local center = lineOffset()
	top.Position = center + Vector3.new(0, half, 0)
	bottom.Position = center - Vector3.new(0, half, 0)
	trail.Color = syncOn and syncSequence(lineLength) or ColorSequence.new(lineColor, lineEndColor)
	trail.Brightness = lineBrightness
	trail.Lifetime = lineLength
	-- 前重後輕：頭端最粗最實，往後很快收細、變淡到消失
	trail.WidthScale = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.15, 0.4),
		NumberSequenceKeypoint.new(0.5, 0.12),
		NumberSequenceKeypoint.new(1, 0),
	})
	trail.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(0.35, 0.35),
		NumberSequenceKeypoint.new(1, 1),
	})
	local _, _, head = (syncOn and syncA or lineColor):ToHSV()
	local _, _, tail = (syncOn and syncB or lineEndColor):ToHSV()
	trail.LightEmission = math.max(head, tail)
end)

-- 假身體每個畫面都在動，線的起點也要每個畫面跟（排在骨架更新之後）
local function setLine(on)
	local RunService = game:GetService("RunService")
	RunService:UnbindFromRenderStep("PW_HeadLine")
	setLineTrail(on)
	if on then RunService:BindToRenderStep("PW_HeadLine", Enum.RenderPriority.Last.Value + 2, paintLine) end
end

local function repaintAll()
	paintAura()
	paintTrail()
	paintLine()
end

local function setSync(on)
	syncOn = on
	if syncConn then syncConn:Disconnect() syncConn = nil end
	if on then
		syncStart = os.clock() -- 打開時從主色開始
		syncConn = game:GetService("RunService").Heartbeat:Connect(repaintAll)
	end
	repaintAll()
end

local visualPage = window:CreatePage({Icon = "rbxassetid://8547254518"})
local visual = visualPage:CreateSection({Name = "視覺", Size = 190, Side = "Left"})
visual:CreateToggle({Name = "天使光環", State = false, Callback = setAura})
visual:CreateColorpicker({Name = "光環顏色", State = auraColor, Callback = function(c)
	auraColor = c
	paintAura()
end})
visual:CreateToggle({Name = "光環漸變", State = false, Callback = setFade})
visual:CreateColorpicker({Name = "漸變第二色", State = auraColor2, Callback = function(c)
	auraColor2 = c
	paintAura()
end})
visual:CreateSlider({Name = "漸變週期 (秒)", Min = 1, Max = 10, State = auraPeriod, Decimals = 1, Callback = function(v) auraPeriod = v end})

local syncSection = visualPage:CreateSection({Name = "整體配色", Size = 160, Side = "Left"})
syncSection:CreateToggle({Name = "特效同步配色", State = false, Callback = setSync})
syncSection:CreateColorpicker({Name = "同步主色", State = syncA, Callback = function(c)
	syncA = c
	repaintAll()
end})
syncSection:CreateColorpicker({Name = "同步副色", State = syncB, Callback = function(c)
	syncB = c
	repaintAll()
end})
syncSection:CreateSlider({Name = "同步週期 (秒)", Min = 1, Max = 10, State = syncPeriod, Decimals = 1, Callback = function(v) syncPeriod = v end})

local trailSection = visualPage:CreateSection({Name = "尾流", Size = 180, Side = "Right"})
trailSection:CreateToggle({Name = "移動尾流", State = false, Callback = setTrail})
trailSection:CreateColorpicker({Name = "尾流顏色", State = trailColor, Callback = function(c)
	trailColor = c
	paintTrail()
end})
trailSection:CreateColorpicker({Name = "尾流尾端顏色", State = trailEndColor, Callback = function(c)
	trailEndColor = c
	paintTrail()
end})
trailSection:CreateSlider({Name = "尾流長度 (%)", Min = 10, Max = 300, State = 100, Decimals = 1, Callback = function(v)
	trailLength = v / 100
	paintTrail()
end})
trailSection:CreateSlider({Name = "尾流寬度 (%)", Min = 10, Max = 300, State = 100, Decimals = 1, Callback = function(v)
	trailWidth = v / 100
	paintTrail()
end})

local lineSection = visualPage:CreateSection({Name = "頭部尾線", Size = 200, Side = "Right"})
lineSection:CreateToggle({Name = "頭部尾線", State = false, Callback = setLine})
lineSection:CreateColorpicker({Name = "線條顏色", State = lineColor, Callback = function(c)
	lineColor = c
	paintLine()
end})
lineSection:CreateColorpicker({Name = "線條尾端顏色", State = lineEndColor, Callback = function(c)
	lineEndColor = c
	paintLine()
end})
lineSection:CreateSlider({Name = "線條亮度 (%)", Min = 0, Max = 1000, State = 300, Decimals = 1, Callback = function(v)
	lineBrightness = v / 100
	paintLine()
end})
lineSection:CreateSlider({Name = "線條長度 (%)", Min = 10, Max = 300, State = 100, Decimals = 1, Callback = function(v)
	lineLength = v / 100
	paintLine()
end})
lineSection:CreateSlider({Name = "線條粗細 (%)", Min = 20, Max = 500, State = 100, Decimals = 1, Callback = function(v)
	lineWidth = v / 100
	paintLine()
end})

-- 世界視覺分頁
local worldVisuals = (function()
-- 世界視覺：光照、色調、天空、環境音、天氣、閃電、鏡頭（只改自己畫面）
-- 用法：local unload = require(this)(window)
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")

local SKYBOXES = {
	{ name = "Night", faces = { SkyboxBk = "rbxassetid://1514717643", SkyboxDn = "rbxassetid://1514716936", SkyboxFt = "rbxassetid://1514715910", SkyboxLf = "rbxassetid://1514714945", SkyboxRt = "rbxassetid://1514714011", SkyboxUp = "rbxassetid://1514713374" } },
	{ name = "Ocean Sunset", faces = { SkyboxBk = "rbxassetid://17525686840", SkyboxDn = "rbxassetid://17525678473", SkyboxFt = "rbxassetid://17525684686", SkyboxLf = "rbxassetid://17525680663", SkyboxRt = "rbxassetid://17525682665", SkyboxUp = "rbxassetid://17525674545" } },
	{ name = "My Summer Car", faces = { SkyboxBk = "rbxassetid://16648590964", SkyboxDn = "rbxassetid://16648617436", SkyboxFt = "rbxassetid://16648595424", SkyboxLf = "rbxassetid://16648566370", SkyboxRt = "rbxassetid://16648577071", SkyboxUp = "rbxassetid://16648598180" } },
	{ name = "Standard", faces = { SkyboxBk = "rbxassetid://91458024", SkyboxDn = "rbxassetid://91457980", SkyboxFt = "rbxassetid://91458024", SkyboxLf = "rbxassetid://91458024", SkyboxRt = "rbxassetid://91458024", SkyboxUp = "rbxassetid://91458002" } },
	{ name = "Minecraft", faces = { SkyboxBk = "rbxassetid://8735166756", SkyboxDn = "rbxassetid://8735166707", SkyboxFt = "rbxassetid://8735231668", SkyboxLf = "rbxassetid://8735166755", SkyboxRt = "rbxassetid://8735166751", SkyboxUp = "rbxassetid://8735166729" } },
	{ name = "Spongebob", faces = { SkyboxBk = "rbxassetid://277099484", SkyboxDn = "rbxassetid://277099500", SkyboxFt = "rbxassetid://277099554", SkyboxLf = "rbxassetid://277099531", SkyboxRt = "rbxassetid://277099589", SkyboxUp = "rbxassetid://277101591" } },
	{ name = "Deep Space", faces = { SkyboxBk = "rbxassetid://159248188", SkyboxDn = "rbxassetid://159248183", SkyboxFt = "rbxassetid://159248187", SkyboxLf = "rbxassetid://159248173", SkyboxRt = "rbxassetid://159248192", SkyboxUp = "rbxassetid://159248176" } },
	{ name = "Clouded Sky", faces = { SkyboxBk = "rbxassetid://252760981", SkyboxDn = "rbxassetid://252763035", SkyboxFt = "rbxassetid://252761439", SkyboxLf = "rbxassetid://252760980", SkyboxRt = "rbxassetid://252760986", SkyboxUp = "rbxassetid://252762652" } },
	{ name = "Retro", faces = { SkyboxBk = "rbxasset://sky/null_plainsky512_bk.jpg", SkyboxDn = "rbxasset://sky/null_plainsky512_dn.jpg", SkyboxFt = "rbxasset://sky/null_plainsky512_ft.jpg", SkyboxLf = "rbxasset://sky/null_plainsky512_lf.jpg", SkyboxRt = "rbxasset://sky/null_plainsky512_rt.jpg", SkyboxUp = "rbxasset://sky/null_plainsky512_up.jpg" } },
	{ name = "City", faces = { SkyboxBk = "rbxassetid://9134792889", SkyboxDn = "rbxassetid://9134791975", SkyboxFt = "rbxassetid://9134793457", SkyboxLf = "rbxassetid://9134791234", SkyboxRt = "rbxassetid://9134790419", SkyboxUp = "rbxassetid://9134791633" } },
	{ name = "Purple Nebula", faces = { SkyboxBk = "rbxassetid://15983968922", SkyboxDn = "rbxassetid://15983966825", SkyboxFt = "rbxassetid://15983965025", SkyboxLf = "rbxassetid://15983967420", SkyboxRt = "rbxassetid://15983966246", SkyboxUp = "rbxassetid://15983964246" } },
	{ name = "Pink Sky", faces = { SkyboxBk = "rbxassetid://7890140060", SkyboxDn = "rbxassetid://7890140060", SkyboxFt = "rbxassetid://7890140060", SkyboxLf = "rbxassetid://7890140060", SkyboxRt = "rbxassetid://7890140060", SkyboxUp = "rbxassetid://7890140060" } },
	-- 以下是 kh_Luarmor1 的天空盒（原樣取出）
	{ name = "GreenHaze", faces = { SkyboxUp="rbxassetid://160193458",SkyboxBk="rbxassetid://160193404",SkyboxFt="rbxassetid://160193461",SunAngularSize=0,SkyboxLf="rbxassetid://160193469",SkyboxRt="rbxassetid://160193463",SkyboxDn="rbxassetid://160193466" } },
	{ name = "Space2", faces = { StarCount=3000,SkyboxUp="rbxassetid://11844053742",MoonTextureId="rbxassetid://11844121592",SkyboxBk="rbxassetid://11844076072",SkyboxDn="rbxassetid://11844069700",SkyboxFt="rbxassetid://11844067209",SunAngularSize=11,SkyboxLf="rbxassetid://11844063543",SkyboxRt="rbxassetid://11844058446",MoonAngularSize=20 } },
	{ name = "PinkMountains", faces = { StarCount=3000,SkyboxUp="rbxassetid://160188588",SkyboxFt="rbxassetid://160188609",SkyboxLf="rbxassetid://160188589",SkyboxDn="rbxassetid://160188614",SunAngularSize=21,SkyboxBk="rbxassetid://160188495",SkyboxRt="rbxassetid://160188597",MoonAngularSize=0 } },
	{ name = "Valentines", faces = { StarCount=3000,SkyboxUp="rbxassetid://11427771954",SkyboxFt="rbxassetid://11427769401",SkyboxLf="rbxassetid://11427769401",SkyboxDn="rbxassetid://11427770685",SunAngularSize=21,SkyboxBk="rbxassetid://11427769401",SkyboxRt="rbxassetid://11427769401",MoonAngularSize=0 } },
	{ name = "PinkArt", faces = { StarCount=3000,SkyboxUp="rbxassetid://79190209626172",SkyboxFt="rbxassetid://104560113223878",SkyboxLf="rbxassetid://80395333901607",SkyboxDn="rbxassetid://78865378050055",SunAngularSize=21,SkyboxBk="rbxassetid://71607054149497",SkyboxRt="rbxassetid://87570388049514",MoonAngularSize=0 } },
	{ name = "PurplePlanet", faces = { StarCount=3000,SkyboxUp="rbxassetid://16262366016",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://16262360469",SkyboxLf="rbxassetid://16262362003",SkyboxDn="rbxassetid://16262358026",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxBk="rbxassetid://16262356578",SkyboxRt="rbxassetid://16262363873",MoonAngularSize=0 } },
	{ name = "Blizzard", faces = { StarCount=3000,SkyboxUp="rbxassetid://16653228333",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://16653221738",SkyboxFt="rbxassetid://16653224051",SkyboxDn="rbxassetid://16653222701",SunTextureId="rbxassetid://6196665106",SunAngularSize=21,SkyboxLf="rbxassetid://16653225849",SkyboxRt="rbxassetid://16653227200",MoonAngularSize=0 } },
	{ name = "Winter", faces = { StarCount=3000,SkyboxUp="rbxassetid://155674931",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://155657655",SkyboxFt="rbxassetid://155657609",SkyboxLf="rbxassetid://155657671",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxDn="rbxassetid://155674246",SkyboxRt="rbxassetid://155657619",MoonAngularSize=11 } },
	{ name = "FlamingSunset", faces = { StarCount=3000,SkyboxUp="rbxassetid://415688354",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://415688378",SkyboxFt="rbxassetid://415688242",SkyboxDn="rbxassetid://415688193",SunTextureId="rbxassetid://6196665106",SunAngularSize=0,SkyboxLf="rbxassetid://415688310",SkyboxRt="rbxassetid://415688274",MoonAngularSize=0 } },
	{ name = "Mountains", faces = { StarCount=3000,SkyboxUp="rbxassetid://15359412677",SkyboxLf="rbxassetid://15359411633",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://15359411132",SkyboxBk="rbxassetid://15359410490",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxFt="rbxassetid://15359412131",SkyboxRt="rbxassetid://15359417656",MoonAngularSize=0 } },
	{ name = "FPSBoost", faces = { StarCount=3000,SkyboxUp="rbxassetid://11457548274",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://11457548274",SkyboxLf="rbxassetid://11457548274",SkyboxDn="rbxassetid://11457548274",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxBk="rbxassetid://11457548274",SkyboxRt="rbxassetid://11457548274",MoonAngularSize=0 } },
	{ name = "AestheticMountains", faces = { StarCount=3000,SkyboxUp="rbxassetid://15470207755",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://15470202648",SkyboxBk="rbxassetid://15470198023",SkyboxFt="rbxassetid://15470200128",SunTextureId="rbxassetid://6196665106",SunAngularSize=21,SkyboxDn="rbxassetid://15470151245",SkyboxRt="rbxassetid://15470204862",MoonAngularSize=11 } },
	{ name = "BetterNight3", faces = { StarCount=500,SkyboxUp="rbxassetid://2670644331",MoonTextureId="rbxassetid://1075087760",SkyboxLf="rbxassetid://2670643070",SkyboxBk="rbxassetid://2670643994",SkyboxFt="rbxassetid://2670643214",SunTextureId="rbxassetid://6196665106",SunAngularSize=21,SkyboxDn="rbxassetid://2670643365",SkyboxRt="rbxassetid://2670644173",MoonAngularSize=1.5 } },
	{ name = "Galaxy2", faces = { StarCount=500,SkyboxUp="rbxassetid://14164405298",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://14164398493",SkyboxBk="rbxassetid://14164368678",SkyboxFt="rbxassetid://14164389230",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://14164386126",SkyboxRt="rbxassetid://14164402782",MoonAngularSize=0 } },
	{ name = "Aesthetic3", faces = { StarCount=500,SkyboxUp="rbxassetid://151165227",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://151165191",SkyboxBk="rbxassetid://151165214",SkyboxFt="rbxassetid://151165224",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://151165197",SkyboxRt="rbxassetid://151165206",MoonAngularSize=0 } },
	{ name = "PurpleSpace", faces = { StarCount=3000,SkyboxUp="rbxassetid://15983964246",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://15983967420",SkyboxBk="rbxassetid://15983968922",SkyboxFt="rbxassetid://5260817288",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://15983966825",SkyboxRt="rbxassetid://15983966246",MoonAngularSize=0 } },
	{ name = "Pink", faces = { StarCount=3000,SkyboxUp="rbxassetid://271077958",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://271042310",SkyboxBk="rbxassetid://271042516",SkyboxFt="rbxassetid://271042556",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://271077243",SkyboxRt="rbxassetid://271042467",MoonAngularSize=0 } },
	{ name = "PurpleNight", faces = { StarCount=3000,SkyboxUp="rbxassetid://5084576400",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://5260817288",SkyboxBk="rbxassetid://5260808177",SkyboxDn="rbxassetid://5260653793",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://5260800833",SkyboxRt="rbxassetid://5260800833",MoonAngularSize=0 } },
	{ name = "Flame", faces = { StarCount=3000,SkyboxUp="rbxassetid://6286790025",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://6286785801",SkyboxBk="rbxassetid://6286780109",SkyboxFt="rbxassetid://6286784186",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxDn="rbxassetid://6286782353",SkyboxRt="rbxassetid://6286788245",MoonAngularSize=0 } },
	{ name = "Galaxy3", faces = { StarCount=3000,SkyboxUp="rbxassetid://14543371676",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://14543257810",SkyboxBk="rbxassetid://14543264135",SkyboxDn="rbxassetid://14543358958",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://14543275895",SkyboxRt="rbxassetid://14543280890",MoonAngularSize=0 } },
	{ name = "Storm", faces = { SkyboxUp="rbxassetid://1618913654",MoonTextureId="rbxassetid://1075087760",SkyboxFt="rbxassetid://1618913244",SkyboxBk="rbxassetid://1618912481",SkyboxDn="rbxassetid://1618913943",SunTextureId="rbxassetid://1084351190",SunAngularSize=0,SkyboxLf="rbxassetid://1618912849",SkyboxRt="rbxassetid://1618911568",MoonAngularSize=0 } },
	{ name = "Milkyway", faces = { StarCount=3000,SkyboxUp="rbxassetid://137817405681365",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://104400530594543",SkyboxBk="rbxassetid://129876530632297",SkyboxDn="rbxassetid://108406529909981",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://73372229972523",SkyboxRt="rbxassetid://87408857415924",MoonAngularSize=0 } },
	{ name = "PurpleClouds", faces = { StarCount=3000,SkyboxUp="rbxassetid://570557727",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://570557775",SkyboxLf="rbxassetid://570557620",SkyboxBk="rbxassetid://570557514",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxFt="rbxassetid://570557559",SkyboxRt="rbxassetid://570557672",MoonAngularSize=0 } },
	{ name = "BlueClouds", faces = { StarCount=3000,SkyboxUp="rbxassetid://591059642",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://591057861",SkyboxBk="rbxassetid://591058823",SkyboxFt="rbxassetid://591058104",SunTextureId="rbxassetid://6196665106",SunAngularSize=0,SkyboxDn="rbxassetid://591059876",SkyboxRt="rbxassetid://591057625",MoonAngularSize=0 } },
	{ name = "BetterNight", faces = { StarCount=3000,SkyboxUp="rbxassetid://15470303050",SkyboxFt="rbxassetid://15470294431",SkyboxBk="rbxassetid://15470289121",SkyboxDn="rbxassetid://15470291746",SkyboxLf="rbxassetid://15470297162",SkyboxRt="rbxassetid://15470299887" } },
	{ name = "Cloudy", faces = { StarCount=3000,SkyboxUp="rbxassetid://4495867486",SkyboxFt="rbxassetid://4495865458",SkyboxBk="rbxassetid://4495864450",SkyboxDn="rbxassetid://4495864887",SkyboxLf="rbxassetid://4495866035",SkyboxRt="rbxassetid://4495866584" } },
	{ name = "NetherWorld", faces = { StarCount=3000,SkyboxUp="rbxassetid://14365019327",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://14365018399",SkyboxLf="rbxassetid://14365018705",SkyboxDn="rbxassetid://14365023350",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxBk="rbxassetid://14365019002",SkyboxRt="rbxassetid://14365018143",MoonAngularSize=0 } },
	{ name = "NewYork", faces = { StarCount=3000,SkyboxUp="rbxassetid://11333967970",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://11333973069",SkyboxFt="rbxassetid://11333964303",SkyboxDn="rbxassetid://11333969768",SunTextureId="rbxassetid://6196665106",SunAngularSize=0,SkyboxLf="rbxassetid://11333971332",SkyboxRt="rbxassetid://11333982864",MoonAngularSize=0 } },
	{ name = "Purple2", faces = { StarCount=3000,SkyboxUp="rbxassetid://8107849791",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://8107841671",SkyboxFt="rbxassetid://8107841671",SkyboxDn="rbxassetid://6444884785",SunTextureId="rbxassetid://6196665106",SunAngularSize=11,SkyboxLf="rbxassetid://8107841671",SkyboxRt="rbxassetid://8107841671",MoonAngularSize=0 } },
	{ name = "FunnyStorm", faces = { StarCount=3000,SkyboxUp="rbxassetid://6280942402",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://6280935347",SkyboxLf="rbxassetid://6280938749",SkyboxBk="rbxassetid://6280934001",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxFt="rbxassetid://6280936575",SkyboxRt="rbxassetid://6280940989",MoonAngularSize=0 } },
	{ name = "Galaxy", faces = { StarCount=3000,SkyboxUp="rbxassetid://159454288",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://159454293",SkyboxLf="rbxassetid://159454293",SkyboxDn="rbxassetid://159454296",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxBk="rbxassetid://159454299",SkyboxRt="rbxassetid://159454293",MoonAngularSize=0 } },
	{ name = "BlueSpace", faces = { StarCount=3000,SkyboxUp="rbxassetid://16876552681",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://16876548320",SkyboxBk="rbxassetid://16876541778",SkyboxFt="rbxassetid://16876546384",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxDn="rbxassetid://16876543880",SkyboxRt="rbxassetid://16876550345",MoonAngularSize=0 } },
	{ name = "Purple3", faces = { StarCount=3000,SkyboxUp="rbxassetid://433274285",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://433274131",SkyboxLf="rbxassetid://433274370",SkyboxDn="rbxassetid://433274194",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxBk="rbxassetid://433274085",SkyboxRt="rbxassetid://433274429",MoonAngularSize=0 } },
	{ name = "Nebula2", faces = { StarCount=3000,SkyboxUp="rbxassetid://16932810138",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://16932800523",SkyboxLf="rbxassetid://16932803722",SkyboxDn="rbxassetid://16932797813",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxBk="rbxassetid://16932794531",SkyboxRt="rbxassetid://16932806825",MoonAngularSize=0 } },
	{ name = "Nebula", faces = { StarCount=3000,SkyboxUp="rbxassetid://5260824661",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://5260800833",SkyboxDn="rbxassetid://5260653793",SkyboxBk="rbxassetid://5260808177",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxFt="rbxassetid://5260817288",SkyboxRt="rbxassetid://5260811073",MoonAngularSize=0 } },
	{ name = "LunarNight", faces = { StarCount=0,SkyboxUp="rbxassetid://187712111",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://187713366",SkyboxFt="rbxassetid://187712836",SkyboxLf="rbxassetid://187713755",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://187712428",SkyboxRt="rbxassetid://187714525",MoonAngularSize=0 } },
	{ name = "Purple", faces = { StarCount=3000,SkyboxUp="rbxassetid://8539981085",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://8539982183",SkyboxFt="rbxassetid://8539981721",SkyboxLf="rbxassetid://8539981424",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://8539981943",SkyboxRt="rbxassetid://8539980766",MoonAngularSize=0 } },
	{ name = "Hell", faces = { StarCount=3000,SkyboxUp="rbxassetid://11730857150",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://11730840088",SkyboxFt="rbxassetid://11730849615",SkyboxLf="rbxassetid://11730852920",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://11730842997",SkyboxRt="rbxassetid://11730855491",MoonAngularSize=11 } },
	{ name = "Nebula6", faces = { StarCount=3000,SkyboxUp="rbxassetid://16694204069",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://16694197080",SkyboxDn="rbxassetid://16694190947",SkyboxBk="rbxassetid://16694187412",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxFt="rbxassetid://16694194795",SkyboxRt="rbxassetid://16694200892",MoonAngularSize=11 } },
	{ name = "DarkishPink", faces = { StarCount=3000,SkyboxUp="rbxassetid://570555929",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://570555840",SkyboxDn="rbxassetid://570555964",SkyboxBk="rbxassetid://570555736",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxFt="rbxassetid://570555800",SkyboxRt="rbxassetid://570555882",MoonAngularSize=11 } },
	{ name = "RedNight", faces = { StarCount=3000,SkyboxUp="rbxassetid://401664936",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://401664839",SkyboxFt="rbxassetid://401664960",SkyboxLf="rbxassetid://401664881",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://401664862",SkyboxRt="rbxassetid://401664901",MoonAngularSize=0 } },
	{ name = "Space", faces = { StarCount=3000,SkyboxUp="rbxassetid://166510114",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://166510057",SkyboxBk="rbxassetid://166509999",SkyboxFt="rbxassetid://166510116",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://166510092",SkyboxRt="rbxassetid://166510131",MoonAngularSize=0 } },
	{ name = "OverPlanet", faces = { StarCount=3000,SkyboxUp="rbxassetid://165052345",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://165052365",SkyboxDn="rbxassetid://165052286",SkyboxBk="rbxassetid://165052268",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxFt="rbxassetid://165052328",SkyboxRt="rbxassetid://165052306",MoonAngularSize=11 } },
	{ name = "Orange", faces = { StarCount=3000,SkyboxUp="rbxassetid://150939082",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://150939038",SkyboxBk="rbxassetid://150939022",SkyboxFt="rbxassetid://150939047",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://150939056",SkyboxRt="rbxassetid://150939063",MoonAngularSize=0 } },
	{ name = "Pastel", faces = { StarCount=3000,SkyboxUp="rbxassetid://2128462236",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://2128462480",SkyboxBk="rbxassetid://2128458653",SkyboxFt="rbxassetid://2128458653",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://2128462027",SkyboxRt="rbxassetid://2128462027",MoonAngularSize=0 } },
	{ name = "Beach", faces = { StarCount=0,SkyboxUp="rbxassetid://173380790",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://173380627",SkyboxBk="rbxassetid://173380597",SkyboxFt="rbxassetid://173380642",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxLf="rbxassetid://173380671",SkyboxRt="rbxassetid://173380774",MoonAngularSize=11 } },
	{ name = "FakeClouds", faces = { StarCount=3000,SkyboxUp="rbxassetid://8496897504",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://8496896250",SkyboxBk="rbxassetid://8496892810",SkyboxFt="rbxassetid://8496892810",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://8496892810",SkyboxRt="rbxassetid://8496892810",MoonAngularSize=0 } },
	{ name = "Aesthetic2", faces = { StarCount=3000,SkyboxUp="rbxassetid://600835177",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://600830446",SkyboxFt="rbxassetid://600832720",SkyboxLf="rbxassetid://600886090",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://600831635",SkyboxRt="rbxassetid://600833862",MoonAngularSize=0 } },
	{ name = "Nebula4", faces = { StarCount=3000,SkyboxUp="rbxassetid://17103639457",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://17103622190",SkyboxBk="rbxassetid://17103618635",SkyboxFt="rbxassetid://17103624898",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://17103628153",SkyboxRt="rbxassetid://17103636666",MoonAngularSize=0 } },
	{ name = "BluePlanet", faces = { StarCount=3000,SkyboxUp="rbxassetid://16889004122",SkyboxLf="rbxassetid://16888998994",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://16888991855",SkyboxBk="rbxassetid://16888989874",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxFt="rbxassetid://16888995219",SkyboxRt="rbxassetid://16889000916",MoonAngularSize=0 } },
	{ name = "Nebula5", faces = { StarCount=3000,SkyboxUp="rbxassetid://17124369657",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://17124359797",SkyboxBk="rbxassetid://17124357467",SkyboxFt="rbxassetid://17124362093",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://17124365127",SkyboxRt="rbxassetid://17124367200",MoonAngularSize=0 } },
	{ name = "LunarNight2", faces = { StarCount=3000,SkyboxUp="rbxassetid://14365026442",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://14365026242",SkyboxLf="rbxassetid://14365025904",SkyboxBk="rbxassetid://14365026085",SunTextureId="rbxassetid://8281961896",SunAngularSize=21,SkyboxFt="rbxassetid://14365025735",SkyboxRt="rbxassetid://14365025444",MoonAngularSize=0 } },
	{ name = "Pinkie", faces = { StarCount=0,SkyboxUp="rbxassetid://11554996247",MoonTextureId="rbxassetid://6444320592",SkyboxDn="rbxassetid://11555013415",SkyboxBk="rbxassetid://11555017034",SkyboxFt="rbxassetid://11555010145",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://11555006545",SkyboxRt="rbxassetid://11555000712",MoonAngularSize=1.5 } },
	{ name = "PurpleMountains", faces = { StarCount=3000,SkyboxUp="rbxassetid://17901365106",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://17901359687",SkyboxDn="rbxassetid://17901366771",SkyboxBk="rbxassetid://17901353811",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxFt="rbxassetid://17901356262",SkyboxRt="rbxassetid://17901362326",MoonAngularSize=0 } },
	{ name = "DarkClouds", faces = { StarCount=0,SkyboxUp="rbxassetid://190477146",SkyboxDn="rbxassetid://190477222",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://190477185",SkyboxBk="rbxassetid://190477248",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxFt="rbxassetid://190477200",SkyboxRt="rbxassetid://190477166",MoonAngularSize=1.5 } },
	{ name = "BetterNight2", faces = { StarCount=3000,SkyboxBk="rbxassetid://248431616",SkyboxUp="rbxassetid://248431605",SkyboxDn="rbxassetid://248431677",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://248431686",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxFt="rbxassetid://248431598",SkyboxRt="rbxassetid://248431611",MoonAngularSize=1.5 } },
	{ name = "DarkMountains", faces = { StarCount=3000,SkyboxUp="rbxassetid://5098819127",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://5098814730",SkyboxFt="rbxassetid://5098815653",SkyboxDn="rbxassetid://5098815227",SunTextureId="rbxassetid://6196665106",SunAngularSize=0,SkyboxLf="rbxassetid://5098816155",SkyboxRt="rbxassetid://5098820352",MoonAngularSize=0 } },
	{ name = "Nebula3", faces = { StarCount=3000,SkyboxUp="rbxassetid://17839226876",MoonTextureId="rbxassetid://6444320592",SkyboxBk="rbxassetid://17839210699",SkyboxFt="rbxassetid://17839218166",SkyboxLf="rbxassetid://17839220800",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxDn="rbxassetid://17839215896",SkyboxRt="rbxassetid://17839223605",MoonAngularSize=0 } },
	{ name = "BetterSky", faces = { StarCount=3000,SkyboxUp="rbxassetid://591059642",MoonTextureId="rbxassetid://6444320592",SkyboxLf="rbxassetid://591057861",SkyboxBk="rbxassetid://591058823",SkyboxFt="rbxassetid://591058104",SunTextureId="rbxassetid://6196665106",SunAngularSize=0,SkyboxDn="rbxassetid://591059876",SkyboxRt="rbxassetid://591057625",MoonAngularSize=0 } },
	{ name = "MagentaOrange", faces = { StarCount=3000,SkyboxUp="rbxassetid://566616187",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://566616141",SkyboxBk="rbxassetid://566616113",SkyboxDn="rbxassetid://566616232",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://566616044",SkyboxRt="rbxassetid://566616082",MoonAngularSize=0 } },
	{ name = "Aesthetic", faces = { StarCount=3000,SkyboxUp="rbxassetid://1417494643",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://1417494253",SkyboxBk="rbxassetid://1417494030",SkyboxDn="rbxassetid://1417494146",SunTextureId="rbxassetid://8281961896",SunAngularSize=0,SkyboxLf="rbxassetid://1417494402",SkyboxRt="rbxassetid://1417494499",MoonAngularSize=0 } },
	{ name = "Alien", faces = { StarCount=0,SkyboxUp="rbxassetid://159248176",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://159248187",SkyboxBk="rbxassetid://159248188",SkyboxDn="rbxassetid://159248183",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://159248173",SkyboxRt="rbxassetid://159248192",MoonAngularSize=0 } },
	{ name = "Lunar", faces = { StarCount=3000,SkyboxUp="rbxassetid://179724054",MoonTextureId="rbxasset://sky/moon.jpg",SkyboxFt="rbxassetid://179724018",SkyboxBk="rbxassetid://179723991",SkyboxDn="rbxassetid://179724005",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://179724029",SkyboxRt="rbxassetid://179724037",MoonAngularSize=0 } },
	{ name = "Retro 2", faces = { StarCount=3000,SkyboxUp="rbxassetid://16642401907",MoonTextureId="rbxasset://sky/moon.jpg",SkyboxFt="rbxassetid://16642398372",SkyboxBk="rbxassetid://16642396302",SkyboxDn="rbxassetid://16642397027",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://16642399309",SkyboxRt="rbxassetid://16642400745",MoonAngularSize=0 } },
	{ name = "Realistic", faces = { StarCount=3000,SkyboxUp="rbxassetid://402560052",MoonTextureId="rbxasset://sky/moon.jpg",SkyboxFt="rbxassetid://402559953",SkyboxBk="rbxassetid://402559900",SkyboxDn="rbxassetid://402559927",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://402559983",SkyboxRt="rbxassetid://402560019",MoonAngularSize=0 } },
	{ name = "Midnight", faces = { StarCount=3000,SkyboxUp="rbxassetid://154185031",MoonTextureId="rbxasset://sky/moon.jpg",SkyboxFt="rbxassetid://154185021",SkyboxBk="rbxassetid://154185004",SkyboxDn="rbxassetid://154184960",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://154184943",SkyboxRt="rbxassetid://154184972",MoonAngularSize=0 } },
	{ name = "Antartica", faces = { StarCount=3000,SkyboxUp="rbxassetid://2118766003",MoonTextureId="rbxasset://sky/moon.jpg",SkyboxFt="rbxassetid://2118765204",SkyboxBk="rbxassetid://2118763079",SkyboxDn="rbxassetid://2118766919",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://2118764070",SkyboxRt="rbxassetid://2118761853" } },
	{ name = "Moon", faces = { StarCount=3000,SkyboxUp="rbxassetid://17489393055",MoonTextureId="rbxasset://sky/moon.jpg",SkyboxFt="rbxassetid://17489388310",SkyboxBk="rbxassetid://17489386489",SkyboxDn="rbxassetid://17489387417",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://17489389632",SkyboxRt="rbxassetid://17489391101" } },
	{ name = "NightMountains", faces = { StarCount=3000,MoonAngularSize=11,SkyboxUp="rbxassetid://264907379",MoonTextureId="rbxasset://sky/moon.jpg",SkyboxFt="rbxassetid://264909420",SkyboxBk="rbxassetid://264908339",SkyboxDn="rbxassetid://264907909",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://264909758",SkyboxRt="rbxassetid://264908886" } },
	{ name = "Art", faces = { StarCount=3000,MoonAngularSize=11,SkyboxUp="rbxassetid://9831769868",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://9831766232",SkyboxBk="rbxassetid://9831762777",SkyboxDn="rbxassetid://9831764283",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://9831768023",SkyboxRt="rbxassetid://9831768909" } },
	{ name = "Ame", faces = { StarCount=3000,MoonAngularSize=11,SkyboxUp="rbxassetid://160186148",MoonTextureId="rbxassetid://6444320592",SkyboxFt="rbxassetid://160186027",SkyboxBk="rbxassetid://160185927",SkyboxDn="rbxassetid://160185945",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://160186075",SkyboxRt="rbxassetid://160186126" } },
	{ name = "Dawn", faces = { StarCount=3000,MoonAngularSize=11,SkyboxUp="rbxassetid://250381047",SkyboxFt="rbxassetid://250380916",SkyboxBk="rbxassetid://250381017",SkyboxDn="rbxassetid://254156892",SunTextureId="rbxasset://sky/sun.jpg",SunAngularSize=21,SkyboxLf="rbxassetid://250380953",SkyboxRt="rbxassetid://250380985" } },
	{ name = "AmongUs", faces = { StarCount=3000,SkyboxBk="rbxassetid://5752463190",SkyboxDn="rbxassetid://5752463190",SkyboxFt="rbxassetid://5752463190",SkyboxLf="rbxassetid://5752463190",SkyboxRt="rbxassetid://5752463190",SkyboxUp="rbxassetid://5752463190" } },
	{ name = "Aurora", faces = { StarCount=3000,SkyboxBk="rbxassetid://340908398",SkyboxDn="rbxassetid://340908450",SkyboxFt="rbxassetid://340908468",SkyboxLf="rbxassetid://340908504",SkyboxRt="rbxassetid://340908530",SkyboxUp="rbxassetid://340908586" } },
	{ name = "BlueAurora", faces = { StarCount=3000,SkyboxBk="rbxassetid://12063984",SkyboxDn="rbxassetid://12064107",SkyboxFt="rbxassetid://12064152",SkyboxLf="rbxassetid://12064121",SkyboxRt="rbxassetid://12064115",SkyboxUp="rbxassetid://12064131" } },
	{ name = "BlueStars", faces = { StarCount=3000,SkyboxBk="rbxassetid://149397684",SkyboxDn="rbxassetid://149397686",SkyboxFt="rbxassetid://149397688",SkyboxLf="rbxassetid://149397692",SkyboxRt="rbxassetid://149397697",SkyboxUp="rbxassetid://149397702" } },
	{ name = "Chill", faces = { StarCount=3000,SkyboxBk="rbxassetid://5084575798",SkyboxDn="rbxassetid://5084575916",SkyboxFt="rbxassetid://5103949679",SkyboxLf="rbxassetid://5103948542",SkyboxRt="rbxassetid://5103948784",SkyboxUp="rbxassetid://5084576400" } },
	{ name = "DaBaby", faces = { StarCount=3000,SkyboxBk="rbxassetid://7245418472",SkyboxDn="rbxassetid://7245418472",SkyboxFt="rbxassetid://7245418472",SkyboxLf="rbxassetid://7245418472",SkyboxRt="rbxassetid://7245418472",SkyboxUp="rbxassetid://7245418472" } },
	{ name = "Default", faces = { StarCount=3000,SkyboxBk="rbxassetid://91458024",SkyboxDn="rbxassetid://91457980",SkyboxFt="rbxassetid://91458024",SkyboxLf="rbxassetid://91458024",SkyboxRt="rbxassetid://91458024",SkyboxUp="rbxassetid://91458002" } },
	{ name = "Gloomy", faces = { StarCount=3000,SkyboxBk="rbxassetid://5346760450",SkyboxDn="rbxassetid://5346760689",SkyboxFt="rbxassetid://5346760919",SkyboxLf="rbxassetid://5346761102",SkyboxRt="rbxassetid://5346761335",SkyboxUp="rbxassetid://5346761509" } },
	{ name = "Jungle", faces = { StarCount=3000,SkyboxBk="rbxassetid://214399891",SkyboxDn="rbxassetid://214399887",SkyboxFt="rbxassetid://214399894",SkyboxLf="rbxassetid://214405668",SkyboxRt="rbxassetid://214399899",SkyboxUp="rbxassetid://214399889" } },
	{ name = "Minecraft 2", faces = { StarCount=3000,SkyboxBk="rbxassetid://1876545003",SkyboxDn="rbxassetid://1876544331",SkyboxFt="rbxassetid://1876542941",SkyboxLf="rbxassetid://1876543392",SkyboxRt="rbxassetid://1876543764",SkyboxUp="rbxassetid://1876544642" } },
	{ name = "MountainScape", faces = { StarCount=3000,SkyboxBk="rbxassetid://12474836637",SkyboxDn="rbxassetid://12474837052",SkyboxFt="rbxassetid://12474836748",SkyboxLf="rbxassetid://12474836935",SkyboxRt="rbxassetid://12474836446",SkyboxUp="rbxassetid://12474835757" } },
	{ name = "LYNebula", faces = { StarCount=3000,SkyboxBk="rbxassetid://159454299",SkyboxDn="rbxassetid://159454296",SkyboxFt="rbxassetid://159454293",SkyboxLf="rbxassetid://159454286",SkyboxRt="rbxassetid://159454300",SkyboxUp="rbxassetid://159454288" } },
	{ name = "NebulaPurple", faces = { StarCount=3000,SkyboxBk="rbxassetid://129876530632297",SkyboxDn="rbxassetid://108406529909981",SkyboxFt="rbxassetid://104400530594543",SkyboxLf="rbxassetid://73372229972523",SkyboxRt="rbxassetid://87408857415924",SkyboxUp="rbxassetid://13781740568136" } },
	{ name = "Neptune", faces = { StarCount=3000,SkyboxBk="rbxassetid://218955819",SkyboxDn="rbxassetid://218953419",SkyboxFt="rbxassetid://218954524",SkyboxLf="rbxassetid://218958493",SkyboxRt="rbxassetid://218957134",SkyboxUp="rbxassetid://218950090" } },
	{ name = "LYRealistic", faces = { StarCount=3000,SkyboxBk="rbxassetid://144933338",SkyboxDn="rbxassetid://144931530",SkyboxFt="rbxassetid://144933262",SkyboxLf="rbxassetid://144933244",SkyboxRt="rbxassetid://144933299",SkyboxUp="rbxassetid://144931564" } },
	{ name = "Spongebob 2", faces = { StarCount=3000,SkyboxBk="rbxassetid://15962101128",SkyboxDn="rbxassetid://15970246218",SkyboxFt="rbxassetid://15962101128",SkyboxLf="rbxassetid://15962101128",SkyboxRt="rbxassetid://15962101128",SkyboxUp="rbxassetid://15962901054" } },
	{ name = "StarsShader", faces = { StarCount=3000,SkyboxBk="rbxassetid://169210090",SkyboxDn="rbxassetid://169210108",SkyboxFt="rbxassetid://169210121",SkyboxLf="rbxassetid://169210133",SkyboxRt="rbxassetid://169210143",SkyboxUp="rbxassetid://169210149" } },
	{ name = "Stormy", faces = { StarCount=3000,SkyboxBk="rbxassetid://255027929",SkyboxDn="rbxassetid://255027967",SkyboxFt="rbxassetid://255027923",SkyboxLf="rbxassetid://255027938",SkyboxRt="rbxassetid://255027946",SkyboxUp="rbxassetid://255027960" } },
	{ name = "WinterMountain", faces = { StarCount=3000,SkyboxBk="rbxassetid://402229526",SkyboxDn="rbxassetid://402229596",SkyboxFt="rbxassetid://402229293",SkyboxLf="rbxassetid://402229368",SkyboxRt="rbxassetid://402229417",SkyboxUp="rbxassetid://402229564" } },
	{ name = "YellowyCloud", faces = { StarCount=3000,SkyboxBk="rbxassetid://252760981",SkyboxDn="rbxassetid://252763035",SkyboxFt="rbxassetid://252761439",SkyboxLf="rbxassetid://252760980",SkyboxRt="rbxassetid://252760986",SkyboxUp="rbxassetid://252762652" } },
	-- 以下要下載圖片（kh 的 [Rozy] 系列）
	{ name = "[Rozy] Nazuna", repo = { "Nazuna", "png" } },
	{ name = "[Rozy] Shiina Mahiru", repo = { "ShiinaMahiru", "jpg" } },
	{ name = "[Rozy] Ado", repo = { "Ado", "jpg" } },
	{ name = "[Rozy] Makima", repo = { "Makima", "jpg" } },
	{ name = "[Rozy] Reaper", repo = { "Reaper", "jpg" } },
	{ name = "[Rozy] Wallhack", repo = { "Wallhack", "jpg" } },
	{ name = "[Rozy] Alisa", repo = { "Alisa", "png" } },
	{ name = "[Rozy] Alya", repo = { "Alya", "jpg" } },
	{ name = "[Rozy] Hatsune Miku", repo = { "HatsuneMiku", "png" } },
	{ name = "[Rozy] Kaiju Princess", repo = { "KaijuPrincess", "jpg" } },
	{ name = "[Rozy] Kasane Teto", repo = { "KasaneTeto", "jpg" } },
	{ name = "[Rozy] Megumin", repo = { "Megumin", "jpg" } },
	{ name = "[Rozy] Mita", repo = { "Mita", "jpg" } },
	{ name = "[Rozy] Zero Two", repo = { "ZeroTwo", "png" } },
}

return function(window)
	local white = Color3.new(1, 1, 1)
	local cfg = {
		-- 光照
		Light = false,
		ClockOn = false, Clock = 12, LatitudeOn = false, Latitude = 41.7,
		BrightnessOn = false, Brightness = 2, ExposureOn = false, Exposure = 0,
		NoShadows = false, SoftnessOn = false, Softness = 0.5, StyleOn = false, Style = 1,
		ShadowColorOn = false, ShadowColor = Color3.new(0.7, 0.7, 0.72), Quality = false,
		AmbientOn = false, Indoor = Color3.new(0.23, 0.8, 1), Outdoor = Color3.new(0, 0.4, 0.55),
		ShiftOn = false, ShiftTop = Color3.fromRGB(100, 160, 255), ShiftBottom = Color3.fromRGB(20, 40, 90),
		DiffuseOn = false, Diffuse = 0, SpecularOn = false, Specular = 0,
		FogOn = false, FogColor = Color3.fromRGB(192, 192, 192), FogStart = 0, FogEnd = 1000,
		-- 色調
		Bloom = false, BloomIntensity = 0.4, BloomSize = 24, BloomThreshold = 0.95,
		CC = false, Tint = white, Saturation = 0, CCBrightness = 0, Contrast = 0,
		Grading = false, GradingPreset = 1,
		DOF = false, DofFar = 0.5, DofFocus = 20, DofRadius = 30, DofNear = 0,
		Blur = false, BlurIntensity = 24, BlurSensitivity = 1,
		Rays = false, RaysIntensity = 0.25, RaysSpread = 1,
		-- 天空 / 聲音 / 鏡頭
		SkyOn = false, Sky = 1, CustomSky = "",
		Ambience = false, AmbienceId = "", AmbienceVolume = 1,
		Fov = false, FovValue = 80,
		Stretch = false, StretchX = 1, StretchY = 0.75,
		-- 天氣
		Weather = false, WeatherColor = white, Preset = 1, Intensity = 1, Rate = 1, Height = 45,
		Speed = 1, Glow = 0.6, Size = 1, Spread = 1, Wind = 0, WindAngle = 0,
		-- 閃電
		Bolt = false, BoltColor = Color3.fromRGB(214, 230, 255), Interval = 2, Distance = 80, BoltHeight = 220,
		Thickness = 4, Jagged = 7, Branches = 12, Flash = 8,
		Sparks = true, SparkColor = Color3.fromRGB(238, 246, 255), SparkCount = 18, SparkThickness = 2.2,
		SparkDistance = 22, SparkSpeed = 22, SparkJagged = 4,
		Explosion = true, ExplosionColor = Color3.fromRGB(150, 200, 255), ExplosionSize = 0.45, ExplosionBolts = 14,
		Thunder = true, ThunderId = "", ThunderVolume = 1, ThunderDelay = true,
	}

	-- 介面小工具：控制項直接寫進 cfg
	local function toggle(section, name, key)
		section:CreateToggle({Name = name, State = cfg[key], Callback = function(v) cfg[key] = v end})
	end
	local function slider(section, name, key, min, max, stepSize)
		section:CreateSlider({Name = name, Min = min, Max = max, State = cfg[key], Decimals = stepSize, Callback = function(v) cfg[key] = v end})
	end
	local function picker(section, name, key)
		section:CreateColorpicker({Name = name, State = cfg[key], Callback = function(v) cfg[key] = v end})
	end
	local function dropdown(section, name, key, options)
		section:CreateDropdown({Name = name, State = cfg[key], Options = options, Callback = function(v) cfg[key] = v end})
	end
	local function textbox(section, name, key)
		section:CreateTextbox({Name = name, State = cfg[key], Callback = function(v) cfg[key] = v end})
	end
	-- 只填數字時補成素材網址
	local function asset(text)
		local id = text:match("^%s*(%d+)%s*$")
		return id and ("rbxassetid://" .. id) or text
	end

	-- 記住原本的值，關掉時還原
	local saved = {}
	local function set(on, object, prop, value)
		if on then
			pcall(function()
				if not saved[prop] then saved[prop] = { object, object[prop] } end
				if object[prop] ~= value then object[prop] = value end
			end)
		elseif saved[prop] then
			local entry = saved[prop]
			saved[prop] = nil
			pcall(function() entry[1][prop] = entry[2] end)
		end
	end

	-- 遊戲自己的 Atmosphere / Sky 會蓋掉設定，先暫時移開
	local hidden = {}
	local function hide(className, on)
		if on and not hidden[className] then
			hidden[className] = {}
			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA(className) and child.Name ~= "PW_Sky" then
					table.insert(hidden[className], child)
					child.Parent = nil
				end
			end
		elseif not on and hidden[className] then
			for _, child in ipairs(hidden[className]) do pcall(function() child.Parent = Lighting end) end
			hidden[className] = nil
		end
	end

	local made = {}
	local function effect(name, on, class, props)
		if not on then
			if made[name] then made[name]:Destroy() made[name] = nil end
			return
		end
		if not made[name] then
			made[name] = Instance.new(class)
			made[name].Name = "PW_" .. name
			made[name].Parent = Lighting
		end
		for prop, value in pairs(props) do
			pcall(function() made[name][prop] = value end)
		end
		return made[name]
	end

	local sky, skyKey = nil, ""
	-- [Rozy] 天空盒：第一次選到時從 GitHub 下載六張圖存到 MyUI/skybox，之後直接用本機檔案
	local function downloadSky(preset)
		preset.loading = true
		task.spawn(function()
			local ok, err = pcall(function()
				local name, ext = preset.repo[1], preset.repo[2]
				if not isfolder("MyUI") then makefolder("MyUI") end
				if not isfolder("MyUI/skybox") then makefolder("MyUI/skybox") end
				local faces = { StarCount = 3000 }
				for _, face in ipairs({ "Bk", "Dn", "Ft", "Lf", "Rt", "Up" }) do
					local file = string.format("MyUI/skybox/%s_%s.%s", name, face:lower(), ext)
					if not isfile(file) then
						local body = game:HttpGet(string.format("https://raw.githubusercontent.com/engnyg/123f1/main/skybox/%s/sky512_%s.%s", name, face:lower(), ext))
						-- 只收圖片，錯誤頁面或別的內容不存
						assert(body:sub(1, 4) == "\137PNG" or body:sub(1, 3) == "\255\216\255", "下載到的不是圖片")
						writefile(file, body)
					end
					faces["Skybox" .. face] = getcustomasset(file)
				end
				preset.faces = faces
			end)
			preset.loading = false
			if not ok then
				preset.failed = os.clock()
				warn("[PuppyWare] 天空盒下載失敗 " .. preset.name .. "：" .. tostring(err))
			end
		end)
	end
	local function updateSky()
		local custom = asset(cfg.CustomSky)
		local preset = SKYBOXES[cfg.Sky]
		if cfg.SkyOn and custom == "" and preset.repo and not preset.faces then
			-- 下載完成前維持目前的天空；失敗的話 30 秒後才重試
			if not preset.loading and (not preset.failed or os.clock() - preset.failed > 30) then downloadSky(preset) end
			return
		end
		local key = cfg.SkyOn and (custom ~= "" and custom or tostring(cfg.Sky)) or ""
		if key == skyKey then return end
		skyKey = key
		if sky then sky:Destroy() sky = nil end
		hide("Sky", key ~= "")
		if key == "" then return end
		sky = Instance.new("Sky")
		sky.Name = "PW_Sky"
		-- 預設除了六面貼圖，可能還帶星星數量、太陽月亮大小和貼圖
		for prop, value in pairs(custom == "" and preset.faces or {}) do
			pcall(function() sky[prop] = value end)
		end
		if custom ~= "" then
			for _, face in ipairs({ "Bk", "Dn", "Ft", "Lf", "Rt", "Up" }) do sky["Skybox" .. face] = custom end
		end
		sky.Parent = Lighting
	end

	local ambience
	local function updateAmbience()
		local id = asset(cfg.AmbienceId)
		if not (cfg.Ambience and id ~= "") then
			if ambience then ambience:Destroy() ambience = nil end
			return
		end
		if not ambience then
			ambience = Instance.new("Sound")
			ambience.Looped = true
			ambience.Parent = SoundService
		end
		if ambience.SoundId ~= id then ambience.SoundId = id end
		ambience.Volume = cfg.AmbienceVolume
		if not ambience.IsPlaying then ambience:Play() end
	end

	local folder = Instance.new("Folder")
	folder.Name = "PW_WorldFx"

	---- 天氣 ----
	local weatherPart, emitter, weatherKey
	local function updateWeather(camera)
		if not cfg.Weather then
			if weatherPart then weatherPart:Destroy() weatherPart, emitter, weatherKey = nil, nil, nil end
			return
		end
		if not weatherPart then
			weatherPart = Instance.new("Part")
			weatherPart.Anchored, weatherPart.CanCollide, weatherPart.CanQuery, weatherPart.CanTouch = true, false, false, false
			weatherPart.Transparency = 1
			weatherPart.Size = Vector3.new(100, 1, 100)
			emitter = Instance.new("ParticleEmitter")
			emitter.EmissionDirection = Enum.NormalId.Bottom
			emitter.LightInfluence = 0
			emitter.Parent = weatherPart
			weatherPart.Parent = folder
		end
		weatherPart.CFrame = CFrame.new(camera.CFrame.Position + Vector3.new(0, cfg.Height, 0))
		local key = table.concat({ cfg.Preset, cfg.Intensity, cfg.Rate, cfg.Height, cfg.Speed, cfg.Glow, cfg.Size, cfg.Spread, cfg.Wind, cfg.WindAngle, cfg.WeatherColor:ToHex() }, "|")
		if key == weatherKey then return end
		weatherKey = key
		-- 下雪 / 下雨 / 暴風雪：數量、速度、大小
		local base = ({ { 250, 11, 0.25 }, { 600, 65, 0.6 }, { 900, 30, 0.35 } })[cfg.Preset]
		local speed = base[2] * cfg.Speed
		local life = math.clamp((cfg.Height + 20) / speed, 0.2, 10)
		emitter.Rate = base[1] * cfg.Rate * cfg.Intensity
		emitter.Speed = NumberRange.new(speed * 0.85, speed * 1.15)
		emitter.Lifetime = NumberRange.new(life, life * 1.15)
		emitter.Size = NumberSequence.new(base[3] * cfg.Size)
		emitter.SpreadAngle = Vector2.new(20 * cfg.Spread, 20 * cfg.Spread)
		emitter.Color = ColorSequence.new(cfg.WeatherColor)
		emitter.LightEmission = cfg.Glow
		emitter.Squash = NumberSequence.new(cfg.Preset == 2 and 2.5 or 0)
		emitter.Orientation = cfg.Preset == 2 and Enum.ParticleOrientation.VelocityParallel or Enum.ParticleOrientation.FacingCamera
		local angle = math.rad(cfg.WindAngle)
		local wind = cfg.Wind + (cfg.Preset == 3 and 8 or 0)
		emitter.Acceleration = Vector3.new(math.cos(angle) * wind, 0, math.sin(angle) * wind)
	end

	---- 閃電 ----
	local function segment(a, b, thickness, color, life)
		local part = Instance.new("Part")
		part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch, part.CastShadow = true, false, false, false, false
		part.Material = Enum.Material.Neon
		part.Color = color
		part.Size = Vector3.new(thickness / 10, thickness / 10, (b - a).Magnitude)
		part.CFrame = CFrame.lookAt((a + b) / 2, b)
		part.Parent = folder
		TweenService:Create(part, TweenInfo.new(life), { Transparency = 1 }):Play()
		Debris:AddItem(part, life)
		return part
	end
	local function jitter(amount)
		return Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * amount * 2
	end
	local function path(from, to, steps, amount, thickness, color, life)
		local points = { from }
		for i = 1, steps - 1 do points[#points + 1] = from:Lerp(to, i / steps) + jitter(amount) end
		points[#points + 1] = to
		for i = 1, #points - 1 do segment(points[i], points[i + 1], thickness, color, life) end
		return points
	end

	local function strike(camera)
		local angle, radius = math.random() * math.pi * 2, cfg.Distance * (0.3 + math.random() * 0.7)
		local flat = camera.CFrame.Position + Vector3.new(math.cos(angle) * radius, 0, math.sin(angle) * radius)
		local hit = workspace:Raycast(flat + Vector3.new(0, 50, 0), Vector3.new(0, -500, 0))
		local ground = hit and hit.Position or (flat - Vector3.new(0, 10, 0))
		local points = path(ground + Vector3.new(0, cfg.BoltHeight, 0), ground, 16, cfg.Jagged, cfg.Thickness, cfg.BoltColor, 0.35)
		for _ = 1, cfg.Branches do
			local start = points[math.random(2, #points - 2)]
			path(start, start + Vector3.new(math.random(-20, 20), -math.random(8, 30), math.random(-20, 20)), 5, cfg.Jagged * 0.4, cfg.Thickness * 0.35, cfg.BoltColor, 0.25)
		end
		if cfg.Flash > 0 then
			local flash = Instance.new("ColorCorrectionEffect")
			flash.Brightness = cfg.Flash / 40
			flash.Parent = Lighting
			TweenService:Create(flash, TweenInfo.new(0.3), { Brightness = 0 }):Play()
			Debris:AddItem(flash, 0.35)
		end
		if cfg.Sparks then
			for _ = 1, cfg.SparkCount do
				local direction = (jitter(1) + Vector3.new(0, 0.7, 0)).Unit
				local length = cfg.SparkDistance * (0.4 + math.random() * 0.6)
				path(ground, ground + direction * length, 3, cfg.SparkJagged * 0.2, cfg.SparkThickness, cfg.SparkColor, math.clamp(length / cfg.SparkSpeed, 0.1, 1.5))
			end
		end
		if cfg.Explosion and cfg.ExplosionSize > 0 then
			local ball = Instance.new("Part")
			ball.Shape = Enum.PartType.Ball
			ball.Anchored, ball.CanCollide, ball.CanQuery, ball.CanTouch, ball.CastShadow = true, false, false, false, false
			ball.Material = Enum.Material.Neon
			ball.Color = cfg.ExplosionColor
			ball.Size = Vector3.one
			ball.Position = ground
			ball.Parent = folder
			TweenService:Create(ball, TweenInfo.new(0.35), { Size = Vector3.one * cfg.ExplosionSize * 30, Transparency = 1 }):Play()
			Debris:AddItem(ball, 0.4)
			for _ = 1, cfg.ExplosionBolts do
				path(ground, ground + jitter(1).Unit * cfg.ExplosionSize * 30, 4, 1.5, 1.5, cfg.ExplosionColor, 0.25)
			end
		end
		local id = asset(cfg.ThunderId)
		if cfg.Thunder and id ~= "" then
			task.delay(cfg.ThunderDelay and (ground - camera.CFrame.Position).Magnitude / 343 or 0, function()
				local sound = Instance.new("Sound")
				sound.SoundId = id
				sound.Volume = cfg.ThunderVolume
				sound.Parent = SoundService
				sound:Play()
				Debris:AddItem(sound, 10)
			end)
		end
	end

	---- 每幀套用 ----
	local savedFov, nextStrike, lastLook = nil, 0, nil
	local function step()
		local camera = workspace.CurrentCamera
		if folder.Parent ~= camera then folder.Parent = camera end

		local on = cfg.Light
		set(on and cfg.ClockOn, Lighting, "ClockTime", cfg.Clock)
		set(on and cfg.LatitudeOn, Lighting, "GeographicLatitude", cfg.Latitude)
		set(on and cfg.BrightnessOn, Lighting, "Brightness", cfg.Brightness)
		set(on and cfg.ExposureOn, Lighting, "ExposureCompensation", cfg.Exposure)
		set(on and cfg.NoShadows, Lighting, "GlobalShadows", false)
		set(on and cfg.SoftnessOn, Lighting, "ShadowSoftness", cfg.Softness)
		set(on and cfg.StyleOn, Lighting, "LightingStyle", cfg.Style)
		set(on and cfg.ShadowColorOn, Lighting, "ShadowColor", cfg.ShadowColor)
		set(on and cfg.Quality, Lighting, "PrioritizeLightingQuality", true)
		set(on and cfg.AmbientOn, Lighting, "Ambient", cfg.Indoor)
		set(on and cfg.AmbientOn, Lighting, "OutdoorAmbient", cfg.Outdoor)
		set(on and cfg.ShiftOn, Lighting, "ColorShift_Top", cfg.ShiftTop)
		set(on and cfg.ShiftOn, Lighting, "ColorShift_Bottom", cfg.ShiftBottom)
		set(on and cfg.DiffuseOn, Lighting, "EnvironmentDiffuseScale", cfg.Diffuse)
		set(on and cfg.SpecularOn, Lighting, "EnvironmentSpecularScale", cfg.Specular)
		hide("Atmosphere", on and cfg.FogOn)
		set(on and cfg.FogOn, Lighting, "FogColor", cfg.FogColor)
		set(on and cfg.FogOn, Lighting, "FogStart", cfg.FogStart)
		set(on and cfg.FogOn, Lighting, "FogEnd", cfg.FogEnd)

		effect("Bloom", cfg.Bloom, "BloomEffect", { Intensity = cfg.BloomIntensity, Size = cfg.BloomSize, Threshold = cfg.BloomThreshold })
		effect("CC", cfg.CC, "ColorCorrectionEffect", { TintColor = cfg.Tint, Saturation = cfg.Saturation, Brightness = cfg.CCBrightness, Contrast = cfg.Contrast })
		if cfg.Grading then
			effect("Grading", true, "ColorGradingEffect", { TonemapperPreset = cfg.GradingPreset == 2 and Enum.TonemapperPreset.Retro or Enum.TonemapperPreset.Default })
		else
			effect("Grading", false)
		end
		effect("DOF", cfg.DOF, "DepthOfFieldEffect", { FarIntensity = cfg.DofFar, FocusDistance = cfg.DofFocus, InFocusRadius = cfg.DofRadius, NearIntensity = cfg.DofNear })
		effect("Rays", cfg.Rays, "SunRaysEffect", { Intensity = cfg.RaysIntensity, Spread = cfg.RaysSpread })
		-- 動態模糊：鏡頭轉得越快越模糊
		local look = camera.CFrame.LookVector
		local turned = lastLook and math.deg(math.acos(math.clamp(look:Dot(lastLook), -1, 1))) or 0
		lastLook = look
		effect("Blur", cfg.Blur, "BlurEffect", { Size = math.min(cfg.BlurIntensity, turned * cfg.BlurSensitivity * 4) })

		updateSky()
		updateAmbience()
		updateWeather(camera)
		if cfg.Bolt and cfg.Weather and cfg.Preset ~= 1 and os.clock() >= nextStrike then
			nextStrike = os.clock() + cfg.Interval * (0.6 + math.random() * 0.8)
			strike(camera)
		end

		if cfg.Fov then
			savedFov = savedFov or camera.FieldOfView
			camera.FieldOfView = cfg.FovValue
		elseif savedFov then
			camera.FieldOfView = savedFov
			savedFov = nil
		end
		if cfg.Stretch then
			camera.CFrame = camera.CFrame * CFrame.new(0, 0, 0, cfg.StretchX, 0, 0, 0, cfg.StretchY, 0, 0, 0, 1)
		end
	end

	---- 介面 ----
	local lightPage = window:CreatePage({Icon = "rbxassetid://8547258459"})
	local light = lightPage:CreateSection({Name = "光照", Size = 500, Side = "Left"})
	local tone = lightPage:CreateSection({Name = "色調與特效", Size = 500, Side = "Right"})

	toggle(light, "啟用光照調整", "Light")
	toggle(light, "自訂時間", "ClockOn") slider(light, "時間", "Clock", 0, 24, 0.01)
	toggle(light, "自訂緯度", "LatitudeOn") slider(light, "緯度", "Latitude", -90, 90, 0.1)
	toggle(light, "自訂亮度", "BrightnessOn") slider(light, "亮度", "Brightness", 0, 10, 0.01)
	toggle(light, "自訂曝光", "ExposureOn") slider(light, "曝光", "Exposure", -5, 5, 0.01)
	toggle(light, "關閉全域陰影", "NoShadows")
	toggle(light, "自訂陰影柔和度", "SoftnessOn") slider(light, "柔和度", "Softness", 0, 1, 0.01)
	toggle(light, "自訂光照風格", "StyleOn")
	light:CreateDropdown({Name = "風格", State = 1, Options = { "Realistic", "Soft" }, Callback = function(v)
		pcall(function() cfg.Style = v == 2 and Enum.LightingStyle.Soft or Enum.LightingStyle.Realistic end)
	end})
	toggle(light, "自訂陰影顏色", "ShadowColorOn") picker(light, "陰影顏色", "ShadowColor")
	toggle(light, "優先光照品質", "Quality")
	toggle(light, "自訂環境光", "AmbientOn") picker(light, "室內環境光", "Indoor") picker(light, "室外環境光", "Outdoor")
	toggle(light, "自訂色偏", "ShiftOn") picker(light, "上方色偏", "ShiftTop") picker(light, "下方色偏", "ShiftBottom")
	toggle(light, "自訂漫射比例", "DiffuseOn") slider(light, "漫射比例", "Diffuse", 0, 1, 0.01)
	toggle(light, "自訂反射比例", "SpecularOn") slider(light, "反射比例", "Specular", 0, 1, 0.01)
	toggle(light, "自訂霧", "FogOn") picker(light, "霧的顏色", "FogColor")
	slider(light, "霧起點", "FogStart", 0, 10000, 1) slider(light, "霧終點", "FogEnd", 0, 10000, 1)

	toggle(tone, "泛光 Bloom", "Bloom")
	slider(tone, "泛光強度", "BloomIntensity", 0, 1, 0.01) slider(tone, "泛光大小", "BloomSize", 0, 56, 1) slider(tone, "泛光門檻", "BloomThreshold", 0, 5, 0.01)
	toggle(tone, "色彩校正", "CC") picker(tone, "濾鏡顏色", "Tint")
	slider(tone, "飽和度", "Saturation", -1, 1, 0.01) slider(tone, "明亮度", "CCBrightness", -1, 1, 0.01) slider(tone, "對比", "Contrast", -1, 1, 0.01)
	toggle(tone, "色彩分級", "Grading") dropdown(tone, "分級預設", "GradingPreset", { "Default", "Retro" })
	toggle(tone, "景深", "DOF")
	slider(tone, "遠景模糊", "DofFar", 0, 1, 0.01) slider(tone, "對焦距離", "DofFocus", 0, 1000, 1)
	slider(tone, "清晰範圍", "DofRadius", 0, 500, 1) slider(tone, "近景模糊", "DofNear", 0, 1, 0.01)
	toggle(tone, "動態模糊", "Blur")
	slider(tone, "模糊強度", "BlurIntensity", 0, 56, 1) slider(tone, "模糊靈敏度", "BlurSensitivity", 0, 5, 0.1)
	toggle(tone, "太陽光束", "Rays")
	slider(tone, "光束強度", "RaysIntensity", 0, 1, 0.01) slider(tone, "光束擴散", "RaysSpread", 0, 1, 0.01)

	local skyPage = window:CreatePage({Icon = "rbxassetid://8547236654"})
	local scene = skyPage:CreateSection({Name = "天空 / 聲音 / 鏡頭", Size = 500, Side = "Left"})
	local weather = skyPage:CreateSection({Name = "天氣", Size = 241, Side = "Right"})
	local bolt = skyPage:CreateSection({Name = "閃電（下雨或暴風雪時）", Size = 241, Side = "Right"})

	local skyNames = {}
	for i, preset in ipairs(SKYBOXES) do skyNames[i] = preset.name end
	toggle(scene, "啟用天空", "SkyOn")
	dropdown(scene, "天空預設", "Sky", skyNames)
	textbox(scene, "自訂天空圖片 ID（留空用預設）", "CustomSky")
	toggle(scene, "環境音", "Ambience")
	textbox(scene, "聲音 ID", "AmbienceId")
	slider(scene, "音量", "AmbienceVolume", 0, 10, 0.01)
	toggle(scene, "自訂視角 FOV", "Fov")
	slider(scene, "視角", "FovValue", 30, 120, 1)
	toggle(scene, "拉伸解析度", "Stretch")
	slider(scene, "X 比例", "StretchX", 0.01, 1, 0.01)
	slider(scene, "Y 比例", "StretchY", 0.01, 1, 0.01)

	toggle(weather, "啟用天氣", "Weather") picker(weather, "天氣顏色", "WeatherColor")
	dropdown(weather, "種類", "Preset", { "下雪", "下雨", "暴風雪" })
	slider(weather, "強度", "Intensity", 0, 2, 0.01) slider(weather, "數量", "Rate", 0, 3, 0.01)
	slider(weather, "高度", "Height", 10, 100, 1) slider(weather, "速度", "Speed", 0.5, 3, 0.01)
	slider(weather, "發光", "Glow", 0, 1, 0.01) slider(weather, "大小", "Size", 0.5, 2, 0.01)
	slider(weather, "散布", "Spread", 0, 3, 0.01)
	slider(weather, "風力", "Wind", 0, 20, 0.1) slider(weather, "風向", "WindAngle", 0, 360, 1)

	toggle(bolt, "啟用閃電", "Bolt") picker(bolt, "閃電顏色", "BoltColor")
	slider(bolt, "間隔秒數", "Interval", 0.2, 10, 0.1) slider(bolt, "距離", "Distance", 10, 200, 1)
	slider(bolt, "高度", "BoltHeight", 50, 400, 1) slider(bolt, "粗細", "Thickness", 0.5, 12, 0.1)
	slider(bolt, "曲折度", "Jagged", 0, 20, 0.1) slider(bolt, "分支數", "Branches", 0, 24, 1)
	slider(bolt, "閃光", "Flash", 0, 20, 0.1)
	toggle(bolt, "火花", "Sparks") picker(bolt, "火花顏色", "SparkColor")
	slider(bolt, "火花數量", "SparkCount", 0, 40, 1) slider(bolt, "火花粗細", "SparkThickness", 0.2, 8, 0.1)
	slider(bolt, "火花距離", "SparkDistance", 2, 50, 1) slider(bolt, "火花速度", "SparkSpeed", 2, 40, 1)
	slider(bolt, "火花曲折", "SparkJagged", 0, 12, 0.1)
	toggle(bolt, "落雷爆炸", "Explosion") picker(bolt, "爆炸顏色", "ExplosionColor")
	slider(bolt, "爆炸大小", "ExplosionSize", 0, 1, 0.01) slider(bolt, "爆炸電弧數", "ExplosionBolts", 0, 30, 1)
	toggle(bolt, "雷聲", "Thunder") textbox(bolt, "雷聲 ID", "ThunderId")
	slider(bolt, "雷聲音量", "ThunderVolume", 0, 3, 0.01) toggle(bolt, "雷聲依距離延遲", "ThunderDelay")

	RunService:BindToRenderStep("PW_WorldVisuals", Enum.RenderPriority.Camera.Value + 1, step)

	return function()
		RunService:UnbindFromRenderStep("PW_WorldVisuals")
		for _, key in ipairs({ "Light", "Bloom", "CC", "Grading", "DOF", "Blur", "Rays", "SkyOn", "Ambience", "Weather", "Bolt", "Fov", "Stretch" }) do
			cfg[key] = false
		end
		step()
		folder:Destroy()
	end
end
end)()
local unloadWorld = worldVisuals(window)
local selfVisuals = (function()
-- 自身視覺：AimSight 準星（照 dffsdftxt 的 Yokai AimSight，只畫在自己的畫面上）
-- 用法：local unload = require(this)(window)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local FONTS = {
	{ "Bodoni (Video)", Enum.Font.Bodoni }, { "Garamond", Enum.Font.Garamond }, { "Antique", Enum.Font.Antique },
	{ "Legacy", Enum.Font.Legacy }, { "Arcade", Enum.Font.Arcade }, { "Gotham", Enum.Font.Gotham },
	{ "GothamBold", Enum.Font.GothamBold }, { "GothamBlack", Enum.Font.GothamBlack }, { "Code", Enum.Font.Code },
	{ "SourceSans", Enum.Font.SourceSans }, { "SourceSansBold", Enum.Font.SourceSansBold },
	{ "Fantasy", Enum.Font.Fantasy }, { "Cartoon", Enum.Font.Cartoon }, { "Highway", Enum.Font.Highway },
	{ "Michroma", Enum.Font.Michroma },
}

return function(window)
	local LP = Players.LocalPlayer
	local cfg = {
		Enabled = false, Rainbow = false, FollowMouse = true,
		Scale = 100, Thickness = 9, Gap = 8, MinLength = 16, MaxLength = 32,
		RotSpeed = 8, Pulse = 25, Color = Color3.new(1, 1, 1),
		Text = "Yokai.win", TextSize = 20, TextY = 34, Font = 1,
		Glow = true, GlowStrength = 90, GlowSize = 100,
		Gradient = true, Color2 = Color3.fromRGB(190, 120, 255), Period = 3,
	}

	---- 畫面 ----
	local gui = Instance.new("ScreenGui")
	gui.Name = "PW_AimSight"
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 2147483647
	gui.ResetOnSpawn = false
	gui.Enabled = false
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromOffset(300, 32)
	label.AnchorPoint = Vector2.new(0.5, 0.5)
	label.Active = false
	label.ZIndex = 2
	label.Parent = gui
	-- 和選單勾選框同一種發光：UIShadow、模糊 10、顏色比本體淡一點
	local function newGlow()
		local frame = Instance.new("Frame")
		frame.AnchorPoint = Vector2.new(0.5, 0.5)
		frame.BackgroundColor3 = Color3.new(0, 0, 0)
		frame.BackgroundTransparency = 0.99
		frame.BorderSizePixel = 0
		frame.Visible = false
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0.5, 0)
		corner.Parent = frame
		local ok, shadow = pcall(Instance.new, "UIShadow")
		if not ok then return end -- 舊版用戶端沒有 UIShadow 就不發光
		shadow.Parent = frame
		frame.Parent = gui
		return { frame = frame, shadow = shadow }
	end
	local function paintGlow(glow, color, strength, spread)
		local h, sat, value = color:ToHSV()
		-- 一項一項設，某項失敗才不會連累其他項
		pcall(function() glow.shadow.Color = Color3.fromHSV(h, sat * 0.67, math.min(1, value * 1.07)) end)
		pcall(function() glow.shadow.Transparency = 1 - strength end)
		pcall(function() glow.shadow.BlurRadius = UDim.new(0, 10 * spread) end)
		glow.frame.Visible = true
	end
	local textGlow = newGlow()
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1.2
	stroke.Color = Color3.new(0, 0, 0)
	stroke.LineJoinMode = Enum.LineJoinMode.Round
	stroke.Parent = label
	-- 放在執行器的隱藏層，才會蓋在 Roblox 的 ESC 選單上面（和浮水印同一層）
	local okParent = pcall(function() gui.Parent = gethui() end)
	if not okParent or not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

	-- 四片菱形羽刃：四邊形要用執行器的 Drawing 才畫得出來
	local blades = {}
	pcall(function()
		for i = 1, 4 do
			local fill, edge = Drawing.new("Quad"), Drawing.new("Quad")
			fill.Filled, fill.ZIndex, fill.Visible = true, 10, false
			edge.Filled, edge.Thickness, edge.ZIndex, edge.Visible = false, 1, 11, false
			edge.Color = Color3.new(0, 0, 0)
			blades[i] = { fill = fill, edge = edge, glow = newGlow() }
		end
	end)

	local function rainbow(t)
		return Color3.new(math.sin(t * 0.6) * 0.5 + 0.5, math.sin(t * 0.6 + 2) * 0.5 + 0.5, math.sin(t * 0.6 + 4) * 0.5 + 0.5)
	end

	-- 轉到一圈的後段會放慢
	local function spinSpeed(progress, base)
		if progress < 0.6 then return base end
		local part = (progress - 0.6) / 0.35
		return base * math.max(1 - part * part * 0.7, 0.3)
	end

	local elapsed, turn = 0, 0
	local function step(dt)
		gui.Enabled = cfg.Enabled
		if not cfg.Enabled then
			for _, blade in ipairs(blades) do
				blade.fill.Visible, blade.edge.Visible = false, false
				if blade.glow then blade.glow.frame.Visible = false end
			end
			return
		end
		elapsed += dt
		turn = (turn + spinSpeed(turn, cfg.RotSpeed / 10) * dt) % 1

		local center = cfg.FollowMouse and UIS:GetMouseLocation() or workspace.CurrentCamera.ViewportSize / 2
		local color = cfg.Rainbow and rainbow(elapsed) or cfg.Color
		-- 漸層做法和光環一樣（整個準星一起在兩色間來回），但用自己的顏色和節拍，不跟光環連動
		if cfg.Gradient then
			color = color:Lerp(cfg.Color2, (1 - math.cos(elapsed / cfg.Period * math.pi * 2)) / 2)
		end

		label.Text = cfg.Text
		label.Font = FONTS[cfg.Font][2]
		label.TextSize = cfg.TextSize
		label.TextColor3 = color
		label.Position = UDim2.fromOffset(center.X, center.Y + cfg.TextY)

		local strength, spread = cfg.GlowStrength / 100, cfg.GlowSize / 100
		if textGlow then
			if cfg.Glow and cfg.Text ~= "" then
				textGlow.frame.Position = label.Position
				textGlow.frame.Size = UDim2.fromOffset(label.TextBounds.X * 0.85, cfg.TextSize * 0.5)
				paintGlow(textGlow, color, strength, spread)
			else
				textGlow.frame.Visible = false
			end
		end

		local scale = cfg.Scale / 100
		local pulse = math.sin(elapsed * cfg.Pulse / 10) * 0.5 + 0.5
		local minLength, maxLength = cfg.MinLength * scale, cfg.MaxLength * scale
		local length = minLength + (maxLength - minLength) * pulse * pulse
		local gap, width = cfg.Gap * scale, cfg.Thickness * scale

		for i, blade in ipairs(blades) do
			local a = math.rad(turn * 360) + (i - 1) * math.pi / 2
			local out = Vector2.new(math.cos(a), math.sin(a))
			local side = Vector2.new(-out.Y, out.X) * (width / 2)
			-- 最寬處在離內側尖端 38% 的位置
			local inner = center + out * gap
			local waist = center + out * (gap + length * 0.38)
			local tip = center + out * (gap + length)
			for _, quad in ipairs({ blade.fill, blade.edge }) do
				quad.PointA, quad.PointB, quad.PointC, quad.PointD = inner, waist + side, tip, waist - side
				quad.Visible = true
			end
			blade.fill.Color = color
			if blade.glow then
				if cfg.Glow then
					-- 發光塊沿著刀刃放，比刀刃四周多 2px，跟著一起轉
					local middle = center + out * (gap + length * 0.45)
					blade.glow.frame.Position = UDim2.fromOffset(middle.X, middle.Y)
					blade.glow.frame.Size = UDim2.fromOffset(length * 0.7 + 4, width * 0.45 + 4)
					blade.glow.frame.Rotation = math.deg(a)
					paintGlow(blade.glow, color, strength, spread)
				else
					blade.glow.frame.Visible = false
				end
			end
		end
	end

	---- 介面 ----
	local page = window:CreatePage({Icon = "rbxassetid://8547249956"})
	local sight = page:CreateSection({Name = "AimSight 準星", Size = 500, Side = "Left"})
	local text = page:CreateSection({Name = "準星文字", Size = 241, Side = "Right"})

	local glowSection = page:CreateSection({Name = "準星發光", Size = 241, Side = "Right"})
	glowSection:CreateToggle({Name = "準星發光", State = cfg.Glow, Callback = function(v) cfg.Glow = v end})

	local function toggle(name, key)
		sight:CreateToggle({Name = name, State = cfg[key], Callback = function(v) cfg[key] = v end})
	end
	local function slider(section, name, key, min, max)
		section:CreateSlider({Name = name, Min = min, Max = max, State = cfg[key], Decimals = 1, Callback = function(v) cfg[key] = v end})
	end

	toggle("啟用 AimSight", "Enabled")
	toggle("彩虹", "Rainbow")
	toggle("跟隨滑鼠", "FollowMouse")
	sight:CreateColorpicker({Name = "準星顏色", State = cfg.Color, Callback = function(v) cfg.Color = v end})
	toggle("準星漸層", "Gradient")
	sight:CreateColorpicker({Name = "漸層顏色", State = cfg.Color2, Callback = function(v) cfg.Color2 = v end})
	sight:CreateSlider({Name = "漸層週期 (秒)", Min = 1, Max = 10, State = cfg.Period, Decimals = 1, Callback = function(v) cfg.Period = v end})
	slider(sight, "準星大小 (%)", "Scale", 30, 250)
	slider(sight, "旋轉速度", "RotSpeed", 1, 30)
	slider(sight, "脈動速度", "Pulse", 0, 100)
	slider(sight, "刀刃寬度", "Thickness", 2, 25)
	slider(sight, "內側間距", "Gap", 1, 30)
	slider(sight, "最小長度", "MinLength", 5, 50)
	slider(sight, "最大長度", "MaxLength", 10, 70)

	text:CreateTextbox({Name = "文字內容", State = cfg.Text, Callback = function(v) cfg.Text = v end})
	slider(text, "文字大小", "TextSize", 8, 50)
	slider(text, "文字上下位移", "TextY", -100, 100)
	local names = {}
	for i, entry in ipairs(FONTS) do names[i] = entry[1] end
	text:CreateDropdown({Name = "字型", State = cfg.Font, Options = names, Callback = function(v) cfg.Font = v end})

	slider(glowSection, "發光亮度 (%)", "GlowStrength", 10, 100)
	slider(glowSection, "發光大小 (%)", "GlowSize", 50, 250)

	RunService:BindToRenderStep("PW_SelfVisuals", Enum.RenderPriority.Last.Value, step)

	return function()
		RunService:UnbindFromRenderStep("PW_SelfVisuals")
		gui:Destroy()
		for _, blade in ipairs(blades) do
			blade.fill:Remove()
			blade.edge:Remove()
		end
	end
end
end)()
local unloadSelf = selfVisuals(window)

-- 偽裝分頁
local spoof = (function()
-- 偽裝：名稱、顯示名稱、頭像（只改自己畫面上看到的，其他人看到的不變）
-- 邏輯取自 kh_Luarmor1 的 player_spoofer（GuiNameSpoofer / GuiThumbnailSpoofer / CharacterSpoof），
-- kh 依賴的 Rivals 介面路徑和函式庫改成一般遊戲可用的寫法
-- 用法：local unload = require(this)(window)
return function(window)
	local Players = game:GetService("Players")
	local CoreGui = game:GetService("CoreGui")
	local LP = Players.LocalPlayer

	local function fresh()
		return { NameOn = false, Name = "", DisplayOn = false, Display = "", AvatarOn = false, Avatar = "" }
	end
	local cfg = { Self = fresh(), Others = fresh() }
	local function scope(player) return player == LP and cfg.Self or cfg.Others end
	local function presented(player)
		local c = scope(player)
		return (c.NameOn and c.Name ~= "") and c.Name or player.Name
	end
	local function presentedDisplay(player)
		local c = scope(player)
		return (c.DisplayOn and c.Display ~= "") and c.Display or player.DisplayName
	end
	local function avatarId(player)
		local c = scope(player)
		if not c.AvatarOn then return nil end
		local id = tonumber(c.Avatar)
		return id and id > 0 and id % 1 == 0 and id or nil
	end

	---- 監看畫面上的物件 ----
	-- 對 CoreGui 的選單、PlayerGui、各角色底下符合 classes 的物件呼叫 found
	local function watchRoots(connections, classes, found)
		local function matches(item)
			for _, class in ipairs(classes) do
				if item:IsA(class) then return true end
			end
			return false
		end
		local function watch(root)
			if not root then return end
			connections[#connections + 1] = root.DescendantAdded:Connect(function(item)
				if matches(item) then found(item) end
			end)
			for _, item in ipairs(root:GetDescendants()) do
				if matches(item) then found(item) end
			end
		end
		for _, name in ipairs({ "RobloxGui", "ExperienceChat", "PlayerList" }) do
			pcall(function() watch(CoreGui:FindFirstChild(name)) end)
		end
		watch(LP:FindFirstChildOfClass("PlayerGui"))
		local function watchPlayer(player)
			connections[#connections + 1] = player.CharacterAdded:Connect(watch)
			watch(player.Character)
		end
		for _, player in ipairs(Players:GetPlayers()) do watchPlayer(player) end
		connections[#connections + 1] = Players.PlayerAdded:Connect(watchPlayer)
	end

	---- 名稱（GuiNameSpoofer）----
	local names -- 開啟中的狀態
	local function replaceAll(text, find, with)
		local parts, position, count = {}, 1, 0
		while true do
			local from, to = text:find(find, position, true)
			if from == nil then break end
			if position < from then table.insert(parts, text:sub(position, from - 1)) end
			table.insert(parts, with)
			count += 1
			position = to + 1
		end
		if count == 0 then return text, 0 end
		if position <= #text then table.insert(parts, text:sub(position)) end
		return table.concat(parts), count
	end
	local function rewrite(textObject)
		local entry = names.entries[textObject]
		if entry == nil then return end
		local current = textObject.Text
		local tracked = entry.tracked
		local original = current
		if tracked ~= nil and current == tracked.spoofed then original = tracked.original end
		local spoofed, matched = original, false
		for _, candidate in ipairs(names.candidates) do
			local show = candidate.kind == "Name" and presented(candidate.player) or presentedDisplay(candidate.player)
			local result, count = replaceAll(spoofed, candidate.name, show)
			if count > 0 then matched, spoofed = true, result end
		end
		if not matched then
			entry.tracked = nil
			if original ~= current then textObject.Text = original end
			return
		end
		entry.tracked = { original = original, spoofed = spoofed }
		if current ~= spoofed then textObject.Text = spoofed end
	end
	local function buildCandidates()
		local list = {}
		for _, player in ipairs(Players:GetPlayers()) do
			table.insert(list, { player = player, kind = "Name", name = player.Name })
			table.insert(list, { player = player, kind = "DisplayName", name = player.DisplayName })
		end
		-- 長的先換，免得短名字把長名字切開；一樣長時顯示名稱優先（名牌顯示的是它）
		table.sort(list, function(a, b)
			if #a.name ~= #b.name then return #a.name > #b.name end
			if a.name ~= b.name then return a.name < b.name end
			return a.kind < b.kind
		end)
		names.candidates = list
	end
	local function refreshNames()
		if not names then return end
		for textObject in pairs(names.entries) do rewrite(textObject) end
	end
	local function loadNames()
		names = { entries = {}, candidates = {}, connections = {} }
		buildCandidates()
		local state = names
		watchRoots(state.connections, { "TextLabel", "TextButton" }, function(textObject)
			if state.entries[textObject] then return end
			local entry = {}
			state.entries[textObject] = entry
			entry.changed = textObject:GetPropertyChangedSignal("Text"):Connect(function()
				if names == state then rewrite(textObject) end
			end)
			entry.destroying = textObject.Destroying:Connect(function()
				entry.changed:Disconnect()
				entry.destroying:Disconnect()
				state.entries[textObject] = nil
			end)
			rewrite(textObject)
		end)
		local function playersChanged()
			task.defer(function()
				if names ~= state then return end
				buildCandidates()
				refreshNames()
			end)
		end
		table.insert(state.connections, Players.PlayerAdded:Connect(playersChanged))
		table.insert(state.connections, Players.PlayerRemoving:Connect(playersChanged))
	end
	local function revertNames()
		local state = names
		if not state then return end
		names = nil
		for _, c in ipairs(state.connections) do c:Disconnect() end
		for textObject, entry in pairs(state.entries) do
			entry.changed:Disconnect()
			entry.destroying:Disconnect()
			local tracked = entry.tracked
			if tracked and textObject.Text == tracked.spoofed then textObject.Text = tracked.original end
		end
	end
	local function applyNames()
		local function wanted(c) return (c.NameOn and c.Name ~= "") or (c.DisplayOn and c.Display ~= "") end
		if not (wanted(cfg.Self) or wanted(cfg.Others)) then revertNames() return end
		if names then refreshNames() else loadNames() end
	end

	---- 頭像圖示（GuiThumbnailSpoofer）----
	local thumbs
	local spoofsByUserId = {}
	local function rewriteUrl(url)
		local key
		if url:sub(1, 11) == "rbxthumb://" then
			key = "id"
		elseif url:find("roblox%.com/[%w%-]+%-thumbnail") then
			key = "userId"
		else
			return nil
		end
		local changed = false
		local result = url:gsub(key .. "=(%d+)", function(number)
			local replacement = spoofsByUserId[tonumber(number)]
			if replacement then
				changed = true
				return key .. "=" .. replacement
			end
			return key .. "=" .. number
		end)
		return changed and result or nil
	end
	local function rewriteImage(image)
		local entry = thumbs.entries[image]
		if entry == nil then return end
		local current = image.Image
		if entry.spoofed ~= nil and current == entry.spoofed then
			local again = rewriteUrl(entry.original or "")
			if again == nil and entry.original ~= nil then
				entry.spoofed = nil
				image.Image = entry.original
				return
			end
			if again == nil or again == current then return end
			entry.spoofed = again
			image.Image = again
			return
		end
		entry.original = current
		local spoofed = rewriteUrl(current)
		entry.spoofed = spoofed
		if spoofed ~= nil and spoofed ~= current then image.Image = spoofed end
	end
	local function loadThumbs()
		thumbs = { entries = {}, connections = {} }
		local state = thumbs
		watchRoots(state.connections, { "ImageLabel", "ImageButton" }, function(image)
			if state.entries[image] then return end
			local entry = {}
			state.entries[image] = entry
			entry.changed = image:GetPropertyChangedSignal("Image"):Connect(function()
				if thumbs == state then rewriteImage(image) end
			end)
			entry.destroying = image.Destroying:Connect(function()
				entry.changed:Disconnect()
				entry.destroying:Disconnect()
				state.entries[image] = nil
			end)
			rewriteImage(image)
		end)
	end
	local function revertThumbs()
		local state = thumbs
		if not state then return end
		thumbs = nil
		for _, c in ipairs(state.connections) do c:Disconnect() end
		for image, entry in pairs(state.entries) do
			entry.changed:Disconnect()
			entry.destroying:Disconnect()
			if entry.original and entry.spoofed and image.Image == entry.spoofed then image.Image = entry.original end
		end
	end

	---- 角色外觀（CharacterSpoof）----
	local function isAny(item, classes)
		for _, class in ipairs(classes) do
			if item:IsA(class) then return true end
		end
		return false
	end
	local CLOTHES = { "Accessory", "Shirt", "Pants", "ShirtGraphic" }
	local HEAD_DECOR = { "Decal", "SurfaceAppearance", "SpecialMesh" }

	local function findAttachment(character, name)
		for _, part in ipairs(character:GetChildren()) do
			if part:IsA("BasePart") then
				local attachment = part:FindFirstChild(name)
				if attachment and attachment:IsA("Attachment") then return attachment end
			end
		end
		return nil
	end
	local function attach(accessory, character)
		local handle = accessory:FindFirstChild("Handle")
		if handle and handle:IsA("BasePart") then
			for _, child in ipairs(handle:GetChildren()) do
				if child:IsA("Weld") or child:IsA("WeldConstraint") or child:IsA("ManualWeld") then child:Destroy() end
			end
			local own = handle:FindFirstChildOfClass("Attachment")
			local target = own and findAttachment(character, own.Name)
			if target then
				handle.Anchored = false
				local weld = Instance.new("Weld")
				weld.Name = "AccessoryWeld"
				weld.Part0 = handle
				weld.Part1 = target.Parent
				weld.C0 = own.CFrame
				weld.C1 = target.CFrame
				weld.Parent = handle
			end
		end
		accessory.Parent = character
	end

	local function newLook(character)
		local look = {
			character = character, spoofed = {}, stashed = {}, decorStashed = {}, decorAdded = {},
			colors = {}, head = nil, connections = {}, done = false,
		}
		local function onChild(item)
			if look.spoofed[item] then return end
			if item:IsA("BasePart") then
				if look.colors[item] == nil then look.colors[item] = item.Color end
				return
			end
			if not isAny(item, CLOTHES) then return end
			task.defer(function()
				if look.done or look.spoofed[item] or item.Parent ~= character then return end
				item.Parent = nil
				look.stashed[item] = true
			end)
		end
		table.insert(look.connections, character.ChildAdded:Connect(onChild))
		for _, item in ipairs(character:GetChildren()) do onChild(item) end
		return look
	end
	local function applySource(look, model)
		local character = look.character
		local head = character:FindFirstChild("Head")
		if head and head:IsA("BasePart") then
			look.head = { Transparency = head.Transparency }
			if head:IsA("MeshPart") then
				look.head.MeshId, look.head.TextureID = head.MeshId, head.TextureID
			end
		end
		for _, item in ipairs(model:GetChildren()) do
			if item:IsA("Accessory") then
				item.Parent = nil
				look.spoofed[item] = true
				attach(item, character)
			elseif item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") then
				look.spoofed[item] = true
				item.Parent = character
			elseif item:IsA("BasePart") then
				local part = character:FindFirstChild(item.Name)
				if part and part:IsA("BasePart") then part.Color = item.Color end
			end
		end
		local from, to = model:FindFirstChild("Head"), character:FindFirstChild("Head")
		if from and to and from:IsA("BasePart") and to:IsA("BasePart") then
			for _, item in ipairs(to:GetChildren()) do
				if isAny(item, HEAD_DECOR) then
					item.Parent = nil
					look.decorStashed[item] = true
				end
			end
			for _, item in ipairs(from:GetChildren()) do
				if isAny(item, HEAD_DECOR) then
					table.insert(look.decorAdded, item)
					item.Parent = to
				end
			end
			to.Transparency = from.Transparency
			if from:IsA("MeshPart") and to:IsA("MeshPart") then
				-- 有些頭部屬性不給腳本改，改不了就保留原本的
				pcall(function() to.MeshId = from.MeshId end)
				pcall(function() to.TextureID = from.TextureID end)
			end
		end
	end
	local function restoreLook(look)
		if look.done then return end
		look.done = true
		for _, c in ipairs(look.connections) do c:Disconnect() end
		local character = look.character
		if character.Parent == nil then return end
		for _, item in ipairs(character:GetChildren()) do
			if look.spoofed[item] then item:Destroy() end
		end
		for item in pairs(look.stashed) do
			if item:IsA("Accessory") then attach(item, character) else item.Parent = character end
		end
		for part, color in pairs(look.colors) do
			if part.Parent then part.Color = color end
		end
		for _, item in ipairs(look.decorAdded) do item:Destroy() end
		local head = character:FindFirstChild("Head")
		if head and head:IsA("BasePart") then
			for item in pairs(look.decorStashed) do item.Parent = head end
			if look.head then
				head.Transparency = look.head.Transparency
				if head:IsA("MeshPart") and look.head.MeshId then
					pcall(function() head.MeshId = look.head.MeshId end)
					pcall(function() head.TextureID = look.head.TextureID end)
				end
			end
		end
	end

	local looks, tickets, descriptions = {}, {}, {}
	local function dress(player)
		if looks[player] then
			restoreLook(looks[player])
			looks[player] = nil
		end
		local ticket = (tickets[player] or 0) + 1
		tickets[player] = ticket
		local id, character = avatarId(player), player.Character
		if not id or not character then return end
		task.spawn(function()
			local ok, err = pcall(function()
				local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 10)
				if not humanoid then return end
				local started = os.clock()
				while not player:HasAppearanceLoaded() and os.clock() - started < 5 do task.wait(0.1) end
				descriptions[id] = descriptions[id] or Players:GetHumanoidDescriptionFromUserIdAsync(id)
				local model = Players:CreateHumanoidModelFromDescriptionAsync(descriptions[id], humanoid.RigType)
				if tickets[player] == ticket and player.Character == character then
					looks[player] = newLook(character)
					applySource(looks[player], model)
				end
				model:Destroy()
			end)
			if not ok then warn("[PuppyWare] 頭像套用失敗：" .. tostring(err)) end
		end)
	end

	local avatarConnections = {}
	local watching = false
	local function applyAvatars()
		table.clear(spoofsByUserId)
		local any = false
		for _, player in ipairs(Players:GetPlayers()) do
			local id = avatarId(player)
			if id then
				spoofsByUserId[player.UserId] = id
				any = true
			end
		end
		if any then
			if thumbs then
				for image in pairs(thumbs.entries) do rewriteImage(image) end
			else
				loadThumbs()
			end
		else
			revertThumbs()
		end
		for _, player in ipairs(Players:GetPlayers()) do dress(player) end
		local wanted = avatarId(LP) ~= nil or cfg.Others.AvatarOn
		if wanted and not watching then
			watching = true
			local function watch(player)
				table.insert(avatarConnections, player.CharacterAdded:Connect(function()
					local id = avatarId(player)
					if id then
						spoofsByUserId[player.UserId] = id
						dress(player)
					end
				end))
			end
			for _, player in ipairs(Players:GetPlayers()) do watch(player) end
			table.insert(avatarConnections, Players.PlayerAdded:Connect(function(player)
				watch(player)
				local id = avatarId(player)
				if id then spoofsByUserId[player.UserId] = id end
			end))
		elseif not wanted and watching then
			watching = false
			for _, c in ipairs(avatarConnections) do c:Disconnect() end
			table.clear(avatarConnections)
		end
	end

	---- 骨架外觀（只改外觀）----
	-- 真正的骨架由伺服器決定，這裡是把自己的身體藏起來，疊一個指定骨架的假身體跟著走
	local RunService = game:GetService("RunService")
	local ANIMATIONS = {
		R6 = { idle = 180435571, walk = 180426354, run = 180426354, jump = 125750702, fall = 180436148, climb = 180436334, sit = 178130996 },
		R15 = { idle = 507766388, walk = 507777826, run = 507767714, jump = 507765000, fall = 507767968, climb = 507765644, sit = 2506281703, swim = 913384386, swimidle = 913389285 },
	}
	-- Roblox 官方動作包（只有 R15）。ID 是從官方目錄的動作包內容讀出來的
	local PACKS = {
		{ name = "Rthro", idle = 10921259953, idle2 = 10921258489, walk = 10921269718, run = 10921261968, jump = 10921263860, fall = 10921262864, climb = 10921257536, swim = 10921264784, swimidle = 10921265698 },
		{ name = "魔法師", idle = 10921144709, idle2 = 10921145797, walk = 10921152678, run = 10921148209, jump = 10921149743, fall = 10921148939, climb = 10921143404, swim = 10921150788, swimidle = 10921151661 },
		{ name = "玩具", idle = 10921301576, idle2 = 10921302207, walk = 10921312010, run = 10921306285, jump = 10921308158, fall = 10921307241, climb = 10921300839, swim = 10921309319, swimidle = 10921310341 },
		{ name = "復古", idle = 10921230744, idle2 = 10921232093, walk = 10921244891, run = 10921240218, jump = 10921242013, fall = 10921241244, climb = 10921229866, swim = 10921243048, swimidle = 10921244018 },
		{ name = "殭屍", idle = 10921344533, idle2 = 10921345304, walk = 10921355261, run = 616163682, jump = 10921351278, fall = 10921350320, climb = 10921343576, swim = 10921352344, swimidle = 10921353442 },
		{ name = "卡通", idle = 10921071918, idle2 = 10921072875, walk = 10921082452, run = 10921076136, jump = 10921078135, fall = 10921077030, climb = 10921070953, swim = 10921079380, swimidle = 10921081059 },
		{ name = "活潑", idle = 10921054344, idle2 = 10921055107, walk = 10980888364, run = 10921057244, jump = 10921062673, fall = 10921061530, climb = 10921053544, swim = 10921063569, swimidle = 10922582160 },
		{ name = "忍者", idle = 10921155160, idle2 = 10921155867, walk = 10921162768, run = 10921157929, jump = 10921160088, fall = 10921159222, climb = 10921154678, swim = 10921161002, swimidle = 10922757002 },
		{ name = "長輩", idle = 10921101664, idle2 = 10921102574, walk = 10921111375, run = 10921104374, jump = 10921107367, fall = 10921105765, climb = 10921100400, swim = 10921108971, swimidle = 10921110146 },
		{ name = "時尚", idle = 10921272275, idle2 = 10921273958, walk = 10921283326, run = 10921276116, jump = 10921279832, fall = 10921278648, climb = 10921271391, swim = 10921281000, swimidle = 10921281964 },
		{ name = "吸血鬼", idle = 10921315373, idle2 = 10921316709, walk = 10921326949, run = 10921320299, jump = 10921322186, fall = 10921321317, climb = 10921314188, swim = 10921324408, swimidle = 10921325443 },
		{ name = "機器人", idle = 10921248039, idle2 = 10921248831, walk = 10921255446, run = 10921250460, jump = 10921252123, fall = 10921251156, climb = 10921247141, swim = 10921253142, swimidle = 10921253767 },
		{ name = "漂浮", idle = 10921132962, idle2 = 10921133721, walk = 10921140719, run = 10921135644, jump = 10921137402, fall = 10921136539, climb = 10921132092, swim = 10921138209, swimidle = 10921139478 },
		{ name = "超級英雄", idle = 10921288909, idle2 = 10921290167, walk = 10921298616, run = 10921291831, jump = 10921294559, fall = 10921293373, climb = 10921286911, swim = 10921295495, swimidle = 10921297391 },
		{ name = "狼人", idle = 10921330408, idle2 = 10921333667, walk = 10921342074, run = 10921336997, jump = 1083218792, fall = 10921337907, climb = 10921329322, swim = 10921340419, swimidle = 10921341319 },
		{ name = "太空人", idle = 10921034824, idle2 = 10921036806, walk = 10921046031, run = 10921039308, jump = 10921042494, fall = 10921040576, climb = 10921032124, swim = 10921044000, swimidle = 10921045006 },
		{ name = "騎士", idle = 10921117521, idle2 = 10921118894, walk = 10921127095, run = 10921121197, jump = 10921123517, fall = 10921122579, climb = 10921116196, swim = 10921125160, swimidle = 10921125935 },
		{ name = "海盜", idle = 750781874, idle2 = 750782770, walk = 750785693, run = 750783738, jump = 750782230, fall = 750780242, climb = 750779899, swim = 750784579, swimidle = 750785176 },
	}
	local packChoice = 1 -- 1 原本，之後依 PACKS 順序
	-- 回傳這個骨架要用的動作：R15 有選動作包就蓋掉預設
	local function animationSet(rigName)
		local set = table.clone(ANIMATIONS[rigName])
		local pack = rigName == "R15" and PACKS[packChoice - 1]
		if pack then
			for name, id in pairs(pack) do
				if name ~= "name" then set[name] = id end
			end
		end
		return set
	end
	local RIG_STEP = "PW_RigLook"
	local rigChoice = 1 -- 1 原本、2 R6、3 R15
	local rig, rigTicket, rigRespawn = nil, 0, nil

	-- 腳底到 HumanoidRootPart 中心的高度
	local function standHeight(humanoid, root)
		if humanoid.RigType == Enum.HumanoidRigType.R6 then return root.Size.Y / 2 + 2 end
		return humanoid.HipHeight + root.Size.Y / 2
	end
	local function setHidden(character, hidden)
		for _, item in ipairs(character:GetDescendants()) do
			if not item:FindFirstAncestorWhichIsA("Tool") then
				if item:IsA("BasePart") then
					item.LocalTransparencyModifier = hidden and 1 or 0
				elseif item:IsA("Decal") then
					if hidden then
						if not rig.decals[item] then rig.decals[item] = item.Transparency end
						item.Transparency = 1
					elseif rig.decals[item] then
						item.Transparency = rig.decals[item]
					end
				end
			end
		end
	end
	local function removeRig()
		RunService:UnbindFromRenderStep(RIG_STEP)
		if not rig then return end
		if rig.character.Parent then setHidden(rig.character, false) end
		rig.model:Destroy()
		rig = nil
	end
	local function playAnimation(name, speed)
		if rig.playing ~= name then
			if rig.tracks[rig.playing] then rig.tracks[rig.playing]:Stop(0.15) end
			rig.playing = name
			if rig.tracks[name] then rig.tracks[name]:Play(0.15) end
		end
		if rig.tracks[name] then rig.tracks[name]:AdjustSpeed(speed) end
	end
	local function stepRig()
		local character = rig.character
		local root = character:FindFirstChild("HumanoidRootPart")
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not root or not humanoid or character.Parent == nil then return end
		setHidden(character, true)
		local lift = rig.height - standHeight(humanoid, root)
		rig.root.CFrame = root.CFrame + Vector3.new(0, lift, 0)
		-- 第一人稱時假身體也要藏起來，不然擋住畫面
		local camera = workspace.CurrentCamera
		local hide = (camera.CFrame.Position - camera.Focus.Position).Magnitude < 1 and 1 or 0
		for _, part in ipairs(rig.parts) do part.LocalTransparencyModifier = hide end

		local velocity = root.AssemblyLinearVelocity
		local speed = Vector2.new(velocity.X, velocity.Z).Magnitude
		local state = humanoid:GetState()
		if state == Enum.HumanoidStateType.Jumping then playAnimation("jump", 1)
		elseif state == Enum.HumanoidStateType.Freefall then playAnimation("fall", 1)
		elseif state == Enum.HumanoidStateType.Climbing then playAnimation("climb", velocity.Y / 5)
		elseif state == Enum.HumanoidStateType.Seated then playAnimation("sit", 1)
		elseif state == Enum.HumanoidStateType.Swimming and rig.tracks.swim then playAnimation(speed > 1 and "swim" or "swimidle", 1)
		elseif speed > 10 then playAnimation("run", speed / 16)
		elseif speed > 0.5 then playAnimation("walk", speed / 8)
		else playAnimation("idle", 1) end
	end
	local function buildRig()
		rigTicket += 1
		local ticket = rigTicket
		removeRig()
		local character = LP.Character
		if rigChoice == 1 or not character then return end
		local rigName = rigChoice == 2 and "R6" or "R15"
		task.spawn(function()
			local ok, err = pcall(function()
				local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 10)
				if not humanoid or not character:WaitForChild("HumanoidRootPart", 10) then return end
				local started = os.clock()
				while not LP:HasAppearanceLoaded() and os.clock() - started < 5 do task.wait(0.1) end
				-- 有開偽裝頭像就用那個人的外觀，否則用自己現在的
				local description
				local id = avatarId(LP)
				if id then
					descriptions[id] = descriptions[id] or Players:GetHumanoidDescriptionFromUserIdAsync(id)
					description = descriptions[id]
				else
					local got, applied = pcall(function() return humanoid:GetAppliedDescription() end)
					description = got and applied or Players:GetHumanoidDescriptionFromUserIdAsync(LP.UserId)
				end
				local model = Players:CreateHumanoidModelFromDescriptionAsync(description, Enum.HumanoidRigType[rigName])
				if ticket ~= rigTicket or LP.Character ~= character then model:Destroy() return end
				model.Name = "PW_RigLook"
				for _, item in ipairs(model:GetDescendants()) do
					if item:IsA("BaseScript") then
						item:Destroy()
					elseif item:IsA("BasePart") then
						item.CanCollide, item.CanQuery, item.CanTouch, item.Massless = false, false, false, true
						item.Anchored = false
					end
				end
				local fake = model:FindFirstChildOfClass("Humanoid")
				fake.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				fake.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
				fake.BreakJointsOnDeath = false
				fake.EvaluateStateMachine = false
				local root = model:FindFirstChild("HumanoidRootPart")
				root.Anchored = true
				-- Humanoid 會自己把身體部位的碰撞打開，重疊在本人身上會把角色頂飛。
				-- 放進 WorldModel 就不會跟遊戲世界有任何物理接觸，畫面和動畫照常
				local holder = Instance.new("WorldModel")
				holder.Name = "PW_RigLook"
				model.Parent = holder
				holder.Parent = workspace.CurrentCamera
				local animator = fake:FindFirstChildOfClass("Animator") or Instance.new("Animator", fake)
				local tracks = {}
				for name, animationId in pairs(animationSet(rigName)) do
					local animation = Instance.new("Animation")
					animation.AnimationId = "rbxassetid://" .. animationId
					pcall(function()
						tracks[name] = animator:LoadAnimation(animation)
						tracks[name].Looped = name ~= "jump"
					end)
				end
				local parts = {}
				for _, item in ipairs(model:GetDescendants()) do
					if item:IsA("BasePart") then parts[#parts + 1] = item end
				end
				rig = { character = character, model = holder, root = root, parts = parts, tracks = tracks,
					height = standHeight(fake, root), decals = {} }
				RunService:BindToRenderStep(RIG_STEP, Enum.RenderPriority.Last.Value + 1, stepRig)
			end)
			if not ok then warn("[PuppyWare] 骨架外觀套用失敗：" .. tostring(err)) end
		end)
	end
	local function setRig(choice)
		rigChoice = choice
		if choice ~= 1 and not rigRespawn then
			rigRespawn = LP.CharacterAdded:Connect(buildRig)
		elseif choice == 1 and rigRespawn then
			rigRespawn:Disconnect()
			rigRespawn = nil
		end
		buildRig()
	end

	-- 本人是 R15 時，直接換角色 Animate 腳本裡的動作（這種別人也看得到）
	local originals, packTicket, packRespawn = {}, 0, nil
	local function restartAnimate(character)
		local animate = character:FindFirstChild("Animate")
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
		if not animate or not animator then return end
		animate.Disabled = true
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do track:Stop(0) end
		animate.Disabled = false
	end
	local function applyRealPack()
		packTicket += 1
		local ticket = packTicket
		local changed
		for animation, id in pairs(originals) do
			animation.AnimationId = id
			changed = animation.Parent and animation:FindFirstAncestorWhichIsA("Model") or changed
		end
		table.clear(originals)
		if changed then restartAnimate(changed) end
		local pack = PACKS[packChoice - 1]
		local character = LP.Character
		if not pack or not character then return end
		task.spawn(function()
			local humanoid = character:WaitForChild("Humanoid", 10)
			if not humanoid or humanoid.RigType ~= Enum.HumanoidRigType.R15 then return end
			local animate = character:WaitForChild("Animate", 10)
			if not animate then return end -- 遊戲用自己的動作系統，沒辦法換
			task.wait(0.2)
			if ticket ~= packTicket or LP.Character ~= character then return end
			for _, folder in ipairs(animate:GetChildren()) do
				for _, animation in ipairs(folder:GetChildren()) do
					local key = folder.Name
					if key == "idle" and animation.Name == "Animation2" then key = "idle2" end
					if animation:IsA("Animation") and pack[key] then
						originals[animation] = animation.AnimationId
						animation.AnimationId = "rbxassetid://" .. pack[key]
					end
				end
			end
			restartAnimate(character)
		end)
	end
	local function setPack(choice)
		packChoice = choice
		if choice ~= 1 and not packRespawn then
			packRespawn = LP.CharacterAdded:Connect(applyRealPack)
		elseif choice == 1 and packRespawn then
			packRespawn:Disconnect()
			packRespawn = nil
		end
		applyRealPack()
		if rigChoice == 3 then buildRig() end
	end

	---- 介面 ----
	local page = window:CreatePage({Icon = "rbxassetid://8547269749"})
	local function build(title, side, c, height)
		local section = page:CreateSection({Name = title, Size = height, Side = side})
		local function control(kind, label, key, apply)
			local default = kind == "Textbox" and "" or false
			section["Create" .. kind](section, {Name = label, State = default, Callback = function(v)
				if c[key] == v then return end
				c[key] = v
				apply()
			end})
		end
		control("Toggle", "偽裝名稱", "NameOn", applyNames)
		control("Textbox", "假名稱", "Name", applyNames)
		control("Toggle", "偽裝顯示名稱", "DisplayOn", applyNames)
		control("Textbox", "假顯示名稱", "Display", applyNames)
		local function avatarChanged()
			applyAvatars()
			if c == cfg.Self and rigChoice ~= 1 then buildRig() end
		end
		control("Toggle", "偽裝頭像", "AvatarOn", avatarChanged)
		control("Textbox", "頭像來源的使用者 ID", "Avatar", avatarChanged)
		return section
	end
	local own = build("偽裝自己", "Left", cfg.Self, 410)
	build("偽裝其他玩家", "Right", cfg.Others, 320)
	local rigPicker = own:CreateDropdown({Name = "骨架外觀", State = 1, Options = { "原本", "R6", "R15" }, Callback = function(v)
		if v ~= rigChoice then setRig(v) end
	end})
	local packNames = { "原本" }
	for i, pack in ipairs(PACKS) do packNames[i + 1] = pack.name end
	own:CreateDropdown({Name = "動作包", State = 1, Options = packNames, Callback = function(v)
		if v == packChoice then return end
		setPack(v)
		-- 本人是 R6 的話官方動作包套不上，改用 R15 外觀來播
		local humanoid = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
		if v ~= 1 and rigChoice ~= 3 and humanoid and humanoid.RigType == Enum.HumanoidRigType.R6 then rigPicker:Set(3) end
	end})

	return function()
		setPack(1)
		setRig(1)
		cfg.Self, cfg.Others = fresh(), fresh()
		applyNames()
		applyAvatars()
	end
end
end)()
local unloadSpoof = spoof(window)

-- 設定分頁（放在最後一格，要在其他控制項都建好之後）
local settings = (function()
-- 設定分頁：選單按鍵、主題、通知、設定檔
-- 用法：local unload = require(this)(window, library, createKeyList, createWatermark, createTextTools)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local FOLDER, CONFIGS, STATE = "MyUI", "MyUI/configs", "MyUI/state.json"
local CORNERS = { "左上", "右上", "左下", "右下" }
local FONTS = { "Code", "Gotham", "GothamBold", "Arcade", "SourceSansBold", "Michroma" }

-- 一塊介面的文字樣式：換字型、換字色（只換灰白色的字，主題色的字保持原樣）、加和選項同款的發光
local function newTextStyle(root)
	local items, connections = {}, {}
	local color, glowOn, strength, font = nil, false, 0.6, nil

	local function gray(c) return math.max(c.R, c.G, c.B) - math.min(c.R, c.G, c.B) < 0.05 end

	local function removeGlow(item, data)
		if not data.glow then return end
		data.glow:Destroy()
		data.glow = nil
		item.ZIndex = data.z
		item.TextStrokeTransparency = data.stroke
	end

	local function paint(item)
		local data = items[item]
		if not data then return end
		data.appliedFace = font and Font.fromEnum(font) or data.face
		if item.FontFace ~= data.appliedFace then item.FontFace = data.appliedFace end
		data.applied = (color and gray(data.original)) and color or data.original
		if item.TextColor3 ~= data.applied then item.TextColor3 = data.applied end

		if not (glowOn and item.Text ~= "" and item.TextTransparency < 0.3) then
			removeGlow(item, data)
			return
		end
		if not data.glow then
			local ok, shadow = pcall(Instance.new, "UIShadow")
			if not ok then return end
			data.z = item.ZIndex
			local frame = Instance.new("Frame")
			frame.Name = "Glow"
			frame.BackgroundColor3 = Color3.new(0, 0, 0)
			frame.BackgroundTransparency = 0.99
			frame.BorderSizePixel = 0
			frame.ZIndex = data.z
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0.5, 0)
			corner.Parent = frame
			shadow.Parent = frame
			item.ZIndex = data.z + 1 -- 字要蓋在光上面
			-- 光和字同色，加一圈暗邊字才不會糊掉
			data.stroke = item.TextStrokeTransparency
			item.TextStrokeTransparency = math.min(data.stroke, 0.3)
			frame.Parent = item
			data.glow = frame
		end
		local x = item.TextXAlignment == Enum.TextXAlignment.Left and 0 or item.TextXAlignment == Enum.TextXAlignment.Right and 1 or 0.5
		data.glow.AnchorPoint = Vector2.new(x, 0.5)
		data.glow.Position = UDim2.fromScale(x, 0.5)
		data.glow.Size = UDim2.fromOffset(item.TextBounds.X + 4, item.TextBounds.Y + 2)
		local shadow = data.glow:FindFirstChildOfClass("UIShadow")
		local h, sat, value = data.applied:ToHSV()
		pcall(function() shadow.Color = Color3.fromHSV(h, sat * 0.67, math.min(1, value * 1.07)) end)
		pcall(function() shadow.Transparency = 1 - strength end)
		pcall(function() shadow.BlurRadius = UDim.new(0, 10) end)
	end

	local function watch(item)
		if items[item] or not (item:IsA("TextLabel") or item:IsA("TextButton") or item:IsA("TextBox")) then return end
		local data = { original = item.TextColor3, applied = item.TextColor3, z = item.ZIndex, face = item.FontFace, appliedFace = item.FontFace }
		items[item] = data
		data.connections = {
			item:GetPropertyChangedSignal("TextColor3"):Connect(function()
				if item.TextColor3 ~= data.applied then
					data.original = item.TextColor3
					paint(item)
				end
			end),
			item:GetPropertyChangedSignal("FontFace"):Connect(function()
				if item.FontFace ~= data.appliedFace then
					data.face = item.FontFace
					paint(item)
				end
			end),
			item:GetPropertyChangedSignal("Text"):Connect(function() paint(item) end),
			item:GetPropertyChangedSignal("TextBounds"):Connect(function() paint(item) end),
			item.Destroying:Connect(function()
				for _, c in ipairs(data.connections) do c:Disconnect() end
				items[item] = nil
			end),
		}
		paint(item)
	end

	connections[1] = root.DescendantAdded:Connect(function(item) task.defer(watch, item) end)
	-- 原本是分層排序的介面要改成整體排序，光才能墊在字下面
	root.ZIndexBehavior = Enum.ZIndexBehavior.Global
	for _, item in ipairs(root:GetDescendants()) do watch(item) end

	return {
		set = function(newColor, newGlow, newStrength, newFont)
			color, glowOn, strength, font = newColor, newGlow, newStrength, newFont
			for item in pairs(items) do paint(item) end
		end,
		destroy = function()
			for _, c in ipairs(connections) do c:Disconnect() end
			for _, data in pairs(items) do
				for _, c in ipairs(data.connections) do c:Disconnect() end
			end
			table.clear(items)
		end,
	}
end

return function(window, library, createKeyList, createWatermark, createTextTools)
	local LP = Players.LocalPlayer
	local connections = {}
	local cfg = {
		MenuKey = Enum.KeyCode.Z,
		Notify = true, Corner = 2, NotifySize = 14, Font = 1, Duration = 3,
		Name = "", Selected = 1, Import = "",
	}
	-- 有執行器就存成檔案，沒有（例如 Studio）就只存在記憶體
	local hasFiles = writefile and readfile and isfile and listfiles and makefolder and isfolder and delfile
	local memory = {}
	if hasFiles then
		pcall(function()
			if not isfolder(FOLDER) then makefolder(FOLDER) end
			if not isfolder(CONFIGS) then makefolder(CONFIGS) end
		end)
	end
	local state = { AutoSave = false, AutoSaveName = nil, AutoLoad = false, AutoLoadName = nil }
	if hasFiles then
		pcall(function()
			if isfile(STATE) then
				for k, v in pairs(HttpService:JSONDecode(readfile(STATE))) do state[k] = v end
			end
		end)
	end
	local function saveState()
		if hasFiles then pcall(writefile, STATE, HttpService:JSONEncode(state)) end
	end

	---- 通知 ----
	local gui = Instance.new("ScreenGui")
	gui.Name = "PW_Hud"
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 9500
	gui.ResetOnSpawn = false
	local function panel(x, y, anchorX, anchorY)
		local label = Instance.new("TextLabel")
		label.AnchorPoint = Vector2.new(anchorX, anchorY)
		label.Position = UDim2.new(anchorX, x, anchorY, y)
		label.AutomaticSize = Enum.AutomaticSize.XY
		label.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		label.BorderColor3 = window.Accent
		label.Font = Enum.Font.Code
		label.TextSize = 13
		label.TextColor3 = Color3.fromRGB(230, 230, 230)
		local padding = Instance.new("UIPadding")
		padding.PaddingLeft, padding.PaddingRight = UDim.new(0, 8), UDim.new(0, 8)
		padding.PaddingTop, padding.PaddingBottom = UDim.new(0, 4), UDim.new(0, 4)
		padding.Parent = label
		label.Visible = false
		label.Parent = gui
		return label
	end
	local toasts = Instance.new("Frame")
	toasts.BackgroundTransparency = 1
	toasts.Size = UDim2.fromOffset(280, 300)
	toasts.Parent = gui
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 6)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = toasts
	gui.Parent = LP:WaitForChild("PlayerGui")

	local order = 0
	local function notify(message)
		if not cfg.Notify then return end
		local right, bottom = cfg.Corner == 2 or cfg.Corner == 4, cfg.Corner >= 3
		toasts.AnchorPoint = Vector2.new(right and 1 or 0, bottom and 1 or 0)
		toasts.Position = UDim2.new(right and 1 or 0, right and -10 or 10, bottom and 1 or 0, bottom and -10 or 70)
		layout.HorizontalAlignment = right and Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left
		layout.VerticalAlignment = bottom and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
		order += 1
		local toast = panel(0, 0, 0, 0)
		toast.LayoutOrder = order
		toast.Font = Enum.Font[FONTS[cfg.Font]]
		toast.TextSize = cfg.NotifySize
		toast.Text = message
		toast.Visible = true
		toast.Parent = toasts
		task.delay(cfg.Duration, function() toast:Destroy() end)
	end

	---- 主題 ----
	local pendingAccent, lastAccent = nil, 0
	local function setAccent(color)
		pendingAccent = color ~= window.Accent and color or nil
	end
	-- 彩虹時顏色每幀都變，集中在主迴圈裡一秒最多套 10 次
	local function applyAccent()
		if not pendingAccent or os.clock() - lastAccent < 0.1 then return end
		local old, color = window.Accent, pendingAccent
		pendingAccent, lastAccent, window.Accent = nil, os.clock(), color
		for _, item in ipairs(window.ScreenGui:GetDescendants()) do
			if item:IsA("GuiObject") then
				if item.BackgroundColor3 == old then item.BackgroundColor3 = color end
				if (item:IsA("TextLabel") or item:IsA("TextButton")) and item.TextColor3 == old then item.TextColor3 = color end
			end
		end
		-- 剛好跟舊主題色相同的色塊，重畫回自己的顏色
		for _, entry in pairs(library.Registry) do
			if entry.kind == "Colorpicker" and entry.content:Get() == old then entry.content:Set(old) end
		end
	end
	local dimmed = {}
	local function setTransparency(amount)
		if amount > 0 then
			for _, item in ipairs(window.ScreenGui:GetDescendants()) do
				if item:IsA("Frame") and not dimmed[item] and item.BackgroundTransparency < 1 then
					local _, _, value = item.BackgroundColor3:ToHSV()
					if value < 0.3 then dimmed[item] = item.BackgroundTransparency end
				end
			end
		end
		for item, base in pairs(dimmed) do
			item.BackgroundTransparency = base + (1 - base) * amount
		end
	end

	---- 設定檔 ----
	local function serialize()
		local values = {}
		for key, entry in pairs(library.Registry) do
			local content = entry.content
			local value = content:Get()
			if entry.kind == "Colorpicker" then
				-- 彩虹中顏色一直變，只記開關和開彩虹前的顏色
				if not content.Rainbow then content.Saved = value end
				local color = content.Saved or value
				value = { color = color:ToHex(), rainbow = content.Rainbow or false }
			end
			values[key] = value
		end
		return HttpService:JSONEncode({ values = values })
	end
	local function apply(json)
		local ok, data = pcall(function() return HttpService:JSONDecode(json) end)
		if not ok or type(data) ~= "table" or type(data.values) ~= "table" then return false end
		-- 介面文字大小從「選單」搬到「文字樣式」，舊設定檔照樣讀得到
		local moved = data.values["選單/Slider/介面文字大小 (%)"]
		if moved ~= nil and data.values["文字樣式/Slider/介面文字大小 (%)"] == nil then
			data.values["文字樣式/Slider/介面文字大小 (%)"] = moved
		end
		for key, value in pairs(data.values) do
			local entry = library.Registry[key]
			if entry then
				pcall(function()
					local content = entry.content
					if entry.kind == "Colorpicker" then
						content.Rainbow = value.rainbow
						content:Set(Color3.fromHex(value.color))
					elseif entry.kind ~= "Dropdown" or content.Options[value] then
						content:Set(value)
					end
				end)
			end
		end
		return true
	end

	local function path(name) return CONFIGS .. "/" .. name .. ".json" end
	local function list()
		local names = {}
		if hasFiles then
			pcall(function()
				for _, file in ipairs(listfiles(CONFIGS)) do
					local name = file:match("([^/\\]+)%.json$")
					if name then names[#names + 1] = name end
				end
			end)
		else
			for name in pairs(memory) do names[#names + 1] = name end
		end
		table.sort(names)
		return names
	end
	local function write(name)
		local json = serialize()
		if hasFiles then return (pcall(writefile, path(name), json)) end
		memory[name] = json
		return true
	end
	local function read(name)
		if not hasFiles then return memory[name] end
		local ok, json = pcall(function() return isfile(path(name)) and readfile(path(name)) end)
		return ok and json or nil
	end

	local names = {}
	local function selected() return names[cfg.Selected] end

	---- 介面 ----
	local page = window:CreatePage({Icon = "rbxassetid://8547256547"})
	local menu = page:CreateSection({Name = "選單", Size = 190, Side = "Left"})
	local theme = page:CreateSection({Name = "外觀與通知", Size = 292, Side = "Left"})
	local profiles = page:CreateSection({Name = "設定檔", Size = 250, Side = "Right"})
	local textStyle = page:CreateSection({Name = "文字樣式", Size = 241, Side = "Right"})

	local changedAt = 0
	menu:CreateKeybind({Name = "Menu key", State = {"KeyCode", "Z"}, Mode = "Toggle", Callback = function(kv)
		if kv and kv[1] == "KeyCode" then
			cfg.MenuKey = Enum.KeyCode[kv[2]]
			changedAt = os.clock() -- 避免剛改完鍵就立刻觸發開關
		end
	end})

	-- 浮水印用 YOKAI 原本的，快捷鍵清單照浮水印樣式（都可以用滑鼠拖曳移動）
	local watermark = createWatermark(FOLDER .. "/watermark_pos.json")
	local keyList = createKeyList(FOLDER .. "/keylist_pos.json")
	-- 選單開著的時候才能拖浮水印和快捷鍵清單，平常遊玩不會誤拖
	local function menuOpen() return window.ScreenGui.Enabled end
	watermark.setCanDrag(menuOpen)
	keyList.setCanDrag(menuOpen)
	menu:CreateToggle({Name = "浮水印", State = false, Callback = function(v) watermark.set(v) end})
	menu:CreateToggle({Name = "顯示快捷鍵", State = false, Callback = function(v) keyList.set(v) end})
	local textTools = createTextTools(window.ScreenGui, { gui, keyList.gui })
	menu:CreateDropdown({Name = "語言 / Language", State = 1, Options = { "中文", "English" }, Callback = function(v) textTools.setLanguage(v == 2 and "en" or "zh") end})

	theme:CreateColorpicker({Name = "主題色", State = window.Accent, Callback = setAccent})
	theme:CreateSlider({Name = "選單透明度 (%)", Min = 0, Max = 80, State = 0, Decimals = 1, Callback = function(v) setTransparency(v / 100) end})
	theme:CreateToggle({Name = "發光效果", State = true, Callback = function(v) library:SetGlow("Enabled", v) end})
	theme:CreateSlider({Name = "發光亮度 (%)", Min = 10, Max = 100, State = 95, Decimals = 1, Callback = function(v) library:SetGlow("Strength", v / 100) end})
	theme:CreateSlider({Name = "發光大小 (%)", Min = 50, Max = 250, State = 100, Decimals = 1, Callback = function(v) library:SetGlow("Size", v / 100) end})
	theme:CreateToggle({Name = "啟用通知", State = true, Callback = function(v) cfg.Notify = v end})
	theme:CreateDropdown({Name = "通知位置", State = 2, Options = CORNERS, Callback = function(v) cfg.Corner = v end})
	theme:CreateSlider({Name = "通知文字大小", Min = 8, Max = 28, State = 14, Decimals = 1, Callback = function(v) cfg.NotifySize = v end})
	theme:CreateDropdown({Name = "通知字型", State = 1, Options = FONTS, Callback = function(v) cfg.Font = v end})
	theme:CreateSlider({Name = "通知秒數", Min = 1, Max = 10, State = 3, Decimals = 1, Callback = function(v) cfg.Duration = v end})

	---- 文字樣式：介面、浮水印、快捷鍵各自的字色，用多選決定套用誰 ----
	local TARGETS = { "介面", "浮水印", "快捷鍵" }
	local stylers = { newTextStyle(window.ScreenGui), newTextStyle(watermark.gui), newTextStyle(keyList.gui) }
	local colorTargets, glowTargets, glowStrength = {}, {}, 0.7
	local textColors = { Color3.fromRGB(205, 205, 205), Color3.fromRGB(221, 221, 221), Color3.fromRGB(220, 220, 220) }
	local styleChanged, styleAt = false, 0
	local STYLE_FONTS = { "Code", "Gotham", "GothamBold", "GothamBlack", "Arcade", "SourceSans", "SourceSansBold",
		"Michroma", "Highway", "Fantasy", "Cartoon", "Garamond", "Antique", "Bodoni", "Legacy" }
	local fontTargets, fontChoice = {}, { 1, 1, 1 }
	local function applyTextStyle()
		for i, styler in ipairs(stylers) do
			local color = table.find(colorTargets, i) and textColors[i] or nil
			local font = table.find(fontTargets, i) and Enum.Font[STYLE_FONTS[fontChoice[i]]] or nil
			styler.set(color, table.find(glowTargets, i) ~= nil, glowStrength, font)
		end
		watermark.setColor(table.find(colorTargets, 2) and textColors[2] or nil)
	end
	textStyle:CreateSlider({Name = "介面文字大小 (%)", Min = 80, Max = 150, State = 100, Decimals = 1, Callback = function(v) textTools.setSize(v / 100) end})
	textStyle:CreateSlider({Name = "浮水印文字大小 (%)", Min = 80, Max = 200, State = 100, Decimals = 1, Callback = function(v) watermark.setSize(v / 100) end})
	textStyle:CreateSlider({Name = "快捷鍵文字大小 (%)", Min = 80, Max = 200, State = 100, Decimals = 1, Callback = function(v) keyList.setSize(v / 100) end})
	textStyle:CreateMultibox({Name = "自訂文字顏色", State = {}, Options = TARGETS, Callback = function(v)
		colorTargets = v
		styleChanged = true
	end})
	for i, name in ipairs({ "介面文字顏色", "浮水印文字顏色", "快捷鍵文字顏色" }) do
		textStyle:CreateColorpicker({Name = name, State = textColors[i], Callback = function(v)
			textColors[i] = v
			styleChanged = true
		end})
	end
	textStyle:CreateMultibox({Name = "自訂字型", State = {}, Options = TARGETS, Callback = function(v)
		fontTargets = v
		styleChanged = true
	end})
	for i, name in ipairs({ "介面字型", "浮水印字型", "快捷鍵字型" }) do
		textStyle:CreateDropdown({Name = name, State = 1, Options = STYLE_FONTS, Callback = function(v)
			fontChoice[i] = v
			styleChanged = true
		end})
	end
	textStyle:CreateMultibox({Name = "文字發光", State = {}, Options = TARGETS, Callback = function(v)
		glowTargets = v
		styleChanged = true
	end})
	textStyle:CreateSlider({Name = "文字發光亮度 (%)", Min = 10, Max = 100, State = 70, Decimals = 1, Callback = function(v)
		glowStrength = v / 100
		styleChanged = true
	end})

	local picker, autoSavePicker, autoLoadPicker
	profiles:CreateTextbox({Name = "設定檔名稱", State = "", NoSave = true, Callback = function(v) cfg.Name = v end})
	local ready = false
	local function refresh(select)
		local previous = select or selected()
		names = list()
		local wasReady = ready
		ready = false
		picker.Options = #names > 0 and names or { "(無)" }
		picker:Set(table.find(picker.Options, previous) or 1)
		for content, key in pairs({ [autoSavePicker] = "AutoSaveName", [autoLoadPicker] = "AutoLoadName" }) do
			content.Options = { "(無)", table.unpack(names) }
			content:Set(table.find(content.Options, state[key]) or 1)
		end
		ready = wasReady
	end
	profiles:CreateButton({Name = "建立設定檔", Callback = function()
		local name = cfg.Name:gsub('[\\/:%*%?"<>|%.]', ""):match("^%s*(.-)%s*$")
		if name == "" then notify("請先輸入名稱") return end
		if read(name) then notify("已經有同名的設定檔") return end
		if write(name) then refresh(name) notify("已建立 " .. name) else notify("建立失敗") end
	end})
	picker = profiles:CreateDropdown({Name = "設定檔", State = 1, Options = { "(無)" }, NoSave = true, Callback = function(v) cfg.Selected = v end})
	profiles:CreateButton({Name = "重新整理清單", Callback = function() refresh() end})
	profiles:CreateButton({Name = "載入選取的設定檔", Confirm = true, Callback = function()
		local json = selected() and read(selected())
		if json and apply(json) then notify("已載入 " .. selected()) else notify("載入失敗") end
	end})
	profiles:CreateButton({Name = "覆蓋儲存到選取的", Confirm = true, Callback = function()
		if selected() and write(selected()) then notify("已儲存 " .. selected()) else notify("沒有可儲存的設定檔") end
	end})
	profiles:CreateButton({Name = "刪除選取的設定檔", Confirm = true, Callback = function()
		local name = selected()
		if not name then return end
		if hasFiles then pcall(delfile, path(name)) else memory[name] = nil end
		if state.AutoSaveName == name then state.AutoSaveName = nil end
		if state.AutoLoadName == name then state.AutoLoadName = nil end
		saveState()
		refresh()
		notify("已刪除 " .. name)
	end})

	local importBox
	profiles:CreateButton({Name = "匯出到剪貼簿", Callback = function()
		if setclipboard then
			setclipboard(serialize())
			notify("已複製目前設定")
		else
			importBox:Set(serialize())
			notify("沒有剪貼簿功能，內容放在匯入框")
		end
	end})
	importBox = profiles:CreateTextbox({Name = "匯入（貼上設定內容）", State = "", NoSave = true, Callback = function(v) cfg.Import = v end})
	profiles:CreateButton({Name = "匯入設定", Confirm = true, Callback = function()
		notify(apply(cfg.Import) and "匯入完成" or "匯入內容格式不對")
	end})

	local function autoToggle(label, key)
		profiles:CreateToggle({Name = label, State = state[key], NoSave = true, Callback = function(v)
			state[key] = v
			if ready then saveState() end
		end})
	end
	local function autoPicker(label, key)
		return profiles:CreateDropdown({Name = label, State = 1, Options = { "(無)" }, NoSave = true, Callback = function(v)
			if ready then
				state[key] = names[v - 1]
				saveState()
			end
		end})
	end
	autoToggle("自動儲存", "AutoSave")
	autoSavePicker = autoPicker("自動儲存到", "AutoSaveName")
	autoToggle("自動載入", "AutoLoad")
	autoLoadPicker = autoPicker("啟動時載入", "AutoLoadName")

	refresh(state.AutoLoadName or state.AutoSaveName)
	ready = true
	if state.AutoLoad and state.AutoLoadName then
		local json = read(state.AutoLoadName)
		if json and apply(json) then notify("已自動載入 " .. state.AutoLoadName) end
	end

	---- 持續執行 ----
	connections[#connections + 1] = UIS.InputBegan:Connect(function(input)
		if input.KeyCode ~= cfg.MenuKey or UIS:GetFocusedTextBox() or os.clock() - changedAt < 0.2 then return end
		window.Enabled = not window.Enabled
		window.ScreenGui.Enabled = window.Enabled
	end)
	local elapsed, lastSaved = 0, serialize()
	local shownKey
	connections[#connections + 1] = RunService.RenderStepped:Connect(function(dt)
		applyAccent()
		-- 彩虹時顏色每幀都變，一秒最多套 10 次
		if styleChanged and os.clock() - styleAt > 0.1 then
			styleChanged, styleAt = false, os.clock()
			applyTextStyle()
		end
		if shownKey ~= cfg.MenuKey then
			shownKey = cfg.MenuKey
			keyList.entry("選單", shownKey.Name)
		end
		elapsed += dt
		if elapsed < 1 then return end
		elapsed = 0
		-- 自動儲存：每秒比對一次，有變動才寫
		if state.AutoSave and state.AutoSaveName then
			local json = serialize()
			if json ~= lastSaved and write(state.AutoSaveName) then lastSaved = json end
		end
	end)

	return function()
		for _, c in ipairs(connections) do c:Disconnect() end
		textTools.destroy()
		for _, styler in ipairs(stylers) do styler.destroy() end
		gui:Destroy()
		keyList.destroy()
		watermark.destroy()
	end
end
end)()
local keyList = (function()
-- 快捷鍵清單：外觀照 YOKAI 浮水印（YOKAI 本身沒有這個功能）
-- 用法：local list = require(this)(位置存檔路徑)；list.set(true)；list.entry("選單", "Z")；list.destroy()
return function(positionFile)
	local RunService = game:GetService("RunService")
	local UIS = game:GetService("UserInputService")
	local HttpService = game:GetService("HttpService")
	local LP = game:GetService("Players").LocalPlayer
	local connections = {}
	local canDrag = function() return true end -- 由外面決定什麼時候能拖

	local gui = Instance.new("ScreenGui")
	gui.Name = "PW_KEYS"
	gui.DisplayOrder = 99999
	gui.IgnoreGuiInset = true
	gui.ResetOnSpawn = false
	local okParent = pcall(function() gui.Parent = gethui() end)
	if not okParent or not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

	local bar = Instance.new("TextButton")
	bar.AutoButtonColor = false
	bar.Text = ""
	bar.Position = UDim2.new(0, 14, 0.45, 0)
	bar.Size = UDim2.new(0, 140, 0, 22)
	bar.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
	bar.BorderColor3 = Color3.fromRGB(0, 0, 0)
	bar.BorderSizePixel = 1
	bar.Visible = false
	bar.Parent = gui

	local inner = Instance.new("Frame")
	inner.Position = UDim2.new(0, 1, 0, 1)
	inner.Size = UDim2.new(1, -2, 1, -2)
	inner.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	inner.BorderSizePixel = 0
	inner.Parent = bar

	local topAccent = Instance.new("Frame")
	topAccent.Size = UDim2.new(1, 0, 0, 2)
	topAccent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	topAccent.BorderSizePixel = 0
	topAccent.Parent = inner
	local rainbow = Instance.new("UIGradient")
	rainbow.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 40, 40)),
		ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 165, 0)),
		ColorSequenceKeypoint.new(0.33, Color3.fromRGB(240, 220, 60)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(60, 220, 90)),
		ColorSequenceKeypoint.new(0.67, Color3.fromRGB(60, 170, 240)),
		ColorSequenceKeypoint.new(0.83, Color3.fromRGB(150, 90, 240)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 60, 200))
	})
	rainbow.Parent = topAccent

	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, -14, 1, 0)
	label.Position = UDim2.new(0, 7, 0, 0)
	label.Font = Enum.Font.Code
	label.TextSize = 12
	label.TextColor3 = Color3.fromRGB(220, 220, 220)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Center
	label.RichText = true
	label.Text = ""
	label.Parent = inner

	pcall(function()
		if isfile(positionFile) then
			local saved = HttpService:JSONDecode(readfile(positionFile))
			bar.Position = UDim2.new(0, saved.x, 0.45, saved.y)
		end
	end)

	local dragging, dragStart, startPos
	bar.MouseButton1Down:Connect(function()
		if not canDrag() then return end
		dragging, dragStart, startPos = true, UIS:GetMouseLocation(), bar.Position
	end)
	connections[#connections + 1] = UIS.InputEnded:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 or not dragging then return end
		dragging = false
		pcall(function()
			writefile(positionFile, HttpService:JSONEncode({ x = bar.Position.X.Offset, y = bar.Position.Y.Offset }))
		end)
	end)
	connections[#connections + 1] = UIS.InputChanged:Connect(function(input)
		if dragging and canDrag() and input.UserInputType == Enum.UserInputType.MouseMovement then
			local moved = UIS:GetMouseLocation() - dragStart
			bar.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + moved.X, startPos.Y.Scale, startPos.Y.Offset + moved.Y)
		end
	end)

	local sizeFactor = 1
	local names, keys = {}, {}
	local function redraw()
		local lines = {}
		for _, name in ipairs(names) do
			lines[#lines + 1] = name .. "<font color=\"#444444\"> | </font><font color=\"#ff7a1e\">[" .. keys[name] .. "]</font>"
		end
		label.Text = table.concat(lines, "\n")
	end
	connections[#connections + 1] = RunService.RenderStepped:Connect(function()
		if not bar.Visible then return end
		rainbow.Offset = Vector2.new((tick() * 0.3) % 1, 0)
		bar.Size = UDim2.new(0, math.max(label.TextBounds.X + 20, 140 * sizeFactor), 0, math.max(#names * (label.TextSize + 2) + 8, label.TextSize + 10))
	end)

	return {
		gui = gui,
		setCanDrag = function(check) canDrag = check end,
		set = function(enabled) bar.Visible = enabled end,
		setSize = function(factor)
			sizeFactor = factor
			label.TextSize = math.floor(12 * factor + 0.5)
		end,
		entry = function(name, key)
			if not keys[name] then names[#names + 1] = name end
			keys[name] = key
			redraw()
		end,
		destroy = function()
			for _, c in ipairs(connections) do c:Disconnect() end
			gui:Destroy()
		end,
	}
end
end)()
local watermark = (function()
-- YOKAI 原本的浮水印（從 YOKAI的UI.txt 取出）
-- 用法：local mark = require(this)(位置存檔路徑)；mark.set(true)；mark.destroy()
return function(positionFile)
	local RunService = game:GetService("RunService")
	local Stats = game:GetService("Stats")
	local HttpService = game:GetService("HttpService")
	local LP = game:GetService("Players").LocalPlayer
	local WM = { Enabled = false, PosX = nil, PosY = nil }
	local connections = {}
	local canDrag = function() return true end -- 由外面決定什麼時候能拖
	pcall(function()
		if isfile(positionFile) then
			local saved = HttpService:JSONDecode(readfile(positionFile))
			WM.PosX, WM.PosY = saved.x, saved.y
		end
	end)
	local function savePosition()
		pcall(function() writefile(positionFile, HttpService:JSONEncode({ x = WM.PosX, y = WM.PosY })) end)
	end

	local wmGui = Instance.new("ScreenGui")
	wmGui.Name = "PW_WM"
	wmGui.DisplayOrder = 99999
	wmGui.IgnoreGuiInset = true
	wmGui.ResetOnSpawn = false
	local okParent = pcall(function() wmGui.Parent = gethui() end)
	if not okParent or not wmGui.Parent then
		pcall(function()
			local pg = LP:WaitForChild("PlayerGui", 5)
			if pg then wmGui.Parent = pg end
		end)
	end
	--
	local bar = Instance.new("TextButton")
	bar.AutoButtonColor = false
	bar.Text = ""
	bar.Position = UDim2.new(0.5, -260, 0, 8)
	bar.Size = UDim2.new(0, 520, 0, 22)
	bar.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
	bar.BorderColor3 = Color3.fromRGB(0, 0, 0)
	bar.BorderSizePixel = 1
	bar.Active = true
	bar.Selectable = true
	bar.Parent = wmGui
	--
	do
		local UIS = game:GetService("UserInputService")
		local dragging, dragStart, startPos
		bar.MouseButton1Down:Connect(function()
			if not canDrag() then return end
			dragging = true
			dragStart = UIS:GetMouseLocation() -- 跟下面拖曳用同一套座標，避免跳位
			startPos = bar.Position
		end)
		connections[#connections + 1] = UIS.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 and dragging then
				dragging = false
				WM.PosX = bar.Position.X.Offset
				WM.PosY = bar.Position.Y.Offset
				-- Auto-save so the position sticks on next launch
				savePosition()
			end
		end)
		connections[#connections + 1] = UIS.InputChanged:Connect(function(input)
			if dragging and canDrag() and input.UserInputType == Enum.UserInputType.MouseMovement then
				local m = UIS:GetMouseLocation()
				bar.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + (m.X - dragStart.X), startPos.Y.Scale, startPos.Y.Offset + (m.Y - dragStart.Y))
			end
		end)
	end
	--
	local inner = Instance.new("Frame")
	inner.Position = UDim2.new(0, 1, 0, 1)
	inner.Size = UDim2.new(1, -2, 1, -2)
	inner.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	inner.BorderSizePixel = 0
	inner.Parent = bar
	--
	local topAccent = Instance.new("Frame")
	topAccent.Position = UDim2.new(0, 0, 0, 0)
	topAccent.Size = UDim2.new(1, 0, 0, 2)
	topAccent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	topAccent.BorderSizePixel = 0
	topAccent.Parent = inner
	local rainbow = Instance.new("UIGradient")
	rainbow.Rotation = 0
	rainbow.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 40, 40)),
		ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 165, 0)),
		ColorSequenceKeypoint.new(0.33, Color3.fromRGB(240, 220, 60)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(60, 220, 90)),
		ColorSequenceKeypoint.new(0.67, Color3.fromRGB(60, 170, 240)),
		ColorSequenceKeypoint.new(0.83, Color3.fromRGB(150, 90, 240)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 60, 200))
	})
	rainbow.Parent = topAccent
	--
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, -14, 1, 0)
	label.Position = UDim2.new(0, 7, 0, 0)
	label.Font = Enum.Font.Code
	label.TextSize = 12
	label.TextColor3 = Color3.fromRGB(220, 220, 220)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Center
	label.RichText = true
	label.Text = ""
	label.Parent = inner
	--
	local sep = "<font color=\"#444444\"> | </font>"
	local accent = "<font color=\"#ff7a1e\">Yokaisense</font>"
	local frames, lastT, fps = 0, tick(), 60
	local sizeFactor = 1
	local textColor = "#dddddd" -- 一般文字的顏色（Yokaisense 和分隔線不變）
	bar.Visible = false
	if WM.PosX and WM.PosY then
		bar.Position = UDim2.new(0.5, WM.PosX, 0, WM.PosY)
	end
	connections[#connections + 1] = RunService.RenderStepped:Connect(function()
		bar.Visible = WM.Enabled
		if not WM.Enabled then return end
		rainbow.Offset = Vector2.new((tick() * 0.3) % 1, 0)
		frames = frames + 1
		local now = tick()
		if now - lastT >= 0.5 then
			fps = math.floor(frames / (now - lastT) + 0.5)
			frames = 0; lastT = now
		end
		local ok, ping = pcall(function()
			return math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
		end)
		if not ok then ping = 0 end
		local t = os.date("*t")
		local timeStr = string.format("%02d:%02d:%02d", t.hour, t.min, t.sec)
		label.Text = table.concat({
			accent, sep,
			"<font color=\"" .. textColor .. "\">" .. LP.Name .. "</font>", sep,
			"<font color=\"" .. textColor .. "\">Matchmaking</font>", sep,
			"<font color=\"" .. textColor .. "\">" .. fps .. " fps</font>", sep,
			"<font color=\"" .. textColor .. "\">" .. ping .. " ms</font>", sep,
			"<font color=\"" .. textColor .. "\">" .. timeStr .. "</font>"
		})
		bar.Size = UDim2.new(0, math.max(label.TextBounds.X + 20, 300 * sizeFactor), 0, math.max(22, label.TextSize + 10))
	end)

	return {
		set = function(enabled) WM.Enabled = enabled end,
		gui = wmGui,
		setCanDrag = function(check) canDrag = check end,
		setSize = function(factor)
			sizeFactor = factor
			label.TextSize = math.floor(12 * factor + 0.5)
		end,
		setColor = function(color) textColor = color and ("#" .. color:ToHex()) or "#dddddd" end,
		destroy = function()
			for _, c in ipairs(connections) do c:Disconnect() end
			wmGui:Destroy()
		end,
	}
end
end)()
local textTools = (function()
-- 介面文字大小與中英切換
-- 用法：local tools = require(this)(menuGui, otherGuis)；tools.setSize(1.2)；tools.setLanguage("en")；tools.destroy()
-- 只改畫面上顯示的字，控制項的名稱、選項值和設定檔內容都不變
local EN = {
	["彩虹：開"] = "Rainbow: On",
	["彩虹：關"] = "Rainbow: Off",
	["再按一次確認"] = "Click again to confirm",
	["視覺"] = "Visuals",
	["天使光環"] = "Angel Aura",
	["光環顏色"] = "Aura Color",
	["光照"] = "Lighting",
	["色調與特效"] = "Color & Effects",
	["啟用光照調整"] = "Enable Lighting",
	["自訂時間"] = "Custom Time",
	["時間"] = "Time",
	["自訂緯度"] = "Custom Latitude",
	["緯度"] = "Latitude",
	["自訂亮度"] = "Custom Brightness",
	["亮度"] = "Brightness",
	["自訂曝光"] = "Custom Exposure",
	["曝光"] = "Exposure",
	["關閉全域陰影"] = "No Global Shadows",
	["自訂陰影柔和度"] = "Custom Shadow Softness",
	["柔和度"] = "Softness",
	["自訂光照風格"] = "Custom Lighting Style",
	["風格"] = "Style",
	["自訂陰影顏色"] = "Custom Shadow Color",
	["陰影顏色"] = "Shadow Color",
	["優先光照品質"] = "Prioritize Quality",
	["自訂環境光"] = "Custom Ambient",
	["室內環境光"] = "Ambient",
	["室外環境光"] = "Outdoor Ambient",
	["自訂色偏"] = "Custom Color Shift",
	["上方色偏"] = "Shift Top",
	["下方色偏"] = "Shift Bottom",
	["自訂漫射比例"] = "Custom Diffuse Scale",
	["漫射比例"] = "Diffuse Scale",
	["自訂反射比例"] = "Custom Specular Scale",
	["反射比例"] = "Specular Scale",
	["自訂霧"] = "Custom Fog",
	["霧的顏色"] = "Fog Color",
	["霧起點"] = "Fog Start",
	["霧終點"] = "Fog End",
	["泛光 Bloom"] = "Bloom",
	["泛光強度"] = "Bloom Intensity",
	["泛光大小"] = "Bloom Size",
	["泛光門檻"] = "Bloom Threshold",
	["色彩校正"] = "Color Correction",
	["濾鏡顏色"] = "Tint Color",
	["飽和度"] = "Saturation",
	["明亮度"] = "Brightness",
	["對比"] = "Contrast",
	["色彩分級"] = "Color Grading",
	["分級預設"] = "Grading Preset",
	["景深"] = "Depth of Field",
	["遠景模糊"] = "Far Blur",
	["對焦距離"] = "Focus Distance",
	["清晰範圍"] = "In-Focus Radius",
	["近景模糊"] = "Near Blur",
	["動態模糊"] = "Motion Blur",
	["模糊強度"] = "Blur Strength",
	["模糊靈敏度"] = "Blur Sensitivity",
	["太陽光束"] = "Sun Rays",
	["光束強度"] = "Rays Intensity",
	["光束擴散"] = "Rays Spread",
	["天空 / 聲音 / 鏡頭"] = "Sky / Sound / Camera",
	["天氣"] = "Weather",
	["閃電（下雨或暴風雪時）"] = "Lightning (rain / blizzard)",
	["啟用天空"] = "Enable Skybox",
	["天空預設"] = "Sky Preset",
	["自訂天空圖片 ID（留空用預設）"] = "Sky image ID (blank = preset)",
	["環境音"] = "Ambience",
	["聲音 ID"] = "Sound ID",
	["音量"] = "Volume",
	["自訂視角 FOV"] = "Custom FOV",
	["視角"] = "FOV",
	["拉伸解析度"] = "Stretched Resolution",
	["X 比例"] = "X Scale",
	["Y 比例"] = "Y Scale",
	["啟用天氣"] = "Enable Weather",
	["天氣顏色"] = "Weather Color",
	["種類"] = "Type",
	["下雪"] = "Snow",
	["下雨"] = "Rain",
	["暴風雪"] = "Blizzard",
	["強度"] = "Intensity",
	["數量"] = "Amount",
	["高度"] = "Height",
	["速度"] = "Speed",
	["發光"] = "Glow",
	["大小"] = "Size",
	["散布"] = "Spread",
	["風力"] = "Wind",
	["風向"] = "Wind Direction",
	["啟用閃電"] = "Enable Lightning",
	["閃電顏色"] = "Lightning Color",
	["間隔秒數"] = "Interval (s)",
	["距離"] = "Distance",
	["粗細"] = "Thickness",
	["曲折度"] = "Jaggedness",
	["分支數"] = "Branches",
	["閃光"] = "Flash",
	["火花"] = "Sparks",
	["火花顏色"] = "Spark Color",
	["火花數量"] = "Spark Count",
	["火花粗細"] = "Spark Thickness",
	["火花距離"] = "Spark Distance",
	["火花速度"] = "Spark Speed",
	["火花曲折"] = "Spark Jaggedness",
	["落雷爆炸"] = "Strike Explosion",
	["爆炸顏色"] = "Explosion Color",
	["爆炸大小"] = "Explosion Size",
	["爆炸電弧數"] = "Explosion Arcs",
	["雷聲"] = "Thunder",
	["雷聲 ID"] = "Thunder ID",
	["雷聲音量"] = "Thunder Volume",
	["雷聲依距離延遲"] = "Delay by Distance",
	["準星"] = "Crosshair",
	["準星文字"] = "Crosshair Text",
	["準星動畫"] = "Crosshair Animation",
	["啟用準星"] = "Enable Crosshair",
	["樣式"] = "Style",
	["線條"] = "Lines",
	["圖片"] = "Image",
	["圖片 ID"] = "Image ID",
	["圖片大小"] = "Image Size",
	["線長"] = "Length",
	["線粗"] = "Thickness",
	["間距"] = "Gap",
	["準星顏色"] = "Crosshair Color",
	["外框"] = "Outline",
	["外框顏色"] = "Outline Color",
	["外框粗細"] = "Outline Thickness",
	["固定角度"] = "Fixed Angle",
	["跟隨滑鼠"] = "Follow Mouse",
	["啟用文字"] = "Enable Text",
	["文字內容"] = "Text",
	["字型"] = "Font",
	["文字大小"] = "Text Size",
	["文字位移"] = "Text Offset",
	["文字顏色"] = "Text Color",
	["文字外框"] = "Text Outline",
	["文字外框顏色"] = "Text Outline Color",
	["文字外框粗細"] = "Text Outline Width",
	["旋轉準星"] = "Spin Crosshair",
	["旋轉速度"] = "Spin Speed",
	["間距伸縮"] = "Pulse Gap",
	["最小間距"] = "Min Gap",
	["最大間距"] = "Max Gap",
	["伸縮速度"] = "Pulse Speed",
	["顏色動畫"] = "Color Animation",
	["無"] = "None",
	["動畫速度"] = "Animation Speed",
	["漸變顏色"] = "Gradient Color",
	["左上"] = "Top Left",
	["右上"] = "Top Right",
	["左下"] = "Bottom Left",
	["右下"] = "Bottom Right",
	["選單"] = "Menu",
	["外觀與通知"] = "Theme & Notifications",
	["設定檔"] = "Profiles",
	["浮水印"] = "Watermark",
	["顯示快捷鍵"] = "Show Keybinds",
	["介面文字大小 (%)"] = "UI Text Size (%)",
	["主題色"] = "Accent Color",
	["選單透明度 (%)"] = "Menu Transparency (%)",
	["啟用通知"] = "Notifications",
	["通知位置"] = "Notify Position",
	["通知文字大小"] = "Notify Text Size",
	["通知字型"] = "Notify Font",
	["通知秒數"] = "Notify Duration (s)",
	["設定檔名稱"] = "Profile Name",
	["(無)"] = "(None)",
	["建立設定檔"] = "Create Profile",
	["請先輸入名稱"] = "Enter a name first",
	["已經有同名的設定檔"] = "Name already exists",
	["建立失敗"] = "Create failed",
	["重新整理清單"] = "Refresh List",
	["載入選取的設定檔"] = "Load Selected",
	["載入失敗"] = "Load failed",
	["覆蓋儲存到選取的"] = "Overwrite Selected",
	["沒有可儲存的設定檔"] = "No profile to save",
	["刪除選取的設定檔"] = "Delete Selected",
	["匯出到剪貼簿"] = "Export to Clipboard",
	["已複製目前設定"] = "Settings copied",
	["沒有剪貼簿功能，內容放在匯入框"] = "No clipboard; see import box",
	["匯入（貼上設定內容）"] = "Import (paste settings)",
	["匯入設定"] = "Import Settings",
	["匯入完成"] = "Imported",
	["匯入內容格式不對"] = "Invalid import data",
	["自動儲存"] = "Auto Save",
	["自動儲存到"] = "Auto Save To",
	["自動載入"] = "Auto Load",
	["啟動時載入"] = "Load on Start",
	["偽裝自己"] = "Spoof Yourself",
	["偽裝其他玩家"] = "Spoof Others",
	["偽裝名稱"] = "Fake Name",
	["假名稱"] = "Name To Show",
	["偽裝顯示名稱"] = "Fake Display Name",
	["假顯示名稱"] = "Display Name To Show",
	["偽裝頭像"] = "Fake Avatar",
	["頭像來源的使用者 ID"] = "Avatar from User ID",
	["骨架外觀"] = "Rig Look",
	["原本"] = "Default",
	["動作包"] = "Animation Pack",
	["魔法師"] = "Mage",
	["玩具"] = "Toy",
	["復古"] = "Old School",
	["殭屍"] = "Zombie",
	["卡通"] = "Cartoony",
	["活潑"] = "Bubbly",
	["忍者"] = "Ninja",
	["長輩"] = "Elder",
	["時尚"] = "Stylish",
	["吸血鬼"] = "Vampire",
	["機器人"] = "Robot",
	["漂浮"] = "Levitation",
	["超級英雄"] = "Superhero",
	["狼人"] = "Werewolf",
	["太空人"] = "Astronaut",
	["騎士"] = "Knight",
	["海盜"] = "Pirate",
	["發光效果"] = "Glow Effect",
	["發光亮度 (%)"] = "Glow Brightness (%)",
	["發光大小 (%)"] = "Glow Size (%)",
	["光環漸變"] = "Aura Fade",
	["漸變第二色"] = "Fade To Color",
	["漸變週期 (秒)"] = "Fade Cycle (s)",
	["尾流"] = "Trail",
	["移動尾流"] = "Movement Trail",
	["尾流顏色"] = "Trail Color",
	["尾流尾端顏色"] = "Trail End Color",
	["尾流長度 (%)"] = "Trail Length (%)",
	["尾流寬度 (%)"] = "Trail Width (%)",
	["頭部尾線"] = "Head Line",
	["線條顏色"] = "Line Color",
	["線條亮度 (%)"] = "Line Brightness (%)",
	["線條長度 (%)"] = "Line Length (%)",
	["線條粗細 (%)"] = "Line Thickness (%)",
	["整體配色"] = "Color Sync",
	["特效同步配色"] = "Sync Effect Colors",
	["同步主色"] = "Sync Color A",
	["同步副色"] = "Sync Color B",
	["同步週期 (秒)"] = "Sync Cycle (s)",
	["線條尾端顏色"] = "Line End Color",
	["刀刃寬度"] = "Blade Width",
	["AimSight 準星"] = "Yokai AimSight",
	["啟用 AimSight"] = "Enable AimSight",
	["彩虹"] = "Rainbow",
	["準星大小 (%)"] = "Crosshair Size (%)",
	["脈動速度"] = "Pulse Speed",
	["內側間距"] = "Inner Gap",
	["最小長度"] = "Min Length",
	["最大長度"] = "Max Length",
	["文字上下位移"] = "Text Y Offset",
	["準星發光"] = "Crosshair Glow",
	["文字樣式"] = "Text Style",
	["自訂文字顏色"] = "Custom Text Color",
	["介面文字顏色"] = "Menu Text Color",
	["浮水印文字顏色"] = "Watermark Text Color",
	["快捷鍵文字顏色"] = "Keybind Text Color",
	["文字發光"] = "Text Glow",
	["文字發光亮度 (%)"] = "Text Glow Brightness (%)",
	["介面"] = "Menu",
	["快捷鍵"] = "Keybinds",
	["自訂字型"] = "Custom Font",
	["介面字型"] = "Menu Font",
	["浮水印字型"] = "Watermark Font",
	["快捷鍵字型"] = "Keybind Font",
	["浮水印文字大小 (%)"] = "Watermark Text Size (%)",
	["快捷鍵文字大小 (%)"] = "Keybind Text Size (%)",
	["準星漸層"] = "Crosshair Gradient",
	["漸層顏色"] = "Gradient Color",
	["漸層週期 (秒)"] = "Gradient Cycle (s)",
}
-- 原本就是英文的字，中文模式要翻回來
local ZH = { ["Menu key"] = "選單按鍵" }
-- 後面接名稱的通知
local PREFIX = {
	["已建立 "] = "Created ",
	["已載入 "] = "Loaded ",
	["已儲存 "] = "Saved ",
	["已刪除 "] = "Deleted ",
	["已自動載入 "] = "Auto loaded ",
}

return function(menuGui, otherGuis)
	local language, factor = "zh", 1
	local items = {}
	local rootConnections = {}

	local function translate(text)
		local dictionary = language == "en" and EN or ZH
		if dictionary[text] then return dictionary[text] end
		local inner = text:match("^<b>(.*)</b>$")
		if inner then return "<b>" .. translate(inner) .. "</b>" end
		local head, tail = text:match("^(.-)(<font.*)$")
		if head and dictionary[head] then return dictionary[head] .. tail end
		if language == "en" then
			for prefix, english in pairs(PREFIX) do
				if text:sub(1, #prefix) == prefix then return english .. text:sub(#prefix + 1) end
			end
			-- 多選下拉選單把選項用逗號串在一起
			if text:find(", ", 1, true) then
				local parts = string.split(text, ", ")
				for i, part in ipairs(parts) do parts[i] = EN[part] or part end
				return table.concat(parts, ", ")
			end
		end
		return text
	end

	local function applyText(item, data)
		if data.isInput then return end
		data.shown = translate(data.source)
		if item.Text ~= data.shown then item.Text = data.shown end
	end
	local function applySize(item, data)
		if not data.sized then return end
		data.shownSize = math.floor(data.size * factor + 0.5)
		if item.TextSize ~= data.shownSize then item.TextSize = data.shownSize end
	end

	local function forget(item)
		local data = items[item]
		if not data then return end
		items[item] = nil
		for _, c in ipairs(data.connections) do c:Disconnect() end
	end
	local function watch(item, sized)
		if items[item] or not (item:IsA("TextLabel") or item:IsA("TextButton") or item:IsA("TextBox")) then return end
		local data = {
			source = item.Text, shown = item.Text, size = item.TextSize, shownSize = item.TextSize,
			sized = sized, isInput = item:IsA("TextBox"), connections = {},
		}
		items[item] = data
		-- 別的程式改了字或大小，就把它當成新的原始值再套一次
		data.connections = {
			item:GetPropertyChangedSignal("Text"):Connect(function()
				if not data.isInput and item.Text ~= data.shown then
					data.source = item.Text
					applyText(item, data)
				end
			end),
			item:GetPropertyChangedSignal("TextSize"):Connect(function()
				if data.sized and item.TextSize ~= data.shownSize then
					data.size = item.TextSize
					applySize(item, data)
				end
			end),
			item.Destroying:Connect(function() forget(item) end),
		}
		applyText(item, data)
		applySize(item, data)
	end
	local function watchRoot(root, sized)
		rootConnections[#rootConnections + 1] = root.DescendantAdded:Connect(function(item) watch(item, sized) end)
		for _, item in ipairs(root:GetDescendants()) do watch(item, sized) end
	end
	watchRoot(menuGui, true)
	for _, root in ipairs(otherGuis) do watchRoot(root, false) end

	return {
		setSize = function(value)
			factor = value
			for item, data in pairs(items) do applySize(item, data) end
		end,
		setLanguage = function(value)
			language = value
			for item, data in pairs(items) do applyText(item, data) end
		end,
		destroy = function()
			for _, c in ipairs(rootConnections) do c:Disconnect() end
			for item in pairs(items) do forget(item) end
		end,
	}
end
end)()
local unloadSettings = settings(window, library, keyList, watermark, textTools)

-- 重複執行時先清掉上一份
_G.UI_DEMO_UNLOAD = function()
	setSync(false)
	setFade(false)
	setAura(false)
	setTrail(false)
	setLine(false)
	unloadWorld()
	unloadSelf()
	unloadSettings()
	unloadSpoof()
	for _, c in pairs(library.Connections) do c:Disconnect() end
	window.ScreenGui:Destroy()
end

print("[UI demo] loaded")
