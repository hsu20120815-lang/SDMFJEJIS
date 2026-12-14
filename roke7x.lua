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
	library.NewGlow = newGlow -- 給選單外的面板用同一套發光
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
				Size = UDim2.new(1, -22, 1, 0),
				TextTruncate = Enum.TextTruncate.AtEnd,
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
				Size = UDim2.new(1, -22, 1, 0),
				TextTruncate = Enum.TextTruncate.AtEnd,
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
-- 視覺分類：角色光環（只在自己的畫面上顯示的裝飾特效）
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
local auras = (function()
-- 46 款粒子光環：資料照資料夾裡的 aura.lua（出處 LY Hub／solix），只在自己的畫面上顯示
-- 用法：local auras = require(this)  auras.Load({ "halo", "stars" }, character)  auras.Unload()
local RunService = game:GetService("RunService")

local function loadAuraData()
--[[
  solix aura dump  (46 auras, 594 deduped emitter/beam property tables)
  Source: the external "solix" loader's runtime config tables (auras_catalog /
  auras_data), read from a live client via getgc -- the obfuscated script itself
  was NOT deobfuscated.

  Layout
    E[i]           property table of one ParticleEmitter (or Beam when it has A0/A1).
                   Number sequences are {{time,value[,envelope]},...}; ColorSequence
                   keypoints are {time,r,g,b}; NumberRange is {min,max}.
                   A0 / A1 on a Beam are attachment *names* inside the same part.
    A[auraName]    list of "part" records:
        Name         limb to attach to (R15 / R6 names, see auras_limb_alias in the loader)
        ExtraPart    true -> an extra (invisible helper) Part rather than an existing limb
        ParentPart   (ExtraPart only) part it follows, at RelativeCFrame, with Size
        attachments  { {CFrame={px,py,pz,r00..r22 row-major}, Name=, children={E ids}} }
                     children = emitters/beams parented under that Attachment
        beams        E ids of Beams parented directly to the part
        particles    E ids of ParticleEmitters parented directly to the part
    Beam E-records reference attachments by Name (A0/A1).
  Numbers were printed with %.5g, so values are rounded to 5 significant digits.
]]
local E, A = {}, {}
E[1]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Rate=5,RotSpeed={-100,100},Rotation={-360,360},Size={{0,0,0},{0.0975,0.1739,0.0562},{1,0,0}},Speed={0.5,1},SpreadAngle={360,360},Texture="rbxassetid://10747986900",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[2]={Acceleration={0,-1,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={1,1},LightEmission=0.5,LockedToPart=true,Rate=100,RotSpeed={-15,15},Rotation={180,360},Size={{0,1,0},{1,1.3889,0}},Speed={-1,1.75},SpreadAngle={360,360},Texture="rbxassetid://13362928348",Transparency={{0,1,0},{0.5016,0.963,0},{1,1,0}}}
E[3]={Acceleration={0,-3,0},Color={{0,1,1,1},{1,1,1,1}},Drag=5,EmissionDirection="Back",Lifetime={0.9,1.5},LightEmission=0.35,LockedToPart=true,Rate=9.75,RotSpeed={0,0},Rotation={-360,360},Size={{0,1,1.4},{0.1,1,1.4},{0.2,1,1.4},{0.3,1,1.4},{0.4,1,1.4},{0.5,1,1.4},{0.6,1,1.4},{0.7,1,1.4},{0.8,1,1.4},{0.9,1,1.4},{1,1,1.4}},Speed={1,2},SpreadAngle={30,120},Texture="rbxassetid://14708058425",TimeScale=0.5,Transparency={{0,1,0},{0.2881,0,0},{0.4989,0,0},{0.7257,0,0},{1,1,0}},ZOffset=-0.5}
E[4]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={1,1},LightEmission=-3,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=30,RotSpeed={0,0},Rotation={-100,100},Size={{0,1,0},{1,1,0}},Speed={0.1,0.1},SpreadAngle={3,3},Texture="rbxassetid://13249988940",Transparency={{0,1,0},{0.3623,0.5562,0},{0.4834,0,0},{0.6914,0.5063,0},{1,1,0}},ZOffset=0.001}
E[5]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,2,0},{1,2,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://82114954422305",Transparency={{0,1,0},{0.502,0,0},{1,1,0}}}
E[6]={Acceleration={0,0,0},Color={{0,1,0.1255,1},{1,1,0.1255,1}},Lifetime={0.5,0.6},LightEmission=1,LockedToPart=true,Rate=32,RotSpeed={10,10},Rotation={0,0},Size={{0,0.7,0},{1,0.7,0}},Speed={0.05,0.05},SpreadAngle={130,130},Texture="rbxassetid://16503694665",Transparency={{0,0.2937,0.2937},{0.0975,0.1812,0.1812},{1,0,0}},ZOffset=-1}
E[7]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.5,0.6},LightEmission=-2,LockedToPart=true,Rate=32,RotSpeed={10,10},Rotation={0,0},Size={{0,0.7,0},{1,0.7,0}},Speed={0.05,0.05},SpreadAngle={130,130},Texture="rbxassetid://16503694665",Transparency={{0,0.2937,0.2937},{0.0975,0.1812,0.1812},{1,0,0}},ZOffset=-1}
E[8]={Acceleration={0,0,0},Color={{0,1,0.1529,0.9137},{1,1,0.1529,0.9137}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,2,0},{1,2,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://82114954422305",Transparency={{0,1,0},{0.502,0,0},{1,1,0}}}
E[9]={Acceleration={0,0,0},Color={{0,0.9725,0.4196,0.9922},{1,0.9725,0.4196,0.9922}},Lifetime={1.5,1.5},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=2,RotSpeed={360,360},Rotation={10,10},Size={{0,1,0},{1,1,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://10365549270",Transparency={{0,0,0},{0.496,0.5,0.1562},{1,0,0}}}
E[10]={Acceleration={0,0,0},Color={{0,0.7765,0.0471,0.6784},{1,0.7765,0.0471,0.6784}},EmissionDirection="Bottom",Lifetime={2,2},LightEmission=1,Rate=3,RotSpeed={100,100},Rotation={-50,-50},Size={{0,0.3,0},{1,0.3,0}},Speed={2,2},SpreadAngle={50,50},Texture="rbxassetid://115361100558524",Transparency={{0,0,0},{0.6976,0,0},{1,0.725,0.275}},ZOffset=1}
E[11]={Acceleration={0,0,0},Color={{0,1,0.2196,0.8706},{1,1,0.2196,0.8706}},EmissionDirection="Bottom",Lifetime={1,1},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=1,RotSpeed={120,120},Rotation={50,50},Size={{0,2.5,0},{1,2.5,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16509197144",Transparency={{0,0.0055,0},{0.7627,0.5355,0},{1,1,0}}}
E[12]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=17,Lifetime={0.4,1.35},LockedToPart=true,Name="Firebody",Rate=15,RotSpeed={0,0},Rotation={-180,180},Size={{0,0.125,0},{0.5119,0.8125,0},{1,0.1875,0}},Speed={0.05,0.05},SpreadAngle={360,360},Texture="rbxassetid://11534281007",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-0.5}
E[13]={Acceleration={0,15,0},Color={{0,0.0824,0,0.702},{1,0.0824,0,0.702}},Drag=10,Lifetime={1,1},LightEmission=-0.5,LockedToPart=true,Orientation="FacingCameraWorldUp",RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.1,0.2251,0},{0.2,0.3758,0},{0.3,0.4855,0},{0.4,0.5679,0},{0.5,0.6304,0},{0.6,0.6771,0},{0.7,0.7109,0},{0.8,0.7337,0},{0.9,0.7464,0},{1,0.75,0},{1,0.75,0}},Speed={0.0012,0.0012},SpreadAngle={0,360},Texture="rbxassetid://13686383219",Transparency={{0,1,0},{0.1608,0,0},{1,1,0}},ZOffset=-1}
E[14]={Acceleration={0,5,0},Color={{0,0,0,0},{1,0,0,0}},Drag=2.02,Lifetime={0.5,1},LockedToPart=true,Name="Fire",Rate=10,RotSpeed={0,0},Rotation={-180,180},Size={{0,2.25,0},{0.563,0.625,0},{1,0.5,0}},Speed={2,2},SpreadAngle={0,0},Texture="rbxassetid://11534281007",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-0.5}
E[15]={Acceleration={0,0,0},Color={{0,0.8314,0.1529,1},{0.5026,0.9765,0.298,1},{1,0.8314,0.2157,1}},Drag=1,Lifetime={2,2},LightEmission=1,Orientation="FacingCameraWorldUp",Rate=1,RotSpeed={0,0},Rotation={0,0},Size={{0,6,0},{1,6,0}},Speed={0,0},SpreadAngle={-1000,1000},Texture="http://www.roblox.com/asset/?id=14947864431",Transparency={{0,1,0},{0.5025,0,0},{1,1,0}}}
E[16]={Acceleration={0,5,0},Color={{0,0,0,0},{0.5682,0,0,0},{1,0.7765,0.0039,0.7137}},Drag=2.02,Lifetime={0.5,1},Name="Fire",Rate=10,RotSpeed={0,0},Rotation={-180,180},Size={{0,2,0},{1,2,0}},Speed={2,2},SpreadAngle={0,0},Texture="rbxassetid://11534281007",Transparency={{0,1,0},{0.5,0,0},{1,1,0}}}
E[17]={Acceleration={0,0,0},Color={{0,1,0.2,0.9882},{1,1,0.2,0.9882}},Lifetime={0.6,0.6},LightEmission=1,Name="Glow",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,5,0},{1,5,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://8663278927",Transparency={{0,1,0},{0.5035,0.8562,0},{1,1,0}},ZOffset=-1}
E[18]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.6,0.6},Name="Splatter",Rate=6,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,9.4375,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://11518019293",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[19]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.6,0.6},LockedToPart=true,Name="shockwave2",Rate=6,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,10,0}},Speed={0.0015,0.0015},SpreadAngle={360000,360000},Texture="rbxassetid://13916934000",Transparency={{0,1,0},{0.1753,0,0},{0.4595,0,0},{1,1,0}},ZOffset=-1}
E[20]={Acceleration={0,0,0},Color={{0,0.7843,0.0157,0.7725},{0.4698,0.4471,0.1059,0.7843},{1,0.7843,0.0157,0.7725}},Lifetime={0.6,0.6},LightEmission=1,LockedToPart=true,Name="shockwave2",RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,10,0}},Speed={0.0016,0.0016},SpreadAngle={360000,360000},Texture="rbxassetid://12401154143",Transparency={{0,1,0},{0.1753,0,0},{0.4595,0,0},{1,1,0}},ZOffset=-1}
E[21]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.6,0.6},LockedToPart=true,Name="HitParticle2",Rate=6,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{1,3.4375,0}},Speed={0.0169,0.0169},SpreadAngle={360,360},Texture="rbxassetid://12385813444",Transparency={{0,0,0},{0.4489,0.6062,0},{1,1,0}},ZOffset=-1}
E[22]={Acceleration={0,0,0},Color={{0,0.898,0.1255,1},{1,0.898,0.1255,1}},Drag=10,Lifetime={1,1},LightEmission=1,LockedToPart=true,Rate=3,RotSpeed={0,0},Rotation={-1000,1000},Size={{0,3,0},{1,3,0}},Speed={10,10},SpreadAngle={360,360},Texture="http://www.roblox.com/asset/?id=9232398267",Transparency={{0,1,0},{0.1963,0,0},{0.3024,1,0},{0.4005,0,0},{0.502,1,0},{0.6021,0,0},{0.7016,1,0},{0.8568,0,0},{1,1,0}},ZOffset=1}
E[23]={A0="Attachment15",A1="Attachment16",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.098,0.9843}},CurveSize0=3,CurveSize1=2,FaceCamera=true,LightEmission=1,Name="Beam5",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-2,Transparency={{0,0.5,0},{1,0.5,0}},Width0=0,Width1=4}
E[24]={A0="Attachment18",A1="Attachment10",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.098,0.9843}},CurveSize0=3,CurveSize1=2,FaceCamera=true,LightEmission=1,Name="Beam3",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-2,Transparency={{0,0.5,0},{1,0.5,0}},Width0=0,Width1=4}
E[25]={A0="Attachment12",A1="Attachment13",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.098,0.9843}},CurveSize0=3,CurveSize1=2,FaceCamera=true,LightEmission=1,Name="Beam4",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-2,Transparency={{0,0.5,0},{1,0.5,0}},Width0=0,Width1=4}
E[26]={A0="Attachment8",A1="Attachment9",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.098,0.9843}},CurveSize0=3,CurveSize1=2,FaceCamera=true,LightEmission=1,Name="Beam2",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-2,Transparency={{0,0.5,0},{1,0.5,0}},Width0=0,Width1=4}
E[27]={A0="Attachment4",A1="Attachment5",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.5412,0.9608}},CurveSize1=-6,LightEmission=1,Name="Beam1",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-3,Transparency={{0,0,0},{1,0,0}},Width0=4,Width1=1}
E[28]={A0="Attachment29",A1="Attachment34",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.098,0.9843}},CurveSize0=3,CurveSize1=2,FaceCamera=true,LightEmission=1,Name="Beam9",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-2,Transparency={{0,0.5,0},{1,0.5,0}},Width0=0,Width1=4}
E[29]={A0="Attachment31",A1="Attachment32",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.098,0.9843}},CurveSize0=3,CurveSize1=2,FaceCamera=true,LightEmission=1,Name="Beam10",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-2,Transparency={{0,0.5,0},{1,0.5,0}},Width0=0,Width1=4}
E[30]={A0="Attachment20",A1="Attachment21",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.098,0.9843}},CurveSize0=3,CurveSize1=2,FaceCamera=true,LightEmission=1,Name="Beam6",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-2,Transparency={{0,0.5,0},{1,0.5,0}},Width0=0,Width1=4}
E[31]={A0="Attachment23",A1="Attachment24",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.098,0.9843}},CurveSize0=3,CurveSize1=2,FaceCamera=true,LightEmission=1,Name="Beam7",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-2,Transparency={{0,0.5,0},{1,0.5,0}},Width0=0,Width1=4}
E[32]={A0="Attachment26",A1="Attachment27",Color={{0,1,0.098,0.9843},{0.4698,0.6471,0.0392,1},{1,1,0.5412,0.9608}},CurveSize1=-6,LightEmission=1,Name="Beam8",Segments=50,Texture="http://www.roblox.com/asset/?id=5319761683",TextureSpeed=-3,Transparency={{0,0,0},{1,0,0}},Width0=4,Width1=1}
E[33]={Acceleration={0,0,0},Color={{0,1,0.2196,0.4275},{1,1,0.2196,0.4275}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,1.6875,0},{1,7.0625,0}},Speed={0.01,0.01},SpreadAngle={0.01,0.01},Texture="http://www.roblox.com/asset/?id=5726444189",Transparency={{0,1,0},{0.4642,0.575,0},{1,1,0}}}
E[34]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={1,1},LightEmission=0.65,LightInfluence=1,LockedToPart=true,Name="Black",Orientation="VelocityPerpendicular",Rate=44,RotSpeed={360,360},Rotation={0,0},Size={{0,0.875,0},{1,9,0}},Speed={0.01,0.01},SpreadAngle={0.1,0.1},Texture="rbxassetid://867619398",TimeScale=0.6,Transparency={{0,0,0},{1,1,0}},ZOffset=-0.001}
E[35]={Acceleration={0,0,0},Color={{0,1,0.2784,0.5686},{1,1,0.2784,0.5686}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,6.5,0}},Speed={0.01,0.01},SpreadAngle={0.01,0.01},Texture="rbxassetid://14241795920",Transparency={{0,1,0},{0.4602,0,0},{1,1,0}}}
E[36]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={1,1},LightInfluence=1,LockedToPart=true,Name="Lightning2",Rate=2,RotSpeed={0,0},Rotation={-360,360},Size={{0,3,0},{1,3,0}},Speed={0.01,0.01},SpreadAngle={-360,360},Texture="rbxassetid://11492870634",TimeScale=0.7,Transparency={{0,0,0},{0.8593,0,0},{1,1,0}},ZOffset=1.1}
E[37]={Acceleration={0,10,0},Color={{0,1,0.2157,0.5294},{1,1,0.2157,0.5294}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="FacingCameraWorldUp",RotSpeed={0,0},Rotation={0,0},Size={{0,1,0},{1,1,0}},Speed={3,3},SpreadAngle={0,0},Texture="https://assetgame.roblox.com/asset/?id=12363778948&assetName=flare_2",Transparency={{0,1,0},{0.2366,0,0},{0.8506,0,0},{1,1,0}}}
E[38]={Acceleration={0,0,0},Color={{0,1,0.1137,0.349},{1,1,0.1137,0.349}},Drag=5,Lifetime={1,1},LightEmission=0.75,LightInfluence=1,LockedToPart=true,Name="Blue1",Rate=80,RotSpeed={0,0},Rotation={-180,180},Size={{0,1.5,0},{0.5442,0.1875,0},{1,0,0}},Speed={3,3},SpreadAngle={0,0},Texture="rbxassetid://5407030718",Transparency={{0,1,0},{0.0399,0.1,0},{0.819,0.2812,0},{1,1,0}},ZOffset=-1.1}
E[39]={Acceleration={0,0,0},Color={{0,1,0.2627,0.3725},{1,1,0.2627,0.3725}},Drag=5,Lifetime={1,1},LightEmission=0.75,LightInfluence=1,LockedToPart=true,Name="Blue2",Rate=80,RotSpeed={0,0},Rotation={-180,180},Size={{0,1.5,0},{0.5442,0.1875,0},{1,0,0}},Speed={3,3},SpreadAngle={0,0},Texture="rbxassetid://5407030718",Transparency={{0,1,0},{0.0399,0.1,0},{0.819,0.2812,0},{1,1,0}},ZOffset=-1.2}
E[40]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=5,Lifetime={1,1},LightInfluence=1,LockedToPart=true,Name="Black",Rate=50,RotSpeed={0,0},Rotation={-180,180},Size={{0,1.5,0},{0.5442,0.1875,0},{1,0,0}},Speed={3,3},SpreadAngle={0,0},Texture="rbxassetid://5407030718",Transparency={{0,1,0},{0.1777,0.2875,0},{0.8742,0.3438,0},{1,1,0}},ZOffset=-1}
E[41]={Acceleration={0,0,0},Color={{0,0.8353,0.8353,0.8353},{1,0.8353,0.8353,0.8353}},Drag=2,Lifetime={0.6,1},LightEmission=0.4,Name="Flames",Rate=12,RotSpeed={-15,15},Rotation={-360,360},Size={{0,0.8874,0.2048},{0.1011,1.2287,0.2048},{1,0.4778,0.2389}},Speed={1,1},SpreadAngle={0,0},Texture="rbxassetid://11822996479",Transparency={{0,1,0},{0.1887,0,0},{0.4095,0,0},{1,1,0}},ZOffset=-0.5}
E[42]={Acceleration={0,0,0},Color={{0,0.8353,0.8353,0.8353},{1,0.8353,0.8353,0.8353}},Lifetime={0.6,1.3},LightEmission=0.5,LockedToPart=true,Name="Small",Orientation="VelocityPerpendicular",Rate=12,RotSpeed={-15,15},Rotation={-360,360},Size={{0,0.6485,0.1024},{1,0.9556,0.1024}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://8114032502",Transparency={{0,1,0},{0.4678,0,0},{1,1,0}}}
E[43]={Acceleration={0,0,0},Color={{0,0.8353,0.8353,0.8353},{1,0.8353,0.8353,0.8353}},Drag=2,Lifetime={0.6,1.3},LightEmission=-1,LockedToPart=true,Name="Smoke",Rate=12,RotSpeed={-15,15},Rotation={-360,360},Size={{0,0.785,0.2389},{1,1.2628,0.273}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://6928325971",Transparency={{0,1,0},{0.4693,0.2899,0.0296},{1,1,0}}}
E[44]={Acceleration={0,0,0},Color={{0,0.1569,0.1569,0.1569},{1,0,0,0}},Lifetime={0.75,0.75},LockedToPart=true,Name="1",Orientation="VelocityPerpendicular",Rate=9,RotSpeed={-10,10},Rotation={-180,180},Size={{0,0,0},{1,4.9255,1.2411}},Speed={0.0761,0.0761},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=243728104",Transparency={{0,1,0},{0.5007,0.4862,0},{0.8048,0.895,0},{1,1,0}}}
E[45]={Acceleration={0,0,0},Color={{0,0.1569,0.1569,0.1569},{1,0,0,0}},Lifetime={0.75,0.75},LockedToPart=true,Name="2",Orientation="VelocityPerpendicular",Rate=9,RotSpeed={-10,10},Rotation={-180,180},Size={{0,0,0},{1,5.0908,0.4945}},Speed={0.0761,0.0761},SpreadAngle={0,0},Texture="rbxassetid://619393574",Transparency={{0,1,0},{0.5007,0.6796,0},{1,1,0}}}
E[46]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.45,0.45},LightInfluence=1,LockedToPart=true,Name="3",Orientation="VelocityPerpendicular",Rate=60,RotSpeed={300,300},Rotation={-360,360},Size={{0,0,0},{1,5.6782,0}},Speed={3.8057,3.8057},SpreadAngle={15,15},Texture="http://www.roblox.com/asset/?id=7387058218",Transparency={{0,1,0},{0.5,0,0},{1,1,0}}}
E[47]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},EmissionDirection="Left",Lifetime={0.5,1},LockedToPart=true,Name="4",Orientation="VelocityParallel",Rate=100,RotSpeed={-90,90},Rotation={-360,360},Size={{0,1.2075,0},{1,9.7618,0}},Speed={0.0008,0.0008},SpreadAngle={-360,360},Texture="rbxassetid://11446801985",Transparency={{0,0.7,0},{1,0.7,0}},ZOffset=0.1}
E[48]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={2,3.5},LockedToPart=true,Name="wave",Orientation="VelocityPerpendicular",Rate=1,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{1,13.491,0.4945}},Speed={0.0761,0.0761},SpreadAngle={0,0},Texture="rbxassetid://10372847108",Transparency={{0,1,0},{0.4979,0,0},{1,1,0}}}
E[49]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.75,1.75},LightEmission=0.6,LockedToPart=true,Name="wave1",Orientation="VelocityPerpendicular",Rate=1,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{1,11.922,0.4945}},Speed={0.0761,0.0761},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=12878479210",Transparency={{0,1,0},{0.4979,0,0},{1,1,0}}}
E[50]={Acceleration={0,90,0},Color={{0,1,0,0.0157},{1,1,0,0.0157}},Drag=25,EmissionDirection="Left",Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Particle2",Rate=30,RotSpeed={-150,150},Rotation={-360,360},Size={{0,0.2,0},{1,0.2,0}},Speed={35,75},SpreadAngle={0,360},Texture="rbxassetid://9537505714",TimeScale=0.35,Transparency={{0,1,0},{0.2565,1,0},{0.5,0,0},{1,1,0}},ZOffset=1}
E[51]={Acceleration={0,90,0},Color={{0,1,0,0.0157},{1,1,0,0.0157}},Drag=25,EmissionDirection="Left",Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Particle2",Rate=30,RotSpeed={-150,150},Rotation={-360,360},Size={{0,0.45,0},{1,0.45,0}},Speed={35,75},SpreadAngle={0,360},Texture="rbxassetid://10205180639",TimeScale=0.35,Transparency={{0,1,0},{0.2565,1,0},{0.5,0,0},{1,1,0}},ZOffset=1}
E[52]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.2,0.2},Name="Smoke1",Orientation="VelocityPerpendicular",Rate=45,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,4.5704,0},{0.2,7.549,0},{0.3,9.7027,0},{0.4,11.322,0},{0.5,12.555,0},{0.6,13.485,0},{0.7,14.167,0},{0.8,14.634,0},{0.9,14.909,0},{1,15,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://10439914655",TimeScale=0.35,Transparency={{0,1,0},{0.4756,0.6437,0},{1,1,0}},ZOffset=0.5}
E[53]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.2,0.2},Name="BlackS",Orientation="VelocityPerpendicular",RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,4.5704,0},{0.2,7.549,0},{0.3,9.7027,0},{0.4,11.322,0},{0.5,12.555,0},{0.6,13.485,0},{0.7,14.167,0},{0.8,14.634,0},{0.9,14.909,0},{1,15,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://11204150798",TimeScale=0.35,Transparency={{0,0.6875,0},{1,1,0}},ZOffset=0.1}
E[54]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=5,EmissionDirection="Front",Lifetime={0.4,0.7},LockedToPart=true,Name="smoke",Rate=400,RotSpeed={-360,360},Rotation={-360,360},Size={{0,0,0},{0.1412,1.8125,0},{0.7849,1.75,0},{1,0,0}},Speed={5,50},SpreadAngle={0,360},Texture="rbxassetid://9792585384",Transparency={{0,1,0},{0.4975,0.9563,0},{1,1,0}},ZOffset=1}
E[55]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=5,Lifetime={0.5,0.5},LightEmission=0.25,LockedToPart=true,Name="wind",Orientation="VelocityPerpendicular",Rate=100,RotSpeed={-360,360},Rotation={-360,360},Size={{0,0,0},{0.4622,8.4375,0},{1,10,0}},Speed={5,5},SpreadAngle={5,5},Texture="rbxassetid://10558510611",Transparency={{0,1,0},{0.5025,0.9438,0},{1,1,0}}}
E[56]={A0="Beam0",A1="A",Color={{0,0,0,0},{1,0,0,0}},CurveSize0=3,FaceCamera=true,Name="Beam0",Texture="rbxassetid://13976927757",TextureLength=3.625,TextureSpeed=1.5,Transparency={{0,1,0},{0.5092,0.2562,0},{0.8017,1,0},{1,1,0}},Width0=1,Width1=1}
E[57]={A0="mid",A1="lower",Color={{0,0.0353,0.0353,0.0353},{1,0.0353,0.0353,0.0353}},FaceCamera=true,Name="downside2",Texture="rbxassetid://14050886838",TextureLength=1.25,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.6215,Width1=0,ZOffset=-0.3}
E[58]={A0="mid",A1="lower",Color={{0,0.0235,0.0235,0.0235},{1,0.0235,0.0235,0.0235}},FaceCamera=true,Name="downside3",Texture="rbxassetid://14050886838",TextureLength=1.25,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.7147,Width1=0,ZOffset=-0.3}
E[59]={A0="mid",A1="left",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,Name="leftside1",Texture="rbxassetid://14050986957",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.7861,Width1=0}
E[60]={A0="mid",A1="left",Color={{0,0.0353,0.0353,0.0353},{1,0.0353,0.0353,0.0353}},FaceCamera=true,Name="leftside2",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.6215,Width1=0}
E[61]={A0="mid",A1="left",Color={{0,0.0235,0.0235,0.0235},{1,0.0235,0.0235,0.0235}},FaceCamera=true,Name="leftside3",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.7147,Width1=0,ZOffset=-0.5}
E[62]={A0="mid",A1="right",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,Name="rightside1",Texture="rbxassetid://14050986957",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.7861,Width1=0}
E[63]={A0="mid",A1="right",Color={{0,0.0353,0.0353,0.0353},{1,0.0353,0.0353,0.0353}},FaceCamera=true,Name="rightside2",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.6215,Width1=0}
E[64]={A0="mid",A1="right",Color={{0,0.0235,0.0235,0.0235},{1,0.0235,0.0235,0.0235}},FaceCamera=true,Name="rightside3",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.7147,Width1=0,ZOffset=-0.5}
E[65]={A0="mid",A1="upper",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,Name="upside1",Texture="rbxassetid://14050986957",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.7861,Width1=0}
E[66]={A0="mid",A1="upper",Color={{0,0.0353,0.0353,0.0353},{1,0.0353,0.0353,0.0353}},FaceCamera=true,Name="upside2",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.6215,Width1=0}
E[67]={A0="mid",A1="upper",Color={{0,0.0235,0.0235,0.0235},{1,0.0235,0.0235,0.0235}},FaceCamera=true,Name="upside3",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.7147,Width1=0,ZOffset=-0.5}
E[68]={A0="mid",A1="lower",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,Name="downside1",Texture="rbxassetid://14050986957",TextureLength=1.25,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=0.7861,Width1=0,ZOffset=-0.3}
E[69]={A0="Beam0",Color={{0,0,0,0},{1,0,0,0}},CurveSize0=3,FaceCamera=true,Name="Beam0",Texture="rbxassetid://13976927757",TextureLength=3.625,TextureSpeed=1.5,Transparency={{0,1,0},{0.5092,0.2562,0},{0.8017,1,0},{1,1,0}},Width0=1,Width1=1}
E[70]={A0="Att3",A1="Att4",Color={{0,1,0,0.0157},{1,1,0,0.0157}},FaceCamera=true,LightEmission=1,Name="Beam4",Texture="rbxassetid://14050983225",TextureLength=0.5,Transparency={{0,0,0},{1,0,0}},Width0=0.2,Width1=0.2}
E[71]={A0="mid",A1="lower",Color={{0,0.0353,0.0353,0.0353},{1,0.0353,0.0353,0.0353}},FaceCamera=true,Name="downside2",Texture="rbxassetid://14050886838",TextureLength=1.25,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.5223,Width1=0.6089,ZOffset=-0.3}
E[72]={A0="mid",A1="upper",Color={{0,0.0353,0.0353,0.0353},{1,0.0353,0.0353,0.0353}},FaceCamera=true,Name="upside2",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.5223,Width1=0}
E[73]={A0="mid",A1="left",Color={{0,0.0353,0.0353,0.0353},{1,0.0353,0.0353,0.0353}},FaceCamera=true,Name="leftside2",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.5223,Width1=0}
E[74]={A0="mid",A1="right",Color={{0,0.0353,0.0353,0.0353},{1,0.0353,0.0353,0.0353}},FaceCamera=true,Name="rightside2",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.5223,Width1=0}
E[75]={A0="mid",A1="lower",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,Name="downside1",Texture="rbxassetid://14050986957",TextureLength=1.25,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.9257,Width1=0.6089,ZOffset=-0.3}
E[76]={A0="mid",A1="lower",Color={{0,0.0235,0.0235,0.0235},{1,0.0235,0.0235,0.0235}},FaceCamera=true,Name="downside3",Texture="rbxassetid://14050886838",TextureLength=1.25,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.7506,Width1=0.6089,ZOffset=-0.3}
E[77]={A0="mid",A1="left",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,Name="leftside1",Texture="rbxassetid://14050986957",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.9257,Width1=0}
E[78]={A0="mid",A1="left",Color={{0,0.0235,0.0235,0.0235},{1,0.0235,0.0235,0.0235}},FaceCamera=true,Name="leftside3",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.7506,Width1=0,ZOffset=-0.5}
E[79]={A0="mid",A1="upper",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,Name="upside1",Texture="rbxassetid://14050986957",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.9257,Width1=0}
E[80]={A0="mid",A1="upper",Color={{0,0.0235,0.0235,0.0235},{1,0.0235,0.0235,0.0235}},FaceCamera=true,Name="upside3",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.7506,Width1=0,ZOffset=-0.5}
E[81]={A0="mid",A1="right",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,Name="rightside1",Texture="rbxassetid://14050986957",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.9257,Width1=0}
E[82]={A0="mid",A1="right",Color={{0,0.0235,0.0235,0.0235},{1,0.0235,0.0235,0.0235}},FaceCamera=true,Name="rightside3",Texture="rbxassetid://14050886838",TextureLength=0.875,TextureSpeed=1.4,Transparency={{0,0,0},{1,0,0}},Width0=1.7506,Width1=0,ZOffset=-0.5}
E[83]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},EmissionDirection="Right",Lifetime={1,1},LightInfluence=1,LockedToPart=true,Name="6",RotSpeed={-110,120},Rotation={-45,40},Size={{0,0.0643,0},{1,0.1743,0}},Speed={7,17},SpreadAngle={10,60},Texture="rbxassetid://603193846",Transparency={{0,1,0},{0.243,0.3204,0},{0.5007,0,0},{0.591,0.7514,0},{1,1,0}}}
E[84]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=1.1,Lifetime={0.7,0.7},LockedToPart=true,Name="dust",Orientation="VelocityParallel",Rate=100,RotSpeed={-75,75},Rotation={-360,360},Size={{0,0,0},{0.1579,0.5234,0},{1,0,0}},Speed={5.328,7.6115},SpreadAngle={-360,360},Texture="rbxassetid://10205180639",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[85]={Acceleration={0,0,0},Color={{0,1,0.2549,0.2549},{1,1,0,0}},Drag=10,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Glare",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,0.3952,0},{1,0.3952,0}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://10598374841",Transparency={{0,1,0},{0.4989,0,0},{1,1,0}},ZOffset=1}
E[86]={Acceleration={0,0,0},Color={{0,1,0,0},{1,1,0,0}},Drag=10,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Emission",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.079,0},{1,0.4941,0}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://10365552890",Transparency={{0,1,0},{0.5021,0.9688,0},{1,1,0}},ZOffset=1}
E[87]={Acceleration={0,0,0},Color={{0,1,0,0},{1,1,0,0}},Drag=10,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Emission2",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.4447,0},{1,0,0}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://10357918337",Transparency={{0,1,0},{0.5037,0.8938,0},{1,1,0}},ZOffset=1}
E[88]={Acceleration={0,0,0},Color={{0,1,0,0},{1,1,0,0}},Drag=5,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Dust",Rate=35,RotSpeed={-45,45},Rotation={-360,360},Size={{0,0.0988,0},{1,0,0}},Speed={0.079,0.3952},SpreadAngle={360,360},Texture="rbxassetid://11156583888",Transparency={{0,1,0},{0.5,0.675,0},{1,1,0}},ZOffset=1}
E[89]={Acceleration={0,0,0},Color={{0,1,0.2549,0.2549},{1,1,0,0}},Drag=10,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Glow",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,0.079,0},{1,0.079,0}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://8451174579",Transparency={{0,1,0},{0.4989,0,0},{1,1,0}},ZOffset=1}
E[90]={Acceleration={0,0,0},Color={{0,1,0,0.0157},{1,1,0,0.0157}},Drag=3,Lifetime={0.5,0.5},LockedToPart=true,Name="dust",Orientation="VelocityParallel",Rate=41,RotSpeed={-75,75},Rotation={-360,360},Size={{0,0,0},{0.1579,0.1689,0},{1,0,0}},Speed={1.7194,2.4563},SpreadAngle={-360,360},Texture="rbxassetid://10205180639",TimeScale=0.25,Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[91]={Acceleration={0,0,0},Color={{0,1,0,0.0157},{1,1,0,0.0157}},Lifetime={2,2},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="emblem4",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0.3172,0},{1,0.3172,0}},Speed={0.0016,0.0016},SpreadAngle={0,0},Texture="rbxassetid://15149881617",Transparency={{0,1,0},{0.5008,0,0},{0.7395,0.8,0},{1,1,0}},ZOffset=3}
E[92]={Acceleration={0,0,0},Color={{0,1,0.2549,0.2549},{1,1,0,0}},Drag=10,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Glare",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,0.7929,0},{1,0.7929,0}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://10598374841",Transparency={{0,1,0},{0.4989,0,0},{1,1,0}},ZOffset=1}
E[93]={Acceleration={0,0,0},Color={{0,1,0,0},{1,1,0,0}},Drag=10,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Emission",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.1586,0},{1,0.9912,0}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://10365552890",Transparency={{0,1,0},{0.5021,0.9688,0},{1,1,0}},ZOffset=1}
E[94]={Acceleration={0,0,0},Color={{0,1,0,0},{1,1,0,0}},Drag=10,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Emission2",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.8921,0},{1,0,0}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://10357918337",Transparency={{0,1,0},{0.5037,0.8938,0},{1,1,0}},ZOffset=1}
E[95]={Acceleration={0,0,0},Color={{0,1,0,0},{1,1,0,0}},Drag=5,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Dust",Rate=35,RotSpeed={-45,45},Rotation={-360,360},Size={{0,0.1982,0},{1,0,0}},Speed={0.1586,0.7929},SpreadAngle={360,360},Texture="rbxassetid://11156583888",Transparency={{0,1,0},{0.5,0.675,0},{1,1,0}},ZOffset=1}
E[96]={Acceleration={0,0,0},Color={{0,1,0.2549,0.2549},{1,1,0,0}},Drag=10,Lifetime={1.25,1.25},LightEmission=1,LockedToPart=true,Name="Glow",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,0.1586,0},{1,0.1586,0}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://8451174579",Transparency={{0,1,0},{0.4989,0,0},{1,1,0}},ZOffset=1}
E[97]={Acceleration={0,0,0},Color={{0,1,0,0.0157},{1,1,0,0.0157}},Drag=3,Lifetime={0.5,0.5},LockedToPart=true,Name="dust",Orientation="VelocityParallel",Rate=100,RotSpeed={-75,75},Rotation={-360,360},Size={{0,0,0},{0.1579,0.3389,0},{1,0,0}},Speed={3.4495,4.9278},SpreadAngle={-360,360},Texture="rbxassetid://10205180639",TimeScale=0.25,Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[98]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=1.1,Lifetime={0.7,0.7},LockedToPart=true,Name="dust",Orientation="VelocityParallel",Rate=60,RotSpeed={-75,75},Rotation={-360,360},Size={{0,0,0},{0.1579,0.531,0},{1,0,0}},Speed={5.328,7.6115},SpreadAngle={-360,360},Texture="rbxassetid://10205180639",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[99]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=1.1,Lifetime={0.7,0.7},LockedToPart=true,Name="dust",Orientation="VelocityParallel",Rate=60,RotSpeed={-75,75},Rotation={-360,360},Size={{0,0,0},{0.1579,0.2168,0},{1,0,0}},Speed={2.1751,3.1073},SpreadAngle={-360,360},Texture="rbxassetid://10205180639",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[100]={A0="mid",A1="back",Color={{0,0,0,0},{1,0,0,0}},CurveSize1=1,Name="1",Segments=80,Texture="rbxassetid://12788868051",TextureLength=0.5,Transparency={{0,0,0},{1,1,0}},Width0=2,Width1=5}
E[101]={A0="mid",A1="back",Color={{0,0,0,0},{1,0,0,0}},CurveSize1=1,Name="2",Segments=80,Texture="rbxassetid://14050984567",TextureLength=0.5,Transparency={{0,0,0},{1,1,0}},Width0=2,Width1=5}
E[102]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=1.1,Lifetime={0.7,0.7},LockedToPart=true,Name="dust",Orientation="VelocityParallel",Rate=60,RotSpeed={-75,75},Rotation={-360,360},Size={{0,0,0},{0.1579,0.2137,0},{1,0,0}},Speed={2.1751,3.1073},SpreadAngle={-360,360},Texture="rbxassetid://10205180639",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[103]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},EmissionDirection="Right",Lifetime={1,1},LightInfluence=1,LockedToPart=true,Name="1",Orientation="VelocityPerpendicular",Rate=9,RotSpeed={0,0},Rotation={-5,-5},Size={{0,1.8166,0},{1,3.6502,0}},Speed={0.0076,0.0076},SpreadAngle={0,0},Texture="rbxassetid://14197583306",Transparency={{0,1,0},{0.5006,0.5027,0},{1,1,0}},ZOffset=2}
E[104]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={5,5},LightInfluence=1,LockedToPart=true,Name="2",Rate=1,RotSpeed={0,0},Rotation={0,0},Size={{0,0.6198,0},{0.4719,4.382,0},{1,7.251,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://14049993216",Transparency={{0,1,0},{0.5166,0,0},{1,1,0}}}
E[105]={A0="lower",A1="Back",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,LightInfluence=1,Name="Beam2",Texture="rbxassetid://14050889274",TextureLength=1.25,TextureSpeed=0.4,Transparency={{0,0.7189,0},{1,1,0}},Width0=0.7611,Width1=15.223,ZOffset=-0.8}
E[106]={A0="lower",A1="Back",Color={{0,0,0,0},{1,0,0,0}},FaceCamera=true,LightInfluence=1,Name="Beam1",Texture="https://assetgame.roblox.com/asset/?id=12713360567&assetName=trail2",TextureLength=1.25,TextureSpeed=0.4,Transparency={{0,0.2595,0},{0.5006,0.6432,0},{1,1,0}},Width0=0.7611,Width1=30.446,ZOffset=-0.5}
E[107]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=1.1,Lifetime={0.7,0.7},LockedToPart=true,Name="dust",Orientation="VelocityParallel",Rate=60,RotSpeed={-75,75},Rotation={-360,360},Size={{0,0,0},{0.1579,0.5234,0},{1,0,0}},Speed={5.328,7.6115},SpreadAngle={-360,360},Texture="rbxassetid://10205180639",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[108]={Acceleration={0,8.5498,0},Color={{0,0.0667,0.1294,1},{0.6349,1,0.3608,0.1098},{1,1,0,0}},Drag=15,Lifetime={0.25,0.75},Name="aa1",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,0.2445,0.1994},{0.2,0.407,0.1994},{0.3,0.4999,0.1994},{0.4,0.5496,0.1994},{0.5,0.5756,0.1994},{0.6,0.5887,0.1994},{0.7,0.5949,0.1994},{0.8,0.5975,0.1994},{0.9,0.5983,0.1994},{1,0.5983,0.1994}},Speed={4.2749,12.825},SpreadAngle={360,360},Texture="rbxassetid://138209242993782",Transparency={{0,0,0},{1,0,0}},ZOffset=-0.5}
E[109]={Acceleration={0,7.387,0},Color={{0,0.0902,0.2118,1},{0.263,0.3059,0.0118,0.9373},{0.6246,1,0.23,0},{1,1,0,0}},Drag=15,Lifetime={0.25,0.75},Name="b3",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,2.8163,0}},Speed={0.7387,11.325},SpreadAngle={360,360},Texture="rbxassetid://16010698693",Transparency={{0,0,0},{1,0,0}},ZOffset=-0.7}
E[110]={Acceleration={0,2.6718,0},Color={{0,0.4745,0.1686,1},{1,0.4745,0.1686,1}},Drag=15,Lifetime={0.25,0.75},Name="Wind35",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,0.1223,0.0997},{0.2,0.2035,0.0997},{0.3,0.2499,0.0997},{0.4,0.2748,0.0997},{0.5,0.2878,0.0997},{0.6,0.2943,0.0997},{0.7,0.2975,0.0997},{0.8,0.2987,0.0997},{0.9,0.2991,0.0997},{1,0.2992,0.0997}},Speed={2.1375,6.4124},SpreadAngle={360,360},Texture="rbxassetid://91804963265247",Transparency={{0,0,0},{1,0,0}}}
E[111]={Acceleration={0,14.156,0},Color={{0,0.9922,0.2,0},{1,0.9922,0.2,0}},Drag=3.5,Lifetime={0.75,1.15},Name="Specs",Rate=50,RotSpeed={500,700},Rotation={-360,360},Size={{0,0,0},{0.2805,0.1957,0.1957},{1,0,0}},Speed={5.8707,11.741},SpreadAngle={360,360},Texture="rbxassetid://8084996370",Transparency={{0,0,0},{1,0,0}},VelocityInheritance=0.5,ZOffset=2.5312}
E[112]={Acceleration={0,11.596,0},Color={{0,1,0.2902,0.149},{1,1,0.2902,0.149}},Drag=5,Lifetime={0.25,0.75},Name="Chromatic Smoke 1",Rate=15,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,0.4245,0.3463},{0.2,0.7066,0.3463},{0.3,0.8678,0.3463},{0.4,0.9541,0.3463},{0.5,0.9992,0.3463},{0.6,1.022,0.3463},{0.7,1.0328,0.3463},{0.8,1.0373,0.3463},{0.9,1.0386,0.3463},{1,1.0388,0.3463}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://119285901217815",Transparency={{0,0,0},{1,0,0}}}
E[113]={Acceleration={0,0,0},Color={{0,1,0.3765,0.0667},{1,1,0.3765,0.0667}},Drag=5,EmissionDirection="Front",Lifetime={0.1,0.3},LightEmission=1,Name="FLAME SHARDS 22",Rate=15,RotSpeed={0,0},Rotation={-180,180},Size={{0,2.8434,0},{0.389,5.6369,3.122},{1,8.1518,0}},Speed={0.0016,0.0016},SpreadAngle={360,360},Texture="rbxassetid://16879789169",Transparency={{0,1,0},{0.104,0.9147,0},{0.2331,0.6755,0},{0.6003,0.3717,0},{0.8722,0.8529,0},{1,1,0}},ZOffset=1}
E[114]={Acceleration={0,4.5298,0},Color={{0,0.4745,0.1686,1},{1,0.4745,0.1686,1}},Drag=15,Lifetime={0.25,0.75},Name="Wind35",Rate=15,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,0.2073,0.1691},{0.2,0.345,0.1691},{0.3,0.4237,0.1691},{0.4,0.4659,0.1691},{0.5,0.4879,0.1691},{0.6,0.499,0.1691},{0.7,0.5043,0.1691},{0.8,0.5065,0.1691},{0.9,0.5071,0.1691},{1,0.5072,0.1691}},Speed={3.6239,10.872},SpreadAngle={360,360},Texture="rbxassetid://91804963265247",Transparency={{0,0,0},{1,0,0}}}
E[115]={Acceleration={0,12.524,0},Color={{0,0.0902,0.2118,1},{0.263,0.3059,0.0118,0.9373},{0.6246,1,0.23,0},{1,1,0,0}},Drag=15,Lifetime={0.25,0.75},LightEmission=-1,Name="b3",Rate=50,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,4.7748,0}},Speed={1.2524,19.2},SpreadAngle={360,360},Texture="rbxassetid://16010698693",Transparency={{0,0,0},{1,0,0}},ZOffset=-0.7}
E[116]={Acceleration={0,14.495,0},Color={{0,0.0667,0.1294,1},{0.6349,1,0.3608,0.1098},{1,1,0,0}},Drag=15,Lifetime={0.25,0.75},LightEmission=-1,Name="aa1",Rate=50,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,0.4146,0.3382},{0.2,0.69,0.3382},{0.3,0.8475,0.3382},{0.4,0.9318,0.3382},{0.5,0.9758,0.3382},{0.6,0.9981,0.3382},{0.7,1.0086,0.3382},{0.8,1.013,0.3382},{0.9,1.0143,0.3382},{1,1.0145,0.3382}},Speed={7.2478,21.743},SpreadAngle={360,360},Texture="rbxassetid://138209242993782",Transparency={{0,0,0},{1,0,0}},ZOffset=-0.5}
E[117]={Acceleration={0,9.0597,0},Color={{0,0.1137,0.2745,1},{1,1,0,0.4}},Drag=15,Lifetime={0.25,0.75},LightEmission=-14,Name="aa1",Rate=15,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,0.4146,0.3382},{0.2,0.69,0.3382},{0.3,0.8475,0.3382},{0.4,0.9318,0.3382},{0.5,0.9758,0.3382},{0.6,0.9981,0.3382},{0.7,1.0086,0.3382},{0.8,1.013,0.3382},{0.9,1.0143,0.3382},{1,1.0145,0.3382}},Speed={7.2478,21.743},SpreadAngle={360,360},Texture="rbxassetid://138209242993782",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[118]={Acceleration={0,0,0},Color={{0,0.4392,0.251,1},{1,0.4392,0.251,1}},Lifetime={1.5,2},LightEmission=1,LockedToPart=true,Name="Portal",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={-15,15},Rotation={-360,360},Size={{0,5,0},{1,5,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16231199025",Transparency={{0,1,0},{0.477,0.2116,0.1058},{1,1,0}},ZOffset=0.1}
E[119]={Acceleration={0,0,0},Color={{0,0.502,0.3765,1},{1,0.502,0.3765,1}},Lifetime={1.5,2},LightEmission=1,LockedToPart=true,Name="Portal",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={-45,45},Rotation={-360,360},Size={{0,4.0956,0.9898},{1,5.8703,0.8191}},Speed={0.01,0.01},SpreadAngle={15,15},Texture="rbxassetid://16725229832",Transparency={{0,1,0},{0.477,0.2116,0.1058},{1,1,0}},ZOffset=0.1}
E[120]={Acceleration={0,0,0},Color={{0,0.6902,0.4157,1},{1,0.6902,0.4157,1}},Lifetime={1.5,1.5},LightEmission=1,LockedToPart=true,Name="Wing",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,2.65,0},{1,2.65,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16724337991",Transparency={{0,1,0},{0.5,0.5,0},{1,1,0}}}
E[121]={Acceleration={0,0,0},Color={{0,0.3137,0.251,1},{1,0.3137,0.251,1}},Drag=3,EmissionDirection="Front",Lifetime={2,5},LightEmission=1,LockedToPart=true,Name="Fire",Rate=1,RotSpeed={-15,15},Rotation={-360,360},Shape="Disc",Size={{0,1.9454,0.4437},{1,3.1741,0.4096}},Speed={0,0},SpreadAngle={15,15},Texture="rbxassetid://16701490467",Transparency={{0,1,0},{0.2301,0.2116,0.0952},{1,1,0}}}
E[122]={Acceleration={0,0,-0.2},Color={{0,0.3647,0.2353,1},{1,0.3647,0.2353,1}},Drag=3,EmissionDirection="Front",Lifetime={3,5},LightEmission=1,LockedToPart=true,Name="Orbs",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{1,0.1,0.04}},Speed={0.5,1},SpreadAngle={30,30},Texture="rbxassetid://16229899682",Transparency={{0,1,0},{0.2,0.1,0.05},{0.9,0.4,0.1},{1,1,0}}}
E[123]={Acceleration={0,0,-0.2},Color={{0,0.3647,0.2353,1},{1,0.3647,0.2353,1}},Drag=3,EmissionDirection="Front",Lifetime={3,5},LightEmission=1,LockedToPart=true,Name="Stars",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.2,0.25,0.1},{1,0,0}},Speed={0.5,1},SpreadAngle={30,30},Texture="rbxassetid://16241095388",Transparency={{0,0,0},{1,0,0}}}
E[124]={Acceleration={0,0,0},Color={{0,0.4627,0.298,1},{1,0.4627,0.298,1}},Drag=5,Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Flies",Rate=1,RotSpeed={0,0},Rotation={-360,360},Size={{0,28.9,0},{1,28.9,0}},Speed={0.8257,4.1285},SpreadAngle={0,0},Texture="rbxassetid://5076152048",Transparency={{0,1,0},{0.4,0.7319,0},{0.5,0.8078,0},{0.6,0.8643,0},{0.7,0.9082,0},{0.8,0.9439,0},{0.9,0.9739,0},{1,1,0}},ZOffset=1}
E[125]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={1.5,2.5},LockedToPart=true,Name="Ground",Orientation="VelocityPerpendicular",RotSpeed={-5,5},Rotation={-360,360},Size={{0,11.146,0},{1,11.146,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://10890181552",Transparency={{0,1,0},{0.3412,0.8875,0},{1,1,0}},ZOffset=0.01}
E[126]={Acceleration={0,0,0},Color={{0,0.4627,0.298,1},{1,0.4627,0.298,1}},Drag=5,Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Flies",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={0,0},Rotation={-360,360},Size={{0,28.9,0},{1,28.9,0}},Speed={0.8257,4.1285},SpreadAngle={0,0},Texture="rbxassetid://5076152048",Transparency={{0,1,0},{0.4,0.7319,0},{0.5,0.8078,0},{0.6,0.8643,0},{0.7,0.9082,0},{0.8,0.9439,0},{0.9,0.9739,0},{1,1,0}}}
E[127]={Acceleration={0,0,0},Color={{0,0.3216,0.1843,1},{1,0.3216,0.1843,1}},Drag=5,Lifetime={0.7,1.2},LightEmission=1,LockedToPart=true,Name="Stars",Rate=15,RotSpeed={0,0},Rotation={0,0},Shape="Sphere",Size={{0,0,0},{0.4,1.2666,0.2472},{1,0,0}},Speed={5.0662,15.199},SpreadAngle={0,0},Texture="rbxassetid://14006783533",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[128]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={1.5,2.5},LockedToPart=true,Name="Smoke",Rate=55,RotSpeed={-5,5},Rotation={-360,360},Shape="Disc",Size={{0,5.0662,0},{1,5.0662,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://10890181552",Transparency={{0,1,0},{0.3263,0.75,0},{1,1,0}},ZOffset=-4.9}
E[129]={Acceleration={0,0,0},Color={{0,0.2745,0.2078,1},{1,0.2745,0.2078,1}},Lifetime={1.5,2.5},LightEmission=1,LockedToPart=true,Name="Smoke",Rate=55,RotSpeed={-5,5},Rotation={-360,360},Shape="Disc",Size={{0,5.0662,0},{1,5.0662,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://10890181552",Transparency={{0,1,0},{0.3412,0.8875,0},{1,1,0}},ZOffset=-4.8}
E[130]={Acceleration={0,0,0},Color={{0,0.3216,0.1843,1},{1,0.3216,0.1843,1}},Drag=5,Lifetime={0.7,1.2},LightEmission=1,LockedToPart=true,Name="Shards",Orientation="VelocityParallel",Rate=85,RotSpeed={0,0},Rotation={90,90},Shape="Sphere",Size={{0,0,0},{0.0971,0.8106,0.304},{1,0,0}},Speed={3.0397,15.199},SpreadAngle={0,0},Texture="rbxassetid://1315202524",Transparency={{0,0,0},{1,0,0}},ZOffset=1.1}
E[131]={Acceleration={0,0,0},Color={{0,0.3216,0.1843,1},{1,0.3216,0.1843,1}},Drag=5,Lifetime={0.7,1.2},LightEmission=1,LockedToPart=true,Name="Flies",Rate=65,RotSpeed={0,0},Rotation={-360,360},Shape="Sphere",Size={{0,0,0},{0.4,1.2666,0.2472},{1,0,0}},Speed={1.0132,5.0662},SpreadAngle={0,0},Texture="rbxassetid://15974043952",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[132]={Acceleration={0,0,0},Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},Lifetime={0.25,0.35},LightEmission=0.4,LockedToPart=true,Name="Star",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0.1357,0},{0.137,1.2159,0},{0.5218,1.0132,0},{0.636,1.2159,0},{0.8829,0.8233,0},{1,1.2159,0}},Speed={0.0004,0.0004},SpreadAngle={0,0},Texture="rbxassetid://14006783533",Transparency={{0,0,0},{1,0,0}}}
E[133]={Acceleration={0,0,0},Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},Lifetime={0.25,1},LightEmission=1,LockedToPart=true,Name="Yuh",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0.1357,0},{0.1373,0.9108,0},{0.5356,0.7364,0},{0.6356,1.0077,0},{0.8831,0.6201,0},{1,1.0132,0}},Speed={0.0004,0.0004},SpreadAngle={0,0},Texture="rbxassetid://10317000242",Transparency={{0,0,0},{1,0,0}}}
E[134]={Acceleration={0,0,0},Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},Lifetime={2,2.7},LightEmission=1,LockedToPart=true,Name="Yuh",Rate=15,RotSpeed={-25,25},Rotation={-360,360},Size={{0,0,0},{0.1,0.5322,0},{0.2,0.959,0},{0.3,1.2675,0},{0.4,1.4832,0},{0.5,1.637,0},{0.6,1.7515,0},{0.7,1.8406,0},{0.8,1.9128,0},{0.9,1.9736,0},{1,2.0265,0},{1,2.0265,0}},Speed={0.0004,0.0004},SpreadAngle={0,0},Texture="rbxassetid://1053548563",Transparency={{0,0.5,0},{0.1,0.6313,0},{0.2,0.7366,0},{0.3,0.8127,0},{0.4,0.8659,0},{0.5,0.9039,0},{0.6,0.9322,0},{0.7,0.9541,0},{0.8,0.9719,0},{0.9,0.987,0},{1,1,0}},ZOffset=-0.1}
E[135]={A0="BehindStar1",A1="LeftStar1",Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},FaceCamera=true,LightEmission=1,Name="Yup",Texture="rbxassetid://16927727427",TextureLength=8.106,Transparency={{0,0,0},{1,0,0}},Width0=0.2533,Width1=0.2533,ZOffset=0.04}
E[136]={A0="BehindStar1",A1="LeftStar1",Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},FaceCamera=true,LightEmission=1,Name="Yup",Texture="rbxassetid://16927727427",TextureLength=15.199,Transparency={{0,0,0},{1,0,0}},Width0=0.2533,Width1=0.2533,ZOffset=0.04}
E[137]={A0="LeftStar1",A1="LeftStar1",Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},FaceCamera=true,LightEmission=1,Name="Yup",Texture="rbxassetid://16927727427",TextureLength=8.106,Transparency={{0,0,0},{1,0,0}},Width0=0.2533,Width1=0.2533,ZOffset=0.04}
E[138]={A0="LeftStar1",A1="LeftStar1",Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},FaceCamera=true,LightEmission=1,Name="Yup",Texture="rbxassetid://16927727427",TextureLength=15.199,Transparency={{0,0,0},{1,0,0}},Width0=0.2533,Width1=0.2533,ZOffset=0.04}
E[139]={A0="LeftStar1",A1="Yu",Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},FaceCamera=true,LightEmission=1,Name="Yup",Texture="rbxassetid://16927727427",TextureLength=15.199,Transparency={{0,0,0},{1,0,0}},Width0=0.2533,Width1=0.2533,ZOffset=0.04}
E[140]={A0="LeftStar1",A1="Yu",Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},FaceCamera=true,LightEmission=1,Name="Yup",Texture="rbxassetid://16927727427",TextureLength=8.106,Transparency={{0,0,0},{1,0,0}},Width0=0.2533,Width1=0.2533,ZOffset=0.04}
E[141]={A0="Yu",A1="LeftStar1",Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},FaceCamera=true,LightEmission=1,Name="Yup",Texture="rbxassetid://16927727427",TextureLength=8.106,Transparency={{0,0,0},{1,0,0}},Width0=0.2533,Width1=0.2533,ZOffset=0.04}
E[142]={A0="Yu",A1="LeftStar1",Color={{0,0.4471,0.1686,1},{1,0.4471,0.1686,1}},FaceCamera=true,LightEmission=1,Name="Yup",Texture="rbxassetid://16927727427",TextureLength=15.199,Transparency={{0,0,0},{1,0,0}},Width0=0.2533,Width1=0.2533,ZOffset=0.04}
E[143]={Acceleration={0,0.1,0},Color={{0,0.2824,1,0.0824},{1,0.2824,1,0.0824}},Drag=1,Lifetime={2,4},LightEmission=1,LockedToPart=true,Name="star",Rate=15,RotSpeed={0,0},Rotation={0,360},Shape="Sphere",Size={{0,0.125,0.125},{1,0,0}},Speed={2,2},SpreadAngle={360,360},Texture="rbxassetid://16995731379",Transparency={{0,1,0},{0.1987,0,0},{0.8018,0,0},{1,1,0}}}
E[144]={Acceleration={0,1,0},Color={{0,0,0,0},{1,0,0,0}},Drag=1,Lifetime={1.5,2.4},LockedToPart=true,Name="fogbacl",RotSpeed={0,0},Rotation={-360,360},Size={{0,4,0},{1,4,0}},Speed={1,1},SpreadAngle={30,30},Texture="rbxassetid://11381560992",TimeScale=0.7,Transparency={{0,1,0},{0.5007,0.5875,0},{1,1,0}},ZOffset=-5}
E[145]={Acceleration={0,1,0},Color={{0,0.5059,1,0.451},{1,0.5059,1,0.451}},Drag=1,Lifetime={1.5,2.4},LightEmission=1,LockedToPart=true,Name="fog",RotSpeed={0,0},Rotation={-360,360},Size={{0,3,0},{1,3,0}},Speed={1,1},SpreadAngle={30,30},Texture="rbxassetid://11381560992",TimeScale=0.7,Transparency={{0,1,0},{0.5239,0.7125,0},{1,1,0}}}
E[146]={Acceleration={0,0,0},Color={{0,0.4706,1,0.3529},{1,0.4706,1,0.3529}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Lightning1",Rate=3,RotSpeed={0,0},Rotation={-360,360},Size={{0,2,0},{1,2,0}},Speed={0.001,0.001},SpreadAngle={-360,360},Texture="rbxassetid://11492870634",Transparency={{0,0,0},{0.8593,0,0},{1,1,0}}}
E[147]={Acceleration={0,0,0},Color={{0,0.3843,0.6627,1},{1,0.3843,0.6627,1}},Lifetime={2,2},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=5,RotSpeed={200,200},Rotation={360,360},Size={{0,6.8767,0},{1,0,0}},Speed={0.01,0.01},SpreadAngle={180,180},Texture="rbxassetid://12957162958",Transparency={{0,1,0},{0.4927,0.725,0},{1,1,0}}}
E[148]={Acceleration={0,0,0},Color={{0,0.3843,0.6627,1},{1,0.3843,0.6627,1}},Lifetime={2,2},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=2,RotSpeed={200,200},Rotation={360,360},Size={{0,6.8767,0},{1,0,0}},Speed={0.01,0.01},SpreadAngle={180,180},Texture="rbxassetid://12957162958",Transparency={{0,1,0},{0.5033,0.1937,0},{1,1,0}}}
E[149]={Acceleration={0,0,0},Color={{0,0.4235,0.5922,0.9765},{1,0.4235,0.5922,0.9765}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Star",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,7.0625,0}},Speed={0.001,0.001},SpreadAngle={0.01,0.01},Texture="rbxassetid://10369597080",TimeScale=0.65,Transparency={{0,1,0},{0.5066,0.5875,0},{1,1,0}},ZOffset=0.001}
E[150]={Acceleration={0,0,0},Color={{0,0.4235,0.5922,0.9765},{1,0.4235,0.5922,0.9765}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Star",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,9.9376,1.5023}},Speed={0.001,0.001},SpreadAngle={0.01,0.01},Texture="rbxassetid://12386390257",TimeScale=0.65,Transparency={{0,1,0},{0.498,0.6625,0},{1,1,0}}}
E[151]={Acceleration={0,0,0},Color={{0,0.4235,0.5922,0.9765},{1,0.4235,0.5922,0.9765}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Star",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,9.9376,1.5023}},Speed={1,1},SpreadAngle={10,10},Texture="rbxassetid://12386390257",TimeScale=0.65,Transparency={{0,1,0},{0.498,0.6625,0},{1,1,0}}}
E[152]={Acceleration={0,0,0},Color={{0,0.3333,0.4549,1},{1,0.3333,0.4549,1}},EmissionDirection="Bottom",Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Leaves",Orientation="FacingCameraWorldUp",Rate=10,RotSpeed={-90,90},Rotation={-1,1},Size={{0,0.15,0},{1,0.15,0}},Speed={1,5},SpreadAngle={0,0},Texture="https://assetgame.roblox.com/asset/?id=12363778948&assetName=flare_2",TimeScale=0.4,Transparency={{0,1,0},{0.0955,0,0},{0.8508,0,0},{1,0.9875,0}}}
E[153]={Acceleration={0,0,0},Color={{0,0.6,0.6863,1},{1,0.6,0.6863,1}},Lifetime={1,1},LightEmission=0.6,LightInfluence=1,LockedToPart=true,Name="Clound",Rate=30,RotSpeed={0,0},Rotation={0,0},Shape="Disc",Size={{0,3,0},{1,3,0}},Speed={2,2},SpreadAngle={180.18,180.18},Texture="rbxassetid://8187308602",TimeScale=0.25,Transparency={{0,1,0},{0.4927,0.7062,0},{1,1,0}},ZOffset=3}
E[154]={Acceleration={0,0,0},Color={{0,0.3333,0.4549,1},{1,0.3333,0.4549,1}},EmissionDirection="Bottom",Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Leaves",Orientation="FacingCameraWorldUp",Rate=3,RotSpeed={-90,90},Rotation={-1,1},Size={{0,0.4,0},{1,0.4,0}},Speed={1,5},SpreadAngle={0,0},Texture="https://assetgame.roblox.com/asset/?id=12363778948&assetName=flare_2",TimeScale=0.4,Transparency={{0,1,0},{0.0955,0,0},{0.8508,0,0},{1,0.9875,0}}}
E[155]={Acceleration={0,0,0},Color={{0,1,1,1},{0.2889,0.5608,0.6047,1},{1,0.2902,0.4431,1}},Drag=15,Lifetime={0.5,1},LockedToPart=true,Orientation="VelocityParallel",Rate=15,RotSpeed={0,0},Rotation={-80,-80},Size={{0,0,0},{1,3.4576,0}},Speed={18,18},SpreadAngle={360,360},Texture="http://www.roblox.com/asset/?id=12110213243",Transparency={{0,1,0},{0.0638,0.5557,0},{0.1641,0.4563,0},{0.5039,0.3373,0},{0.8242,0.4142,0},{0.9206,0.5211,0},{1,1,0}},ZOffset=-1}
E[156]={Acceleration={0,24,0},Color={{0,0.4824,0.5333,1},{1,0.4824,0.5333,1}},Drag=25,Lifetime={0.3,1.3},LightEmission=1,Name="AZFI20",Rate=25,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.7781,0.6742,0.1725},{1,0,0}},Speed={5.2904,100},SpreadAngle={360,360},Texture="rbxassetid://13413826512",Transparency={{0,0,0},{1,0,0}}}
E[157]={Acceleration={0,0,0},Color={{0,1,1,1},{1,0.4902,0.5412,1}},Lifetime={0.5,1},LightEmission=1,LockedToPart=true,Rate=4,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0915,1.7627,0},{0.2351,3.4576,0},{1,5.5593,0}},Speed={0.0849,0.0849},SpreadAngle={0,0},Texture="rbxassetid://13013256540",Transparency={{0,1,0},{0.0638,0.5557,0},{0.1641,0.4563,0},{0.5039,0.3373,0},{0.8242,0.4142,0},{0.9206,0.5211,0},{1,1,0}},ZOffset=-1}
E[158]={Acceleration={0,0,0},Color={{0,0.4392,0.6157,1},{1,0.4392,0.6157,1}},Lifetime={0.5,1},LightEmission=1,LockedToPart=true,Rate=4,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0915,1.4689,0},{0.2351,2.8814,0},{1,4.6328,0}},Speed={0.0708,0.0708},SpreadAngle={0,0},Texture="rbxassetid://14919880888",Transparency={{0,1,0},{0.0638,0.5557,0},{0.1641,0.4563,0},{0.5039,0.3373,0},{0.8242,0.4142,0},{0.9206,0.5211,0},{1,1,0}},ZOffset=-1}
E[159]={Acceleration={0,40,0},Color={{0,0.349,0.3922,1},{1,1,1,1}},Drag=15,Lifetime={0.2,1},LightEmission=1,Name="Specs23",Rate=50,RotSpeed={-300,300},Rotation={-360,360},Size={{0,0,0},{0.2522,0.3977,0.2677},{1,0,0}},Speed={13.385,53.539},SpreadAngle={360,360},Texture="rbxassetid://13273852131",Transparency={{0,0,0},{1,0,0}}}
E[160]={Acceleration={0,0,0},Color={{0,0.5608,0.6431,1},{1,0.5608,0.6431,1}},EmissionDirection="Front",Lifetime={0.6,0.6},LockedToPart=true,Orientation="VelocityPerpendicular",Rate=1,RotSpeed={0,0},Rotation={0,0},Size={{0,0.452,0},{0.0394,1.1299,0},{0.0686,0.904,0},{1,0.9605,0}},Speed={0.0117,0.0117},SpreadAngle={0,0},Texture="rbxassetid://118727803018114",Transparency={{0,1,0},{0.1447,0.224,0},{0.4243,0.0328,0},{0.6754,0.1639,0},{1,1,0}}}
E[161]={Acceleration={0,0,0},Color={{0,0.3686,0.4863,1},{1,0.3686,0.4863,1}},EmissionDirection="Front",Lifetime={0.6,0.6},LightEmission=-1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=1,RotSpeed={0,0},Rotation={0,0},Size={{0,1.1247,0},{0.0394,2.8117,0},{0.0686,2.2493,0},{1,2.3899,0}},Speed={0.0292,0.0292},SpreadAngle={0,0},Texture="rbxassetid://15441333797",Transparency={{0,1,0},{0.1447,0.224,0},{0.4243,0.0328,0},{0.6754,0.1639,0},{1,1,0}},ZOffset=0.1}
E[162]={Acceleration={0,0,0},Color={{0,0.5608,0.6431,1},{1,0.5608,0.6431,1}},EmissionDirection="Front",Lifetime={0.6,0.6},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=4,RotSpeed={360,360},Rotation={0,0},Size={{0,2.0904,0},{1,0,0}},Speed={0.0169,0.0169},SpreadAngle={0,0},Texture="rbxassetid://125315542080455",Transparency={{0,1,0},{0.1447,0.224,0},{0.4243,0.0328,0},{0.6754,0.1639,0},{1,1,0}}}
E[163]={Acceleration={0,0,0},Color={{0,0.4392,0.5137,1},{1,0.4392,0.5137,1}},Drag=5,EmissionDirection="Bottom",Lifetime={0.5,0.5},LightEmission=1,LockedToPart=true,Name="FLAME SHARDS 22",Rate=5,RotSpeed={0,0},Rotation={-180,180},Size={{0,2.0569,0},{0.389,4.0776,2.2584},{1,5.8968,0}},Speed={0.0001,0.0001},SpreadAngle={0,0},Texture="rbxassetid://16879789169",Transparency={{0,1,0},{0.0724,0.8087,0},{0.2094,0.6175,0},{0.4693,0.4809,0},{0.8722,0.8529,0},{1,1,0}},ZOffset=1}
E[164]={Acceleration={0,500.46,0},Color={{0,0.3882,0.502,1},{1,0.3882,0.502,1}},Drag=100,EmissionDirection="Right",Lifetime={0.2,1},LightEmission=1,Name="Sparks1",Orientation="VelocityParallel",Rate=15,RotSpeed={0,0},Rotation={90,90},Size={{0,0,0},{0.1923,0.6078,0.3103},{1,0,0}},Speed={16.987,226.49},SpreadAngle={0,360},Texture="rbxassetid://8114157061",Transparency={{0,1,0},{0.3229,1,0},{0.4036,0,0},{1,0,0}},ZOffset=-1}
E[165]={Acceleration={0,500.46,0},Color={{0,0.3882,0.502,1},{1,0.3882,0.502,1}},Drag=100,EmissionDirection="Right",Lifetime={0.2,1},LightEmission=1,Name="Sparks1",Orientation="VelocityParallel",Rate=15,RotSpeed={0,0},Rotation={90,90},Size={{0,0,0},{0.1923,0.6078,0.3103},{1,0,0}},Speed={16.987,101.92},SpreadAngle={0,360},Texture="rbxassetid://8114157061",Transparency={{0,1,0},{0.3229,1,0},{0.4036,0,0},{1,0,0}},ZOffset=-1}
E[166]={Acceleration={0,7.8597,0},Color={{0,0.6353,0.8235,1},{1,1,1,1}},Drag=9.9533,Lifetime={0.4,0.8},LockedToPart=true,Name="10",Rate=7,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.1229,0.0713},{0.1303,0.6132,0.3575},{0.3748,1.0732,0.4443},{1,1.6711,0.1677}},Speed={0.0009,0.0009},SpreadAngle={360,360},Texture="rbxassetid://16846986401",TimeScale=0.9,Transparency={{0,0,0},{1,0,0}},VelocityInheritance=0.2}
E[167]={Acceleration={0,-3,0},Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},Drag=5,EmissionDirection="Back",Lifetime={0.9,1.5},LightEmission=0.35,LockedToPart=true,Name="Vapor",Rate=9.75,RotSpeed={0,0},Rotation={-360,360},Size={{0,1,1.4},{0.1,1,1.4},{0.2,1,1.4},{0.3,1,1.4},{0.4,1,1.4},{0.5,1,1.4},{0.6,1,1.4},{0.7,1,1.4},{0.8,1,1.4},{0.9,1,1.4},{1,1,1.4}},Speed={1,2},SpreadAngle={30,120},Texture="rbxassetid://14708058425",TimeScale=0.5,Transparency={{0,1,0},{0.2881,0,0},{0.4989,0,0},{0.7257,0,0},{1,1,0}},ZOffset=-0.5}
E[168]={Acceleration={0,-1.5,0},Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},Drag=7,EmissionDirection="Bottom",Lifetime={0.75,1.5},LightEmission=-0.5,Name="Shards",Rate=4.66,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.018,0.1639,0.1639},{1,0,0}},Speed={-0.55,-0.4},SpreadAngle={255,255},Texture="rbxassetid://12844904134",TimeScale=0.5,Transparency={{0,0,0},{1,0,0}},VelocityInheritance=-3,ZOffset=0.5}
E[169]={Acceleration={0,-1,0},Color={{0,0.6078,0.7647,1},{1,0.6078,0.7647,1}},Lifetime={1,1},LightEmission=0.5,LockedToPart=true,Name="MistRed",Rate=100,RotSpeed={-15,15},Rotation={180,360},Size={{0,1,0},{1,1.3889,0}},Speed={-1,1.75},SpreadAngle={360,360},Texture="rbxassetid://13362928348",Transparency={{0,1,0},{0.5016,0.963,0},{1,1,0}}}
E[170]={Acceleration={0,0,0},Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},Drag=2,Lifetime={0.3,0.5},LightEmission=0.5,LockedToPart=true,Name="Line",Orientation="FacingCameraWorldUp",Rate=11,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.305,0.2778,0.2778},{1,0,0}},Speed={1,5},SpreadAngle={0,0},Texture="rbxassetid://12398468025",Transparency={{0,1,0},{0.2992,0,0},{1,1,0}}}
E[171]={Acceleration={0,0,0},Color={{0,0.5804,0.7843,1},{1,0.5804,0.7843,1}},EmissionDirection="Front",Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Glow",Rate=6,RotSpeed={0,0},Rotation={-360,360},Size={{0,3,1},{0.1,3,1},{0.2,3,1},{0.3,3,1},{0.4,3,1},{0.5,3,1},{0.6,3,1},{0.7,3,1},{0.8,3,1},{0.9,3,1},{1,3,1},{1,3,1}},Speed={0.002,0.002},SpreadAngle={255,255},Texture="rbxassetid://5076152048",Transparency={{0,1,0},{0.509,0.8565,0},{1,1,0}},ZOffset=2}
E[172]={Acceleration={0,0,0},Color={{0,0.6353,0.8235,1},{1,1,1,1}},Lifetime={1.6667,1.6667},LightEmission=1,LockedToPart=true,Name="ExtraDetails",Orientation="VelocityParallel",Rate=2,RotSpeed={-9.72,9.72},Rotation={-1000,1000},Size={{0,1.082,0},{1,1.082,0}},Speed={0.0035,0.0035},SpreadAngle={720,720},Texture="rbxassetid://103961591820455",Transparency={{0,0,0},{1,0,0}}}
E[173]={Acceleration={0,0,0},Color={{0,0.6353,0.8235,1},{1,1,1,1}},Drag=0.6998,Lifetime={0.5,1.25},LightEmission=1,LockedToPart=true,Name="ExtraDetails",Orientation="VelocityParallel",Rate=2,RotSpeed={-6.9984,6.9984},Rotation={-1000,1000},Size={{0,0,0.2296},{0.1,0.3848,0.2296},{0.2,0.5217,0.2296},{0.3,0.6171,0.2296},{0.4,0.6907,0.2296},{0.5,0.7501,0.2296},{0.6,0.799,0.2296},{0.7,0.8395,0.2296},{0.8,0.873,0.2296},{0.9,0.8999,0.2296},{1,0.9183,0.2296},{1,0.9183,0.2296}},Speed={0.0032,0.0032},SpreadAngle={720,720},Texture="rbxassetid://116471019596830",Transparency={{0,0,0},{0.8987,0,0},{1,1,0}}}
E[174]={Acceleration={0,0,0},Color={{0,0.6353,0.8235,1},{1,1,1,1}},EmissionDirection="Front",Lifetime={0.3,1.4},LightEmission=1,LockedToPart=true,Name="ExtraDetails",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={-10,10},Rotation={-1000,1000},Size={{0,0.0343,0},{0.1,0.9165,0},{0.2,1.0876,0},{0.3,1.1871,0},{0.4,1.2526,0},{0.5,1.2977,0},{0.6,1.3289,0},{0.7,1.3501,0},{0.8,1.3635,0},{0.9,1.3707,0},{1,1.3729,0},{1,1.3729,0}},Speed={0.0001,0.0001},SpreadAngle={-360,360},Texture="rbxassetid://15011464541",Transparency={{0,1,0},{0.1269,1,0},{0.221,0,0},{0.408,0,0},{0.5718,0,0},{0.7582,1,0},{1,1,0}}}
E[175]={Acceleration={0,7.8597,0},Color={{0,0.6353,0.8235,1},{1,1,1,1}},Drag=9.9533,Lifetime={0.5,1},LightEmission=0.4,LockedToPart=true,Name="10",Rate=7,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.1229,0.0713},{0.1303,0.6132,0.3575},{0.3748,1.0732,0.4443},{1,1.6711,0.1677}},Speed={0.0009,0.0009},SpreadAngle={360,360},Texture="rbxassetid://16846986401",TimeScale=0.9,Transparency={{0,0,0},{1,0,0}},VelocityInheritance=0.2,ZOffset=-1}
E[176]={Acceleration={0,0,0},Color={{0,0.6353,0.8235,1},{1,1,1,1}},Drag=7,Lifetime={2,2},Name="halo",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,0.8,0},{1,0.8,0}},Speed={0.03,0.03},SpreadAngle={0,0},Texture="rbxassetid://6835970470",Transparency={{0,0,0},{1,0,0}}}
E[177]={Acceleration={0,0,0},Color={{0,0.6353,0.8235,1},{1,1,1,1}},Drag=1,Lifetime={4,4},LockedToPart=true,Orientation="VelocityPerpendicular",Rate=2,RotSpeed={160,360},Rotation={0,0},Size={{0,0.9,0},{1,0.9,0}},Speed={0.001,0.001},SpreadAngle={3,3},Texture="rbxassetid://14054635072",Transparency={{0,1,0},{0.4976,0,0},{1,1,0}}}
E[178]={A0="BodyBackAttachment1",A1="End",Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},CurveSize1=-3,LightEmission=1,Name="wind2",Texture="rbxassetid://89397857690048",TextureSpeed=1.3,Transparency={{0,1,0},{0.0424,0.1937,0},{0.1982,0,0},{0.5973,0.4187,0},{0.8192,0.9312,0},{1,1,0}},Width0=0,Width1=5,ZOffset=0.1}
E[179]={A0="BodyBackAttachment1",A1="End2",Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},CurveSize1=3,LightEmission=1,Name="wind3",Texture="rbxassetid://91079445806395",TextureLength=0.5,Transparency={{0,1,0},{0.1982,0,0},{0.596,0.5063,0},{0.8005,0.9062,0},{1,1,0}},Width0=1,Width1=2,ZOffset=0.05}
E[180]={A0="BodyBackAttachment1",A1="End",Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},CurveSize1=-3,LightEmission=1,Name="wind3",Texture="rbxassetid://91079445806395",TextureLength=0.5,Transparency={{0,1,0},{0.1982,0,0},{0.596,0.5063,0},{0.8005,0.9062,0},{1,1,0}},Width0=1,Width1=2,ZOffset=0.05}
E[181]={A0="BodyBackAttachment1",A1="End2",Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},CurveSize1=3,LightEmission=1,Name="wind2",Texture="rbxassetid://89397857690048",TextureSpeed=1.3,Transparency={{0,1,0},{0.0424,0.1937,0},{0.1982,0,0},{0.5973,0.4187,0},{0.8192,0.9312,0},{1,1,0}},Width0=0,Width1=5,ZOffset=0.1}
E[182]={A0="BodyBackAttachment1",A1="End2",Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},CurveSize1=3,LightEmission=1,Name="wind1",Texture="rbxassetid://85970489467893",TextureSpeed=1.5,Transparency={{0,1,0},{0.1982,0,0},{0.596,0.5063,0},{0.8005,0.9062,0},{1,1,0}},Width0=2,Width1=3.5,ZOffset=0.1}
E[183]={A0="BodyBackAttachment1",A1="End",Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},CurveSize1=-3,LightEmission=1,Name="wind1",Texture="rbxassetid://85970489467893",TextureSpeed=1.5,Transparency={{0,1,0},{0.1982,0,0},{0.596,0.5063,0},{0.8005,0.9062,0},{1,1,0}},Width0=2,Width1=3.5,ZOffset=0.1}
E[184]={Acceleration={0,0,0},Color={{0,0.6353,0.8235,1},{1,0.6353,0.8235,1}},Lifetime={3,3},LightEmission=1,LockedToPart=true,Name="Energy",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={300,300},Rotation={-360,360},Size={{0,5,0},{1,0,0}},Speed={0.001,0.001},SpreadAngle={35,35},Texture="http://www.roblox.com/asset/?id=7387058218",Transparency={{0,1,0},{0.2,0,0},{0.7997,0,0},{1,1,0}}}
E[185]={Acceleration={0,0,0},Color={{0,1,0.7059,0.7059},{0.4689,1,0.3216,0.3216},{1,1,0.7059,0.7059}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Smallest stars",Rate=55,RotSpeed={0,0},Rotation={0,360},Shape="Sphere",Size={{0,0.0632,0},{0.5,0.1875,0.1875},{1,0.3125,0}},Speed={0.1,0.1},SpreadAngle={360,360},Texture="rbxassetid://9563725311",Transparency={{0,1,0},{0.5193,0,0},{1,1,0}},ZOffset=1}
E[186]={Acceleration={0,0,0},Color={{0,1,0.4353,0.4431},{1,1,0.4353,0.4431}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Orientation="VelocityParallel",Rate=100,RotSpeed={0,0},Rotation={90,90},Shape="Sphere",Size={{0,0.9375,0.9375},{1,0,0}},Speed={10,10},SpreadAngle={0,0},Texture="rbxassetid://16310640308",Transparency={{0,1,0},{0.1146,0.2125,0},{0.2914,0,0},{0.4396,1,0},{0.5031,1,0},{0.7073,1,0},{1,1,0}}}
E[187]={Acceleration={0,0,0},Color={{0,1,0.3569,0.3333},{1,1,0.3569,0.3333}},Lifetime={0.5,0.5},LightEmission=1,LockedToPart=true,Name="e",Orientation="VelocityParallel",Rate=100,RotSpeed={0,0},Rotation={90,90},Size={{0,0.5,0},{1,0,0}},Speed={15,15},SpreadAngle={360,360},Texture="rbxassetid://7216849215",Transparency={{0,1,0},{0.4956,0.7937,0},{0.7858,1,0},{1,1,0}}}
E[188]={Acceleration={0,0,0},Color={{0,1,0.2588,0.2588},{1,1,0.2588,0.2588}},Lifetime={0.5,1},LightEmission=1,LockedToPart=true,Rate=0.5,RotSpeed={0,0},Rotation={0,360},Size={{0,4,0},{1,4,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=12800312594",Transparency={{0,1,0},{0.4907,0.3313,0},{1,1,0}},ZOffset=1}
E[189]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.5,1},LockedToPart=true,Rate=4,RotSpeed={0,0},Rotation={0,360},Size={{0,2,0},{1,2,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=12800312594",Transparency={{0,1,0},{0.4969,0.5938,0},{1,1,0}},ZOffset=1}
E[190]={Acceleration={0,0,0},Color={{0,1,0.2588,0.2588},{1,1,0.2588,0.2588}},Lifetime={0.5,1},LightEmission=1,LockedToPart=true,Rate=4,RotSpeed={0,0},Rotation={0,360},Size={{0,2,0},{1,2,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=12800312594",Transparency={{0,1,0},{0.4907,0.3313,0},{1,1,0}},ZOffset=1}
E[191]={Acceleration={0,0,0},Color={{0,1,0.4667,0.4667},{1,1,0.4667,0.4667}},Drag=1,Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="e",Rate=50,RotSpeed={0,0},Rotation={0,360},Shape="Sphere",Size={{0,0,0},{0.4996,0.1875,0.1875},{1,0,0}},Speed={1,1},SpreadAngle={360,360},Texture="rbxassetid://9563725311",Transparency={{0,1,0},{0.5193,0,0},{1,1,0}},ZOffset=1}
E[192]={Acceleration={0,0,0},Color={{0,1,0.3569,0.3333},{1,1,0.3569,0.3333}},Lifetime={0.8,0.8},LightEmission=1,LockedToPart=true,Name="slmall",Orientation="VelocityParallel",Rate=100,RotSpeed={0,0},Rotation={90,90},Size={{0,0.375,0},{1,0,0}},Speed={15,15},SpreadAngle={30,30},Texture="https://assetgame.roblox.com/asset/?id=12363816837&assetName=lines_8",Transparency={{0,1,0},{0.4956,0.7937,0},{0.7858,1,0},{1,1,0}}}
E[193]={Acceleration={0,0,0},Color={{0,1,0.3569,0.3333},{1,1,0.3569,0.3333}},Lifetime={1.3,1.3},LightEmission=1,LockedToPart=true,Name="e",Orientation="VelocityParallel",Rate=100,RotSpeed={0,0},Rotation={90,90},Size={{0,0.2,0},{1,0,0}},Speed={15,15},SpreadAngle={50,50},Texture="rbxassetid://7216849215",Transparency={{0,1,0},{0.4956,0.7937,0},{0.7858,1,0},{1,1,0}}}
E[194]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.8,0.8},LightInfluence=1,LockedToPart=true,Name="dark",Orientation="VelocityParallel",Rate=25,RotSpeed={0,0},Rotation={90,90},Size={{0,1,0},{1,0,0}},Speed={15,15},SpreadAngle={30,30},Texture="https://assetgame.roblox.com/asset/?id=12363816837&assetName=lines_8",Transparency={{0,1,0},{0.4956,0.7937,0},{0.7858,1,0},{1,1,0}}}
E[195]={Acceleration={0,0,0},Color={{0,0.3725,0,0.0078},{0.4266,0.4863,0.1059,0.1137},{1,1,0.3294,0.3412}},Lifetime={1,2},LightEmission=1,Name="Runes",RotSpeed={0,0},Rotation={0,360},Size={{0,0.1,0},{1,0.1,0}},Speed={5,5},SpreadAngle={30,30},Texture="rbxassetid://11726473936",Transparency={{0,1,0},{0.5006,0,0},{1,1,0}}}
E[196]={Acceleration={0,0,0},Color={{0,1,0.2392,0.2392},{1,1,0.2392,0.2392}},Lifetime={0.8,0.8},LightEmission=1,LockedToPart=true,Name="large gang",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={300,300},Rotation={0,360},Size={{0,5.1875,0},{1,7,0}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://16310651343",Transparency={{0,1,0},{0.4996,0.6812,0.1686},{1,1,0}}}
E[197]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.8,0.8},LockedToPart=true,Name="large gang",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={300,300},Rotation={0,360},Size={{0,0,0},{1,7,0}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://16310651343",Transparency={{0,1,0},{0.4996,0.2312,0.2312},{0.792,0.8188,0},{1,1,0}}}
E[198]={Acceleration={0,0,0},Color={{0,1,0.0118,0.0118},{1,1,1,1}},Lifetime={0.8,0.8},LockedToPart=true,Name="large gang",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={300,300},Rotation={0,360},Size={{0,10,0},{1,10,0}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://16310651343",Transparency={{0,1,0},{0.4483,0.9375,0},{0.7933,0.9688,0},{1,1,0}}}
E[199]={Acceleration={0,0,0},Color={{0,0.9569,0.7765,0.7765},{0.2266,0.9569,0.7765,0.7765},{0.5173,0.9569,0.1647,0.1647},{0.7976,0.9569,0.7765,0.7765},{1,0.9569,0.7765,0.7765}},Lifetime={1,1},Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,3.5,0},{1,10,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=13712002536",Transparency={{0,1,0},{0.5012,0.5063,0.1937},{1,1,0}}}
E[200]={Acceleration={0,0,0},Color={{0,0.6863,0.2902,0.2902},{1,0.6863,0.2902,0.2902}},Lifetime={5,10},LockedToPart=true,RotSpeed={0,0},Rotation={0,360},Size={{0,6.4596,0},{1,3.4783,0}},Speed={1,1},SpreadAngle={180,180},Texture="rbxassetid://12656840930",Transparency={{0,1,0},{0.4996,0.925,0},{1,1,0}},ZOffset=-3}
E[201]={Acceleration={0,0,0},Color={{0,1,0.1529,0.1686},{1,1,0.1529,0.1686}},Enabled=false,Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="e",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={360,360},Rotation={0,360},Size={{0,10,0},{1,10,0}},Speed={0.5,0.5},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=6250126210",Transparency={{0,1,0},{0.2229,0.8062,0},{0.5031,0.7375,0},{0.6961,0.8438,0},{1,1,0}}}
E[202]={Acceleration={0,0,0},Color={{0,0.1137,0.0275,0.0275},{1,0.1137,0.0275,0.0275}},Lifetime={0.5,0.5},LightEmission=0.5,LockedToPart=true,Name="e",Orientation="VelocityPerpendicular",RotSpeed={0,0},Rotation={0,360},Size={{0,7.75,0},{1,10,0}},Speed={1,1},SpreadAngle={0,0},Texture="rbxassetid://10372847108",Transparency={{0,1,0},{0.2267,0.475,0},{0.4981,0.4688,0},{0.6961,0.8438,0},{1,1,0}},ZOffset=0.2}
E[203]={Acceleration={0,0.3,0},Color={{0,0.6157,0.6157,0.6157},{1,0.749,0.1373,0.1373}},Drag=2,Lifetime={3,3},LightEmission=0.6,LockedToPart=true,Name="Arcs",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-650,500},Size={{0,0,0},{0.4727,3,0},{1,10,0}},Speed={0.23,0.23},SpreadAngle={0,0},Texture="rbxassetid://10372847108",Transparency={{0,1,0},{0.3989,0.25,0},{0.6003,0.275,0},{1,1,0}}}
E[204]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},EmissionDirection="Back",Lifetime={1,1},LightEmission=0.01,LightInfluence=1,LockedToPart=true,Name="Black",Orientation="VelocityPerpendicular",Rate=44,RotSpeed={0,0},Rotation={-360,360},Size={{0,6.75,0},{1,10,0}},Speed={0.01,0.01},SpreadAngle={0.1,0.1},Texture="rbxassetid://867619398",Transparency={{0,1,0},{0.4801,0.7625,0},{1,1,0}}}
E[205]={Acceleration={0,0,0},Color={{0,0.6,1,0},{0.3385,0.5766,0.9623,0.0501},{1,0.1333,0.2471,1}},EmissionDirection="Back",Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="1",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,10,0}},Speed={0.01,0.01},SpreadAngle={0.001,0.001},Texture="https://assetgame.roblox.com/asset/?id=11037291253&assetName=Circle27",Transparency={{0,1,0},{0.5046,0.8875,0},{1,1,0}},ZOffset=0.001}
E[206]={Acceleration={0,0,0},Color={{0,0.6,1,0},{0.3385,0.5766,0.9623,0.0501},{1,0.1333,0.2471,1}},EmissionDirection="Back",Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="1",Orientation="VelocityPerpendicular",Rate=50,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,15.682,0}},Speed={0.01,0.01},SpreadAngle={0.01,0.01},Texture="rbxassetid://10428805046",Transparency={{0,1,0},{0.494,0.95,0},{1,1,0}},ZOffset=0.003}
E[207]={Acceleration={0,0,0},Color={{0,0.102,1,0},{1,0.102,1,0}},EmissionDirection="Back",Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Face",Rate=44,RotSpeed={0,0},Rotation={0,0},Size={{0,4.875,0},{1,5.4375,0}},Speed={0.01,0.01},SpreadAngle={0.1,0.1},Texture="http://www.roblox.com/asset/?id=133972677783011",TimeScale=0.6,Transparency={{0,1,0},{0.4688,0.7375,0},{1,1,0}},ZOffset=-3.5}
E[208]={Acceleration={0,0,0},Color={{0,0.102,1,0},{1,0.102,1,0}},EmissionDirection="Back",Lifetime={1,1},LockedToPart=true,Name="Black",Rate=44,RotSpeed={0,0},Rotation={0,0},Size={{0,5.875,0},{1,8,0}},Speed={0.01,0.01},SpreadAngle={0.1,0.1},Texture="http://www.roblox.com/asset/?id=133972677783011",TimeScale=0.6,Transparency={{0,1,0},{0.4721,0.8062,0},{1,1,0}},ZOffset=-4}
E[209]={Acceleration={0,1,0},Color={{0,0.4039,0.7412,1},{1,0.4039,0.7412,1}},Drag=1,Lifetime={1.5,2.4},LightEmission=1,LockedToPart=true,Name="fog",RotSpeed={0,0},Rotation={-360,360},Size={{0,3,0},{1,3,0}},Speed={1,1},SpreadAngle={30,30},Texture="rbxassetid://11381560992",TimeScale=0.7,Transparency={{0,1,0},{0.5239,0.7125,0},{1,1,0}}}
E[210]={Acceleration={0,1,0},Color={{0,0,0,0},{1,0,0,0}},Drag=1,Lifetime={1.5,2.4},LockedToPart=true,Name="fogbacl",RotSpeed={0,0},Rotation={-360,360},Size={{0,4,0},{1,4,0}},Speed={1,1},SpreadAngle={30,30},Texture="rbxassetid://11381560992",TimeScale=0.7,Transparency={{0,1,0},{0.4987,0.2625,0},{1,1,0}},ZOffset=-5}
E[211]={Acceleration={0,0,0},Color={{0,0,0.2353,1},{0.6373,0.6086,0.8983,0.133},{1,0.702,1,0}},Drag=1,Lifetime={1,1},LightEmission=1,LockedToPart=true,Rate=10,RotSpeed={-10,10},Rotation={0,0},Size={{0,4,0},{1,4,0}},Speed={0,0},SpreadAngle={360,360},Texture="rbxassetid://15657357309",Transparency={{0,1,0},{0.5007,0.45,0},{1,1,0}}}
E[212]={Acceleration={0,0,0},Color={{0,0.3176,1,0},{1,0.3176,1,0}},Drag=1,Lifetime={1,1},LightEmission=1,Name="Fire",RotSpeed={0,0},Rotation={-360,360},Size={{0,1,0},{1,1,0}},Speed={0,0},SpreadAngle={-360,360},Texture="rbxassetid://11517935503",Transparency={{0,1,0},{0.4768,0.7563,0},{1,1,0}},ZOffset=1}
E[213]={Acceleration={0,0,0},Color={{0,1,0.1333,0.1333},{1,1,0.1333,0.1333}},Drag=55,EmissionDirection="Front",Lifetime={0.1,0.15},LightEmission=-1,LockedToPart=true,Name="6",Orientation="FacingCameraWorldUp",Rate=25,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.21,1.2031,0},{0.48,0,0},{0.67,0.3165,0},{1,0,0}},Speed={10.986,21.972},SpreadAngle={260,260},Texture="rbxassetid://93312079157280",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[214]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=55,EmissionDirection="Front",Lifetime={0.1,0.15},LightEmission=-1,LockedToPart=true,Name="6",Orientation="FacingCameraWorldUp",Rate=25,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.21,1.4437,0},{0.48,0,0},{0.67,0.3798,0},{1,0,0}},Speed={13.183,26.366},SpreadAngle={260,260},Texture="rbxassetid://93312079157280",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[215]={Acceleration={0,8,0},Color={{0,1,0.4549,0.2392},{1,1,0.4549,0.2392}},Drag=5,EmissionDirection="Front",Lifetime={0.5,1},LightEmission=1,Name="FLAME SHARDS 22",Rate=5,RotSpeed={0,0},Rotation={-180,180},Size={{0,2.0259,0},{0.389,4.0162,2.2243},{1,5.808,0}},Speed={0.0011,0.0011},SpreadAngle={360,360},Texture="rbxassetid://16879789169",Transparency={{0,1,0},{0.104,0.9147,0},{0.2331,0.6755,0},{0.6003,0.3717,0},{0.8722,0.8529,0},{1,1,0}},ZOffset=2}
E[216]={Acceleration={0,0,0},Color={{0,1,0.7765,0.6196},{0.0986,1,0.5885,0.3513},{0.2128,1,0.3524,0.1578},{0.3893,1,0.031,0.0139},{1,1,0,0}},Lifetime={1,3},LockedToPart=true,Name="Circle",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,0.8948,0},{0.2,1.3756,0},{0.3,1.7731,0},{0.4,2.1177,0},{0.5,2.4195,0},{0.6,2.6816,0},{0.7,2.9031,0},{0.8,3.0793,0},{0.9,3.2004,0},{1,3.2478,0},{1,3.2478,0}},Speed={0.0036,0.0036},SpreadAngle={5,5},Texture="rbxassetid://14687560696",Transparency={{0,1,0},{0.1721,0.1749,0},{0.3443,0.0656,0},{0.6382,0.2459,0},{1,1,0}}}
E[217]={Acceleration={0,0,0},Color={{0,1,0.7765,0.6196},{0.0986,1,0.5885,0.3513},{0.519,1,0.3524,0.1578},{1,1,0,0}},Lifetime={0.5,1},LightEmission=-2,LockedToPart=true,Name="Circle",Orientation="VelocityPerpendicular",Rate=7,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,0.6872,0},{0.2,1.0565,0},{0.3,1.3617,0},{0.4,1.6264,0},{0.5,1.8582,0},{0.6,2.0595,0},{0.7,2.2296,0},{0.8,2.3649,0},{0.9,2.4579,0},{1,2.4943,0},{1,2.4943,0}},Speed={0.0028,0.0028},SpreadAngle={5,5},Texture="rbxassetid://115257157082446",Transparency={{0,1,0},{0.1721,0.1749,0},{0.3443,0.0656,0},{0.6382,0.2459,0},{1,1,0}}}
E[218]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={1,3},LightEmission=1,LockedToPart=true,Name="Circle",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.1,1.3981,0},{0.2,2.1494,0},{0.3,2.7705,0},{0.4,3.3089,0},{0.5,3.7804,0},{0.6,4.19,0},{0.7,4.5361,0},{0.8,4.8113,0},{0.9,5.0006,0},{1,5.0746,0},{1,5.0746,0}},Speed={0.0057,0.0057},SpreadAngle={5,5},Texture="rbxassetid://14687560696",Transparency={{0,0.4799,0},{1,1,0}}}
E[219]={Acceleration={0,8.2454,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.5,1},Rate=10,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0915,1.3798,0},{0.2351,2.7065,0},{1,4.3516,0}},Speed={0.0665,0.0665},SpreadAngle={0,0},Texture="rbxassetid://13013256540",Transparency={{0,1,0},{0.0296,0.3825,0},{0.1195,0.1475,0},{0.4846,0,0},{0.7708,0.2514,0},{0.9068,0.5738,0},{1,1,0}}}
E[220]={Acceleration={0,10.567,0},Color={{0,1,1,1},{1,1,1,1}},Drag=6,Lifetime={0.2,1.01},Name="1_Textured_[64 Frames]",Orientation="FacingCameraWorldUp",Rate=10,RotSpeed={0,0},Rotation={-180,180},Size={{0,3.6985,0},{1,3.6985,0}},Speed={13.209,13.209},SpreadAngle={360,360},Texture="rbxassetid://117243679200566",Transparency={{0,0,0},{0.7865,0,0},{1,1,0}},ZOffset=1}
E[221]={Acceleration={0,0,0},Color={{0,1,0.1333,0.1333},{1,1,0.1333,0.1333}},Drag=55,EmissionDirection="Front",Lifetime={0.1,0.15},LightEmission=-1,LockedToPart=true,Name="6",Orientation="FacingCameraWorldUp",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.21,1.2031,0},{0.48,0,0},{0.67,0.3165,0},{1,0,0}},Speed={10.986,21.972},SpreadAngle={260,260},Texture="rbxassetid://93312079157280",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[222]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=55,EmissionDirection="Front",Lifetime={0.1,0.15},LightEmission=-1,LockedToPart=true,Name="6",Orientation="FacingCameraWorldUp",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.21,1.4437,0},{0.48,0,0},{0.67,0.3798,0},{1,0,0}},Speed={13.183,26.366},SpreadAngle={260,260},Texture="rbxassetid://93312079157280",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[223]={Acceleration={0,53.284,0},Color={{0,0,0,0},{1,0,0,0}},Drag=15,EmissionDirection="Bottom",Lifetime={0.2,0.5},Name="Partic88leE3mitter",Rate=6,RotSpeed={0,0},Rotation={-180,-180},Size={{0,0,0},{0.0991,0.8358,0},{0.3037,1.1642,0},{0.709,0.5922,0},{1,0,0}},Speed={13.209,52.836},SpreadAngle={360,360},Texture="rbxassetid://17006081258",Transparency={{0,0,0},{1,0,0}}}
E[224]={Acceleration={0,5.726,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.1,0.8},Rate=10,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0915,0.9582,0},{0.2351,1.8795,0},{1,3.0219,0}},Speed={0.0462,0.0462},SpreadAngle={0,0},Texture="rbxassetid://13013256540",Transparency={{0,1,0},{0.0296,0.3825,0},{0.1195,0.1475,0},{0.4846,0,0},{0.7708,0.2514,0},{0.9068,0.5738,0},{1,1,0}}}
E[225]={Acceleration={0,18.56,0},Color={{0,1,0.7765,0.6196},{0.2145,1,0.5885,0.3513},{0.609,1,0.3524,0.1578},{1,1,0,0}},Lifetime={0.1,0.5},LightEmission=-3,Rate=10,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0915,0.6654,0},{0.2351,1.3052,0},{1,2.0986,0}},Speed={0.0321,0.0321},SpreadAngle={0,0},Texture="rbxassetid://15333825012",Transparency={{0,1,0},{0.0296,0.3825,0},{0.1195,0.1475,0},{0.4846,0,0},{0.7708,0.2514,0},{0.9068,0.5738,0},{1,1,0}},ZOffset=0.7}
E[226]={Acceleration={0,37.749,0},Color={{0,1,0.6863,0.4314},{0.4533,1,0.3524,0.1578},{1,1,0,0}},Drag=7,Lifetime={0.1,0.5},Orientation="FacingCameraWorldUp",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.0915,0.4259,0},{0.2351,0.8353,0},{1,1.3431,0}},Speed={0.0204,9.4372},SpreadAngle={360,360},Texture="http://www.roblox.com/asset/?id=12110213243",Transparency={{0,1,0},{0.0638,0.5557,0},{0.1641,0.4563,0},{0.5039,0.3373,0},{0.8242,0.4142,0},{0.9206,0.5211,0},{1,1,0}},ZOffset=1}
E[227]={Acceleration={0,10,0},Color={{0,1,0.4549,0.2392},{1,1,0.4549,0.2392}},Drag=5,EmissionDirection="Front",Lifetime={0.5,1},LightEmission=1,Name="FLAME SHARDS 22",Rate=5,RotSpeed={0,0},Rotation={-180,180},Size={{0,2.5323,0},{0.389,5.0202,2.7804},{1,7.26,0}},Speed={0.0014,0.0014},SpreadAngle={360,360},Texture="rbxassetid://16879789169",Transparency={{0,1,0},{0.104,0.9147,0},{0.2331,0.6755,0},{0.6003,0.3717,0},{0.8722,0.8529,0},{1,1,0}},ZOffset=2}
E[228]={Acceleration={0,0,0},Color={{0,1,0.7765,0.6196},{0.2145,1,0.5885,0.3513},{0.609,1,0.3524,0.1578},{1,1,0,0}},Lifetime={0.1,0.5},LightEmission=-5,Rate=10,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0915,0.5323,0},{0.2351,1.0442,0},{1,1.6789,0}},Speed={0.0256,0.0256},SpreadAngle={0,0},Texture="rbxassetid://13013256540",Transparency={{0,1,0},{0.0296,0.3825,0},{0.1195,0.1475,0},{0.4846,0,0},{0.7708,0.2514,0},{0.9068,0.5738,0},{1,1,0}},ZOffset=1}
E[229]={Acceleration={0,18.56,0},Color={{0,1,0.7765,0.6196},{0.2145,1,0.5885,0.3513},{0.609,1,0.3524,0.1578},{1,1,0,0}},Lifetime={0.1,0.5},LightEmission=-1,Rate=10,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0915,0.6654,0},{0.2351,1.3052,0},{1,2.0986,0}},Speed={0.0321,0.0321},SpreadAngle={0,0},Texture="rbxassetid://13013256540",Transparency={{0,1,0},{0.0296,0.3825,0},{0.1195,0.1475,0},{0.4846,0,0},{0.7708,0.2514,0},{0.9068,0.5738,0},{1,1,0}},ZOffset=0.8}
E[230]={Acceleration={0,10,0},Color={{0,0.7725,0.3804,1},{1,0.7725,0.3804,1}},Drag=5,Lifetime={0.5,0.8},LightEmission=1,Name="Aura",Rate=40,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0.5},{0.1,0.4967,0.5},{0.2,0.9334,0.5},{0.3,1.3129,0.5},{0.4,1.6375,0.5},{0.5,1.909,0.5},{0.6,2.1287,0.5},{0.7,2.2975,0.5},{0.8,2.4155,0.5},{0.9,2.4824,0.5},{1,2.5,0.5},{1,2.5,0.5}},Speed={10,20},SpreadAngle={360,360},Texture="rbxassetid://11625382921",Transparency={{0,1,0},{0.5,0.6,0},{1,1,0}},ZOffset=0.15}
E[231]={Acceleration={0,15,0},Color={{0,0.7725,0.3804,1},{1,0.7725,0.3804,1}},Drag=8,Lifetime={0.5,0.8},LightEmission=1,Name="Music",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5,0.5,0.1},{1,0,0}},Speed={15,30},SpreadAngle={360,360},Texture="rbxassetid://6337277439",Transparency={{0,0,0},{1,0,0}},ZOffset=0.3}
E[232]={Acceleration={0,15,0},Color={{0,0.7725,0.3804,1},{1,0.7725,0.3804,1}},Drag=8,Lifetime={0.5,0.8},LightEmission=1,Name="Music",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5,0.5,0.1},{1,0,0}},Speed={15,30},SpreadAngle={360,360},Texture="rbxassetid://6337281108",Transparency={{0,0,0},{1,0,0}},ZOffset=0.3}
E[233]={Acceleration={0,0,0},Color={{0,0.6275,0.298,1},{1,0.6275,0.298,1}},Lifetime={0.3,0.3},RotSpeed={0,0},Rotation={0,0},Size={{0,0,0.5},{0.1,1.334,0.5},{0.2,2.5906,0.5},{0.3,3.7593,0.5},{0.4,4.8272,0.5},{0.5,5.7782,0.5},{0.6,6.5921,0.5},{0.7,7.244,0.5},{0.8,7.7046,0.5},{0.9,7.9492,0.5},{1,8,0.5},{1,8,0.5}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://867619398",Transparency={{0,1,0},{0.4993,0.7875,0},{1,1,0}}}
E[234]={Acceleration={0,15,0},Color={{0,0.7725,0.3804,1},{1,0.7725,0.3804,1}},Drag=8,Lifetime={0.5,0.8},LightEmission=1,Name="Music",Rate=25,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5,0.15,0.05},{1,0,0}},Speed={20,40},SpreadAngle={360,360},Texture="rbxassetid://12502982887",Transparency={{0,0,0},{1,0,0}},ZOffset=0.3}
E[235]={Acceleration={0,0,0},Color={{0,0.5686,0.9059,0.4431},{1,0.5686,0.9059,0.4431}},Lifetime={1.5,2},LightEmission=1,LockedToPart=true,Name="Floor",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={-30,30},Rotation={-360,360},Size={{0,2.351,0.6954},{1,3.8411,0.6623}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://17022434176",Transparency={{0,1,0},{0.5,0.2,0.1},{1,1,0}},ZOffset=0.1}
E[236]={Acceleration={0,0,0},Color={{0,0.3922,0.6196,0.302},{1,0.3922,0.6196,0.302}},Lifetime={1.5,2},LightEmission=1,LockedToPart=true,Name="Floor",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={-30,30},Rotation={-360,360},Size={{0,1.6887,0.5629},{1,3.1457,0.3311}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://17022448816",Transparency={{0,1,0},{0.5,0.2,0.1},{1,1,0}},ZOffset=0.05}
E[237]={Acceleration={0,0,0},Color={{0,0.5686,0.9059,0.4431},{1,0.5686,0.9059,0.4431}},Lifetime={1.5,2},LightEmission=1,LockedToPart=true,Name="Floor",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={-30,30},Rotation={-360,360},Size={{0,1.9205,0.6954},{1,3.1457,0.6623}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://17022434176",Transparency={{0,1,0},{0.5,0.2,0.1},{1,1,0}},ZOffset=0.07}
E[238]={Acceleration={0,0,0},Color={{0,0.8078,0.4706,1},{1,0.8078,0.4706,1}},Lifetime={1.2,1.5},LockedToPart=true,Rate=4,RotSpeed={0,0},Rotation={-5,5},Size={{0,0.2,0},{1,0.2,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://17022560550",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=0.4}
E[239]={Acceleration={0,1.5,0},Color={{0,0.5765,1,0.5098},{1,0.5765,1,0.5098}},Drag=2,Lifetime={2.5,6},LightEmission=1,LockedToPart=true,Rate=8,RotSpeed={0,0},Rotation={-90,-90},Shape="Disc",Size={{0,0,0},{0.2,0.08,0.04},{1,0.12,0.08}},Speed={1,2.5},SpreadAngle={30,30},Texture="rbxassetid://17022657612",Transparency={{0,1,0},{0.25,0.3,0.1},{1,1,0}},ZOffset=0.2}
E[240]={Acceleration={0,0,0},Color={{0,0.4235,0.7255,0.9765},{1,0.4235,0.7255,0.9765}},Lifetime={0.5,1},LightEmission=1,Rate=4,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0915,1.4689,0},{0.2351,2.8814,0},{1,4.6328,0}},Speed={0.0708,0.0708},SpreadAngle={0,0},Texture="rbxassetid://14919880888",Transparency={{0,1,0},{0.0638,0.5557,0},{0.1641,0.4563,0},{0.5039,0.3373,0},{0.8268,0.6437,0},{1,1,0}},ZOffset=-2}
E[241]={Acceleration={0,-4.9766,0},Color={{0,0.5137,0.9333,0.9373},{0.5623,0.4235,0.7255,0.9765},{1,0.2902,0.549,0.9686}},Drag=3,Lifetime={1,2.4},Name="IceEmitter",Rate=15,RotSpeed={-130,140},Rotation={-180,165},Shape="Sphere",Size={{0,0.4497,0.1499},{1,0.4872,0.2248}},Speed={4.9766,9.9533},SpreadAngle={40,40},Texture="rbxassetid://16879659749",Transparency={{0,1,0},{0.1687,0.1257,0},{0.5184,0,0},{0.8896,0.0807,0},{1,1,0}},ZOffset=-1}
E[242]={Acceleration={0,-2.88,0},Color={{0,0.5137,0.9333,0.9373},{0.5623,0.4235,0.7255,0.9765},{1,0.2902,0.549,0.9686}},Drag=3,Lifetime={1,2.4},Name="IceEmitter",Rate=15,RotSpeed={-130,140},Rotation={-180,165},Shape="Sphere",Size={{0,0.2602,0.0867},{1,0.2819,0.1301}},Speed={2.88,5.76},SpreadAngle={40,40},Texture="rbxassetid://18671876469",Transparency={{0,1,0},{0.1687,0.1257,0},{0.5184,0,0},{0.8896,0.0807,0},{1,1,0}},ZOffset=-1}
E[243]={Acceleration={0,6.912,0},Color={{0,0.5137,0.9333,0.9373},{0.5623,0.4235,0.7255,0.9765},{1,0.2902,0.549,0.9686}},Drag=6,EmissionDirection="Front",Lifetime={0.5,1.2},Name="StarEmitter",Rate=15,RotSpeed={-360,360},Rotation={-180,180},Size={{0,0.1301,0.052},{1,0.1561,0.1561}},Speed={5.184,13.824},SpreadAngle={180,180},Texture="rbxassetid://12872162107",Transparency={{0,1,0},{0.0399,0,0},{0.4539,0.05,0},{0.7708,0.2812,0},{1,1,0}}}
E[244]={Acceleration={0,0,0},Color={{0,0.5137,0.9333,0.9373},{0.4516,0.4235,0.7255,0.9765},{1,0.4235,0.7255,0.9765}},Lifetime={1,2},Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-180,180},Size={{0,1.0192,0},{0.2821,1.9478,0},{1,3.6239,0}},Speed={0.0052,0.0052},SpreadAngle={0,0},Texture="rbxassetid://76951334461630",TimeScale=0.6,Transparency={{0,0,0},{0.3553,0.0875,0},{0.5154,0.2688,0},{1,1,0}}}
E[245]={Acceleration={0,0,0},Color={{0,0.5137,0.9333,0.9373},{0.4516,0.4235,0.7255,0.9765},{1,0.4235,0.7255,0.9765}},Lifetime={1,2},Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-180,180},Size={{0,1.5288,0},{0.2821,2.9218,0},{1,5.4358,0}},Speed={0.0078,0.0078},SpreadAngle={0,0},Texture="rbxassetid://76951334461630",TimeScale=0.6,Transparency={{0,0,0},{0.3553,0.0875,0},{0.5154,0.2688,0},{1,1,0}}}
E[246]={Acceleration={0,6,0},Color={{0,0.9992,0.9685,0.9743},{1,0.9992,0.9685,0.9743}},Lifetime={0.4,0.6},Name="green",Rate=59,RotSpeed={-100,100},Rotation={-360,360},Size={{0,0.875,0.875},{1,0,0}},Speed={2.4,2.4},SpreadAngle={90,-90},Texture="http://www.roblox.com/asset/?id=10249842540",TimeScale=0.5,Transparency={{0,1,0},{0.2981,0,0},{0.6986,0,0},{1,1,0}},VelocityInheritance=-0.25,ZOffset=-1}
E[247]={Acceleration={0,6,0},Color={{0,0.9992,0.9685,0.9743},{1,0.9992,0.9685,0.9743}},Lifetime={0.4,0.6},Name="DarkAura",Rate=59,RotSpeed={-100,100},Rotation={-360,360},Size={{0,0.875,0.875},{1,0,0}},Speed={2.4,2.4},SpreadAngle={90,-90},Texture="http://www.roblox.com/asset/?id=10249842540",TimeScale=0.5,Transparency={{0,1,0},{0.2981,0,0},{0.6986,0,0},{1,1,0}},VelocityInheritance=-0.25,ZOffset=-1}
E[248]={Acceleration={0,30,0},Color={{0,0.3333,1,0},{1,0.3333,1,0}},Lifetime={0.4,0.4},LightEmission=1,Name="lesser aura",RotSpeed={0,0},Rotation={-30,30},Size={{0,0,0},{0.4514,4.875,0},{1,10,0}},Speed={-5,-5},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=7451746284",TimeScale=0.5,Transparency={{0,0.975,0},{1,1,0}},ZOffset=2}
E[249]={Acceleration={0,0,0},Color={{0,0.1827,1,0.1402},{1,0.1827,1,0.1402}},Drag=9,Lifetime={0.45,0.45},LightEmission=1,Name="StandAura",Rate=1000,RotSpeed={0,0},Rotation={0,0},Size={{0,0.023,0.023},{0.4994,0.0662,0.0115},{1,0,0}},Speed={20,20},SpreadAngle={360,360},Texture="http://www.roblox.com/asset/?id=7451822955",TimeScale=0.3,Transparency={{0,1,0},{0.1408,0.35,0},{0.3208,0.0688,0},{0.4908,0.025,0},{0.6708,0.0938,0},{0.9183,0.325,0},{1,1,0}},ZOffset=-1}
E[250]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={1,1},LightEmission=0.65,LightInfluence=1,LockedToPart=true,Name="Star",Orientation="VelocityPerpendicular",Rate=44,RotSpeed={360,360},Rotation={0,0},Size={{0,6.1875,0},{0.443,8.6875,0},{1,10,0}},Speed={0.01,0.01},SpreadAngle={0.1,0.1},Texture="rbxassetid://867619398",TimeScale=0.6,Transparency={{0,0.7937,0},{1,1,0}}}
E[251]={Acceleration={0,0,0},Color={{0,1,0.3608,0.5216},{1,1,0.3608,0.5216}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="2",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={10,10},Rotation={-360,360},Size={{0,5.9375,0},{0.4085,8.5,0},{1,10,0}},Speed={0.001,0.001},SpreadAngle={0.1,0.1},Texture="rbxassetid://12169768457",TimeScale=0.5,Transparency={{0,1,0},{0.5066,0.4187,0},{1,1,0}},ZOffset=0.001}
E[252]={Acceleration={0,0,0},Color={{0,0.8549,0.2627,0.4314},{1,0.8549,0.2627,0.4314}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Flip",Orientation="VelocityPerpendicular",RotSpeed={0,0},Rotation={-360,360},Size={{0,3.8125,0},{0.2095,10,0},{1,10,0}},Speed={0.001,0.001},SpreadAngle={0.1,0.1},Texture="rbxassetid://12780365055",TimeScale=0.2,Transparency={{0,1,0},{0.5066,0.4187,0},{1,1,0}},ZOffset=0.001}
E[253]={Acceleration={0,0,0},Color={{0,1,0.5216,0.6078},{1,1,0.5216,0.6078}},Lifetime={2,2},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.75,0},{1,5.6875,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://12403112662",Transparency={{0,1,0},{0.4668,0.7,0},{1,1,0}},ZOffset=0.001}
E[254]={Acceleration={0,55,0},Color={{0,1,0.4039,0.6902},{1,1,0.4039,0.6902}},Drag=3.9,Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="1Specs",Rate=300,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.3972,0.1875,0.1875},{1,0,0}},Speed={10,20},SpreadAngle={-360,360},Texture="rbxassetid://12363796862",TimeScale=0.2,Transparency={{0,0,0},{0.567,0,0},{1,1,0}},ZOffset=1.5}
E[255]={Acceleration={0,40,0},Color={{0,0.3922,0.0667,0.4039},{1,0.3922,0.0667,0.4039}},Drag=9,Lifetime={1,1},LightEmission=0.2,LockedToPart=true,Name="mist",Rate=35,RotSpeed={-20,20},Rotation={-360,360},Size={{0,8,0},{1,8,0}},Speed={1,10},SpreadAngle={20,20},Texture="rbxassetid://16172858603",TimeScale=0.6,Transparency={{0,1,0},{0.4748,0.9125,0.0097},{1,1,0}},ZOffset=-1}
E[256]={Acceleration={0,0,0},Color={{0,1,0.2627,0.4588},{1,1,0.2627,0.4588}},Lifetime={1,1},LightEmission=0.65,LightInfluence=1,LockedToPart=true,Orientation="FacingCameraWorldUp",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,2,0},{1,2,0}},Speed={5,5},SpreadAngle={5,5},Texture="https://assetgame.roblox.com/asset/?id=12363817944&assetName=lines_4",Transparency={{0,1,0},{0.5232,0,0},{1,1,0}}}
E[257]={Acceleration={0,0,0},Color={{0,0.7373,0.1412,0.2824},{1,0.7373,0.1412,0.2824}},Drag=5,Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Aura2",RotSpeed={-30,30},Rotation={-360,360},Size={{0,0,0},{1,6.5,0}},Speed={0,1},SpreadAngle={5,5},Texture="rbxassetid://12656840930",TimeScale=0.4,Transparency={{0,1,0},{0.5219,0.1812,0},{1,1,0}},ZOffset=3}
E[258]={Acceleration={0,0,0},Color={{0,0.902,0.2941,0.4039},{1,0.902,0.2941,0.4039}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="star",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,0.1875,0},{0.5086,1,0},{1,1.5,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://14221498728",Transparency={{0,1,0},{0.4994,0,0},{1,1,0}}}
E[259]={Acceleration={0,0.5,0},Color={{0,1,0.2431,0.5451},{1,1,0.2431,0.5451}},Lifetime={1,1},LightEmission=0.9,LockedToPart=true,Name="OrangeRing",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={-360,360},Rotation={-360,360},Size={{0,1,0},{1,1,0}},Speed={0.001,0.001},SpreadAngle={0.01,0.01},Texture="rbxassetid://14054635072",Transparency={{0,1,0},{0.504,0,0},{1,1,0}},ZOffset=-0.2}
E[260]={Acceleration={0,0.5,0},Color={{0,1,0.251,0.3647},{1,1,0.251,0.3647}},Lifetime={1,1},LightEmission=0.7,LockedToPart=true,Name="CyanRing",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={-360,360},Rotation={-360,360},Size={{0,2,0},{1,2,0}},Speed={0.001,0.001},SpreadAngle={2,2},Texture="rbxassetid://14054635072",Transparency={{0,1,0},{0.504,0,0},{1,1,0}},ZOffset=-0.2}
E[261]={Acceleration={0,0.5,0},Color={{0,1,0.2196,0.3373},{1,1,0.2196,0.3373}},Lifetime={1,1},LightEmission=0.45,LockedToPart=true,Name="CyanRing",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={-360,360},Rotation={-360,360},Size={{0,1,0},{1,1,0}},Speed={0.001,0.001},SpreadAngle={0.01,0.01},Texture="rbxassetid://14054635072",Transparency={{0,1,0},{0.504,0,0},{1,1,0}},ZOffset=-0.3}
E[262]={Acceleration={0,0.5,0},Color={{0,1,0.2745,0.5882},{1,1,0.2745,0.5882}},Lifetime={1,1},LightEmission=0.45,LockedToPart=true,Name="OrangeRing",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={-360,360},Rotation={-360,360},Size={{0,2,0},{1,2,0}},Speed={0.001,0.001},SpreadAngle={2,2},Texture="rbxassetid://14054635072",Transparency={{0,1,0},{0.504,0,0},{1,1,0}},ZOffset=-0.3}
E[263]={Acceleration={0,20.384,0},Color={{0,1,0.3804,0.8549},{1,1,0.3804,0.8549}},Drag=6,Lifetime={0.3,1.3},LightEmission=1,Name="AZFI20",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5848,1.0994,0.6871},{1,0,0}},Speed={4.4934,22.467},SpreadAngle={100,100},Texture="rbxassetid://71361577926659",Transparency={{0,0,0},{1,0,0}}}
E[264]={Acceleration={0,20.384,0},Color={{0,1,0.3804,0.8549},{1,1,0.3804,0.8549}},Drag=6,Lifetime={0.3,1.3},LightEmission=-1,Name="AZFI20",Rate=15,RotSpeed={-300,300},Rotation={-360,360},Size={{0,0,0},{0.2743,0.3182,0.1466},{1,0,0}},Speed={4.4934,22.467},SpreadAngle={100,100},Texture="rbxassetid://9997556038",Transparency={{0,0,0},{1,0,0}}}
E[265]={Acceleration={0,0,0},Color={{0,1,0.3804,0.8549},{1,1,0.3804,0.8549}},Drag=6,Lifetime={0.3,1.3},LightEmission=1,LockedToPart=true,Name="AZFI20",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5848,0.2715,0.1697},{1,0,0}},Speed={-1.024,1.024},SpreadAngle={0,0},Texture="rbxassetid://71361577926659",TimeScale=0.6,Transparency={{0,0,0},{1,0,0}},ZOffset=0.5}
E[266]={Acceleration={0,0,0},Color={{0,0.9569,0.3608,1},{1,0.9569,0.3608,1}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.2384,0.1192},{0.1,0.8608,0.1192},{0.2,1.0549,0.1192},{0.3,1.1779,0.1192},{0.4,1.2635,0.1192},{0.5,1.3249,0.1192},{0.6,1.3688,0.1192},{0.7,1.3991,0.1192},{0.8,1.4183,0.1192},{0.9,1.4282,0.1192},{1,1.4305,0.1192},{1,1.4305,0.1192}},Speed={1.4496,3.6239},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=-1.2}
E[267]={Acceleration={0,0,0},Color={{0,0.9569,0.3608,1},{1,0.9569,0.3608,1}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.2384,0.1192},{0.1,0.8608,0.1192},{0.2,1.0549,0.1192},{0.3,1.1779,0.1192},{0.4,1.2635,0.1192},{0.5,1.3249,0.1192},{0.6,1.3688,0.1192},{0.7,1.3991,0.1192},{0.8,1.4183,0.1192},{0.9,1.4282,0.1192},{1,1.4305,0.1192},{1,1.4305,0.1192}},Speed={0.512,0.512},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=1}
E[268]={Acceleration={0,0,0},Color={{0,0.9569,0.3608,1},{1,0.9569,0.3608,1}},Drag=5,Lifetime={0.2,1},LightEmission=-1,LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.1287,0.0644},{0.1,0.4648,0.0644},{0.2,0.5697,0.0644},{0.3,0.6361,0.0644},{0.4,0.6823,0.0644},{0.5,0.7154,0.0644},{0.6,0.7391,0.0644},{0.7,0.7555,0.0644},{0.8,0.7659,0.0644},{0.9,0.7712,0.0644},{1,0.7725,0.0644},{1,0.7725,0.0644}},Speed={3.0058,3.0058},SpreadAngle={0,0},Texture="rbxassetid://16867567145",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=-1}
E[269]={Acceleration={0,0,0},Color={{0,0.9569,0.3608,1},{1,0.9569,0.3608,1}},Drag=5,Lifetime={0.2,1},LightEmission=-1,LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.2575,0.1287},{0.1,0.9296,0.1287},{0.2,1.1393,0.1287},{0.3,1.2721,0.1287},{0.4,1.3646,0.1287},{0.5,1.4309,0.1287},{0.6,1.4783,0.1287},{0.7,1.511,0.1287},{0.8,1.5317,0.1287},{0.9,1.5424,0.1287},{1,1.545,0.1287},{1,1.545,0.1287}},Speed={6.0116,6.0116},SpreadAngle={0,0},Texture="rbxassetid://16867567145",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}}}
E[270]={Acceleration={0,0,0},Color={{0,0.9569,0.3608,1},{1,0.9569,0.3608,1}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.4768,0.2384},{0.1,1.7215,0.2384},{0.2,2.1099,0.2384},{0.3,2.3558,0.2384},{0.4,2.527,0.2384},{0.5,2.6498,0.2384},{0.6,2.7375,0.2384},{0.7,2.7981,0.2384},{0.8,2.8365,0.2384},{0.9,2.8563,0.2384},{1,2.861,0.2384},{1,2.861,0.2384}},Speed={1.024,1.024},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}}}
E[271]={Acceleration={0,0,0},Color={{0,1,0.3804,0.8549},{1,1,0.3804,0.8549}},Drag=6,Lifetime={0.3,1.3},LightEmission=1,LockedToPart=true,Name="AZFI20",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5848,0.5429,0.3393},{1,0,0}},Speed={-2.048,2.048},SpreadAngle={0,0},Texture="rbxassetid://71361577926659",TimeScale=0.6,Transparency={{0,0,0},{1,0,0}}}
E[272]={Acceleration={0,0,0},Color={{0,0.9569,0.3608,1},{1,0.9569,0.3608,1}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.4657,0.2328},{0.1,1.6812,0.2328},{0.2,2.0604,0.2328},{0.3,2.3006,0.2328},{0.4,2.4678,0.2328},{0.5,2.5877,0.2328},{0.6,2.6734,0.2328},{0.7,2.7325,0.2328},{0.8,2.7701,0.2328},{0.9,2.7894,0.2328},{1,2.794,0.2328},{1,2.794,0.2328}},Speed={1,1},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=1}
E[273]={Acceleration={0,0,0},Color={{0,1,0.3804,0.8549},{1,1,0.3804,0.8549}},Drag=6,Lifetime={0.3,1.3},LightEmission=1,LockedToPart=true,Name="AZFI20",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5848,0.5302,0.3314},{1,0,0}},Speed={-2,2},SpreadAngle={0,0},Texture="rbxassetid://71361577926659",TimeScale=0.6,Transparency={{0,0,0},{1,0,0}},ZOffset=0.5}
E[274]={Acceleration={0,0,0},Color={{0,0.9569,0.3608,1},{1,0.9569,0.3608,1}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.4657,0.2328},{0.1,1.6812,0.2328},{0.2,2.0604,0.2328},{0.3,2.3006,0.2328},{0.4,2.4678,0.2328},{0.5,2.5877,0.2328},{0.6,2.6734,0.2328},{0.7,2.7325,0.2328},{0.8,2.7701,0.2328},{0.9,2.7894,0.2328},{1,2.794,0.2328},{1,2.794,0.2328}},Speed={2.8312,7.0779},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=-1.2}
E[275]={Acceleration={0,0,0},Color={{0,0.9569,0.3608,1},{1,0.9569,0.3608,1}},Drag=5,Lifetime={0.2,1},LightEmission=-1,LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=15,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.2515,0.1257},{0.1,0.9078,0.1257},{0.2,1.1126,0.1257},{0.3,1.2423,0.1257},{0.4,1.3326,0.1257},{0.5,1.3973,0.1257},{0.6,1.4436,0.1257},{0.7,1.4756,0.1257},{0.8,1.4958,0.1257},{0.9,1.5063,0.1257},{1,1.5088,0.1257},{1,1.5088,0.1257}},Speed={5.8707,5.8707},SpreadAngle={0,0},Texture="rbxassetid://16867567145",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=-1}
E[276]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=6,Lifetime={0.3,1.3},LightEmission=1,LockedToPart=true,Name="AZFI20",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5848,0.2715,0.1697},{1,0,0}},Speed={-1.024,1.024},SpreadAngle={0,0},Texture="rbxassetid://71361577926659",TimeScale=0.6,Transparency={{0,0,0},{1,0,0}},ZOffset=0.5}
E[277]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.2384,0.1192},{0.1,0.8608,0.1192},{0.2,1.0549,0.1192},{0.3,1.1779,0.1192},{0.4,1.2635,0.1192},{0.5,1.3249,0.1192},{0.6,1.3688,0.1192},{0.7,1.3991,0.1192},{0.8,1.4183,0.1192},{0.9,1.4282,0.1192},{1,1.4305,0.1192},{1,1.4305,0.1192}},Speed={1.4496,3.6239},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=-1.2}
E[278]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=5,Lifetime={0.2,1},LightEmission=-1,LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.1287,0.0644},{0.1,0.4648,0.0644},{0.2,0.5697,0.0644},{0.3,0.6361,0.0644},{0.4,0.6823,0.0644},{0.5,0.7154,0.0644},{0.6,0.7391,0.0644},{0.7,0.7555,0.0644},{0.8,0.7659,0.0644},{0.9,0.7712,0.0644},{1,0.7725,0.0644},{1,0.7725,0.0644}},Speed={3.0058,3.0058},SpreadAngle={0,0},Texture="rbxassetid://16867567145",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=-1}
E[279]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.2384,0.1192},{0.1,0.8608,0.1192},{0.2,1.0549,0.1192},{0.3,1.1779,0.1192},{0.4,1.2635,0.1192},{0.5,1.3249,0.1192},{0.6,1.3688,0.1192},{0.7,1.3991,0.1192},{0.8,1.4183,0.1192},{0.9,1.4282,0.1192},{1,1.4305,0.1192},{1,1.4305,0.1192}},Speed={0.512,0.512},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=1}
E[280]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=6,Lifetime={0.3,1.3},LightEmission=1,LockedToPart=true,Name="AZFI20",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5848,0.5302,0.3314},{1,0,0}},Speed={-2,2},SpreadAngle={0,0},Texture="rbxassetid://71361577926659",TimeScale=0.6,Transparency={{0,0,0},{1,0,0}},ZOffset=0.5}
E[281]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.4657,0.2328},{0.1,1.6812,0.2328},{0.2,2.0604,0.2328},{0.3,2.3006,0.2328},{0.4,2.4678,0.2328},{0.5,2.5877,0.2328},{0.6,2.6734,0.2328},{0.7,2.7325,0.2328},{0.8,2.7701,0.2328},{0.9,2.7894,0.2328},{1,2.794,0.2328},{1,2.794,0.2328}},Speed={2.8312,7.0779},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=-1.2}
E[282]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=5,Lifetime={0.2,1},LightEmission=-1,LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=15,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.2515,0.1257},{0.1,0.9078,0.1257},{0.2,1.1126,0.1257},{0.3,1.2423,0.1257},{0.4,1.3326,0.1257},{0.5,1.3973,0.1257},{0.6,1.4436,0.1257},{0.7,1.4756,0.1257},{0.8,1.4958,0.1257},{0.9,1.5063,0.1257},{1,1.5088,0.1257},{1,1.5088,0.1257}},Speed={5.8707,5.8707},SpreadAngle={0,0},Texture="rbxassetid://16867567145",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=-1}
E[283]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.4657,0.2328},{0.1,1.6812,0.2328},{0.2,2.0604,0.2328},{0.3,2.3006,0.2328},{0.4,2.4678,0.2328},{0.5,2.5877,0.2328},{0.6,2.6734,0.2328},{0.7,2.7325,0.2328},{0.8,2.7701,0.2328},{0.9,2.7894,0.2328},{1,2.794,0.2328},{1,2.794,0.2328}},Speed={1,1},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}},ZOffset=1}
E[284]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=6,Lifetime={0.3,1.3},LightEmission=1,LockedToPart=true,Name="AZFI20",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5848,0.5429,0.3393},{1,0,0}},Speed={-2.048,2.048},SpreadAngle={0,0},Texture="rbxassetid://71361577926659",TimeScale=0.6,Transparency={{0,0,0},{1,0,0}}}
E[285]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=5,Lifetime={0.2,1},LightEmission=-1,LockedToPart=true,Name="smoksmok",Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.2575,0.1287},{0.1,0.9296,0.1287},{0.2,1.1393,0.1287},{0.3,1.2721,0.1287},{0.4,1.3646,0.1287},{0.5,1.4309,0.1287},{0.6,1.4783,0.1287},{0.7,1.511,0.1287},{0.8,1.5317,0.1287},{0.9,1.5424,0.1287},{1,1.545,0.1287},{1,1.545,0.1287}},Speed={6.0116,6.0116},SpreadAngle={0,0},Texture="rbxassetid://16867567145",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}}}
E[286]={Acceleration={0,0,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=5,Lifetime={0.2,1},LockedToPart=true,Name="smoksmok",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0.4768,0.2384},{0.1,1.7215,0.2384},{0.2,2.1099,0.2384},{0.3,2.3558,0.2384},{0.4,2.527,0.2384},{0.5,2.6498,0.2384},{0.6,2.7375,0.2384},{0.7,2.7981,0.2384},{0.8,2.8365,0.2384},{0.9,2.8563,0.2384},{1,2.861,0.2384},{1,2.861,0.2384}},Speed={1.024,1.024},SpreadAngle={0,0},Texture="rbxassetid://14066311352",TimeScale=0.6,Transparency={{0,0,0},{0.4154,0.0274,0},{0.7474,0.231,0},{1,1,0}}}
E[287]={Acceleration={0,20.384,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=6,Lifetime={0.3,1.3},LightEmission=-1,Name="AZFI20",Rate=15,RotSpeed={-300,300},Rotation={-360,360},Size={{0,0,0},{0.2743,0.3182,0.1466},{1,0,0}},Speed={4.4934,22.467},SpreadAngle={100,100},Texture="rbxassetid://9997556038",Transparency={{0,0,0},{1,0,0}}}
E[288]={Acceleration={0,20.384,0},Color={{0,1,0.1843,0.1843},{1,1,0.1843,0.1843}},Drag=6,Lifetime={0.3,1.3},LightEmission=1,Name="AZFI20",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.5848,1.0994,0.6871},{1,0,0}},Speed={4.4934,22.467},SpreadAngle={100,100},Texture="rbxassetid://71361577926659",Transparency={{0,0,0},{1,0,0}}}
E[289]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={0.2,0.4},LockedToPart=true,Rate=50,RotSpeed={50,50},Rotation={0,0},Size={{0,0.7,0},{1,0.7,0}},Speed={0.01,0.01},SpreadAngle={0.5,0.5},Texture="rbxassetid://126302640718706",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[290]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={0.2,0.4},LightEmission=1,LockedToPart=true,Rate=50,RotSpeed={50,50},Rotation={0,0},Size={{0,0.5,0},{1,0.5,0}},Speed={0.01,0.01},SpreadAngle={0.5,0.5},Texture="rbxassetid://126302640718706",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[291]={Acceleration={0,4,0},Color={{0,0.9765,0.9765,0.9765},{1,0.9765,0.9765,0.9765}},Drag=10,Lifetime={1,2},LightEmission=1,Name="Facehappy",Rate=2,RotSpeed={-20,-20},Rotation={0,0},Size={{0,0.6,0},{1,0.6,0}},Speed={20,20},SpreadAngle={360,360},Texture="rbxassetid://84383250905137",Transparency={{0,1,0},{0.1146,0,0},{0.8711,0,0},{1,1,0}}}
E[292]={Acceleration={0,4,0},Color={{0,0.9765,0.9765,0.9765},{1,0.9765,0.9765,0.9765}},Drag=10,Lifetime={1,2},LightEmission=1,Name="Facesad",Rate=2,RotSpeed={20,20},Rotation={0,0},Size={{0,0.6,0},{1,0.6,0}},Speed={20,20},SpreadAngle={360,360},Texture="rbxassetid://139500264709395",Transparency={{0,1,0},{0.1146,0,0},{0.8711,0,0},{1,1,0}}}
E[293]={Acceleration={0,-10,0},Color={{0,0.9765,0.9765,0.9765},{1,0.9765,0.9765,0.9765}},Drag=10,Lifetime={1,3},LightEmission=1,Name="Cards",Rate=2,RotSpeed={50,50},Rotation={0,0},Size={{0,0.5,0},{1,0.5,0}},Speed={15,15},SpreadAngle={360,360},Texture="rbxassetid://85877768465936",Transparency={{0,1,0},{0.1146,0,0},{0.502,1,0},{0.8711,0,0},{1,1,0}}}
E[294]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={3,3},LightEmission=1,Name="Hihi",Rate=2,RotSpeed={-5,-5},Rotation={5,5},Size={{0,0.4,0},{1,0.4,0}},Speed={1,1},SpreadAngle={50,50},Texture="rbxassetid://97624449546939",Transparency={{0,0,0},{0.7334,0,0},{1,0.7,0.3}},ZOffset=-1}
E[295]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={3,3},LightEmission=1,Name="Haha",Rate=2,RotSpeed={5,5},Rotation={5,5},Size={{0,0.4,0},{1,0.4,0}},Speed={1,1},SpreadAngle={50,50},Texture="rbxassetid://92034245163777",Transparency={{0,0,0},{0.7334,0,0},{1,0.7,0.3}},ZOffset=-1}
E[296]={Acceleration={0,10,0},Color={{0,0.9765,0.9765,0.9765},{1,0.9765,0.9765,0.9765}},Drag=10,Lifetime={1,1},LightEmission=1,Name="Star",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,0.2,0},{0.5087,0.875,0},{1,0.2,0}},Speed={25,25},SpreadAngle={360,360},Texture="rbxassetid://7216849325",Transparency={{0,1,0},{0.1146,0,0},{0.8711,0,0},{1,1,0}}}
E[297]={Acceleration={0,55,0},Color={{0,0.302,0.2784,1},{1,0.302,0.2784,1}},Drag=3.9,Lifetime={0.4,0.4},LightEmission=1,LockedToPart=true,Name="2Specs",Rate=100,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.2546,0.1875,0.1875},{1,0,0}},Speed={20,30},SpreadAngle={-360,360},Texture="rbxassetid://14221498728",TimeScale=0.2,Transparency={{0,1,0},{0.2845,0,0},{0.7314,0,0},{1,1,0}},ZOffset=1.5}
E[298]={Acceleration={0,0,0},Color={{0,0.6902,0.6863,0.8314},{1,0.6902,0.6863,0.8314}},Lifetime={1,1},LightInfluence=1,LockedToPart=true,Rate=30,RotSpeed={0,0},Rotation={0,0},Shape="Disc",Size={{0,3,0},{1,3,0}},Speed={2,2},SpreadAngle={180.18,180.18},Texture="rbxassetid://8187308460",TimeScale=0.25,Transparency={{0,1,0},{0.4629,0.8438,0},{1,1,0}},ZOffset=-2}
E[299]={Acceleration={0,0,0},Color={{0,0.6902,0.6863,0.8314},{1,0.6902,0.6863,0.8314}},Lifetime={1,1},LightInfluence=1,LockedToPart=true,Rate=30,RotSpeed={0,0},Rotation={0,0},Shape="Disc",Size={{0,2,0},{1,2,0}},Speed={2,2},SpreadAngle={180.18,180.18},Texture="rbxassetid://8187308602",TimeScale=0.25,Transparency={{0,1,0},{0.4629,0.8438,0},{1,1,0}},ZOffset=-2}
E[300]={Acceleration={0,0,0},Color={{0,0.6902,0.6863,0.8314},{1,0.6902,0.6863,0.8314}},Lifetime={1,1},LightInfluence=1,LockedToPart=true,Rate=30,RotSpeed={0,0},Rotation={0,0},Shape="Disc",Size={{0,2,0},{1,2,0}},Speed={2,2},SpreadAngle={180.18,180.18},Texture="rbxassetid://8187308218",TimeScale=0.25,Transparency={{0,1,0},{0.4629,0.8438,0},{1,1,0}},ZOffset=-2}
E[301]={Acceleration={0,0,0},Color={{0,0.5412,0.5333,1},{1,0.5412,0.5333,1}},Lifetime={1,1},LightEmission=1,LockedToPart=true,RotSpeed={0,0},Rotation={0,0},Size={{0,3,0},{1,3,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=9027816797",Transparency={{0,1,0},{0.1001,0.9187,0},{0.8999,0.9187,0},{1,1,0}}}
E[302]={Acceleration={0,0,0},Color={{0,0.6196,0.5843,1},{1,0.6196,0.5843,1}},EmissionDirection="Front",Lifetime={3,3},LightEmission=1,LockedToPart=true,Name="WaterPattern",Orientation="VelocityPerpendicular",Rate=7,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.75,0.5},{0.2259,1.2568,0.1592},{0.361,1.8033,0},{0.4778,3.1148,0},{0.584,4.9727,0},{0.6554,6.3934,0},{0.7346,7.2131,0},{0.8098,7.4863,0},{0.8726,7.4863,0},{0.9324,7.2678,0},{0.973,7.1038,0},{1,6.7213,0}},Speed={0.001,0.001},SpreadAngle={0.01,0.01},Texture="rbxassetid://9247790629",TimeScale=0.3,Transparency={{0,1,0},{0.151,0.2,0.1},{0.854,0.2,0.1},{1,1,0}},ZOffset=0.001}
E[303]={Acceleration={0,0,0},Color={{0,0.6196,0.5843,1},{1,0.6196,0.5843,1}},EmissionDirection="Front",Lifetime={1.1,1.1},LightEmission=1,LockedToPart=true,Name="WaterPath",Orientation="VelocityPerpendicular",Rate=7,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5,0},{0.2092,1.8125,0},{0.3412,3.1875,0},{0.5131,4.0625,0},{0.6986,5.25,0},{0.8232,5.75,0},{1,5.9375,0}},Speed={0.001,0.001},SpreadAngle={0.01,0.01},Texture="rbxassetid://9247790629",TimeScale=0.3,Transparency={{0,1,0},{0.151,0.2,0.1},{0.854,0.2,0.1},{1,1,0}},ZOffset=0.001}
E[304]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},EmissionDirection="Front",Lifetime={1,1},LightEmission=0.95,LightInfluence=1,LockedToPart=true,Name="Black",Orientation="VelocityPerpendicular",Rate=44,RotSpeed={360,360},Rotation={0,0},Size={{0,4.875,0},{1,10,0}},Speed={0.01,0.01},SpreadAngle={0.1,0.1},Texture="rbxassetid://867619398",TimeScale=0.6,Transparency={{0,0.3625,0},{0.4934,0.4688,0},{1,0,0}}}
E[305]={Acceleration={0,0,0},Color={{0,0.5059,0.5137,1},{1,0.5059,0.5137,1}},Drag=1,Lifetime={1,1},LightEmission=1,Rate=5,RotSpeed={-10,10},Rotation={-1000,1000},Size={{0,1,0},{1,1,0}},Speed={0,0},SpreadAngle={-1000,1000},Texture="rbxassetid://14354336687",TimeScale=0.55,Transparency={{0,1,0},{0.2367,0,0},{1,1,0}}}
E[306]={Acceleration={0,0,0},Color={{0,0.2549,0.3529,1},{1,0.2549,0.3529,1}},Lifetime={2,2},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=15,RotSpeed={0,0},Rotation={0,0},Shape="Disc",Size={{0,6,0},{1,6,0}},Speed={2,2},SpreadAngle={180.18,180.18},Texture="rbxassetid://7216855136",TimeScale=0.45,Transparency={{0,1,0},{0.4629,0.8438,0},{1,1,0}}}
E[307]={Acceleration={0,0,0},Color={{0,0,0.1412,0.3255},{1,0,0.1412,0.3255}},EmissionDirection="Back",Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="4",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.2719,3.1875,0},{1,6,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="https://assetgame.roblox.com/asset/?id=11037291253&assetName=Circle27",Transparency={{0,0,0},{0.2162,0.0188,0},{0.3419,0.1562,0},{0.4693,0.6625,0},{0.5652,0.9312,0},{1,1,0}},ZOffset=0.1}
E[308]={Acceleration={0,0,0},Color={{0,0.2471,0.1137,0.3255},{1,0.2471,0.1137,0.3255}},EmissionDirection="Back",Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="4",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.2719,3.1875,0},{1,8.6688,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="https://assetgame.roblox.com/asset/?id=11037291253&assetName=Circle27",Transparency={{0,0,0},{0.2162,0.0188,0},{0.3419,0.1562,0},{0.4693,0.6625,0},{0.5652,0.9312,0},{1,1,0}},ZOffset=0.2}
E[309]={Acceleration={0,55,0},Color={{0,0.9176,0,1},{0.3109,0.7922,0.0295,1},{0.6442,0,0.2157,1},{0.7651,0,0.7176,1},{1,0,1,0.0824}},Drag=3.9,Lifetime={0.6,0.6},LightEmission=1,LockedToPart=true,Name="2Specs",Rate=100,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.252,0.5,0.5},{1,0,0}},Speed={10,20},SpreadAngle={-360,360},Texture="http://www.roblox.com/asset/?id=13273852131",TimeScale=0.1,Transparency={{0,1,0},{0.368,1,0},{0.5729,0,0},{1,1,0}},ZOffset=1.5}
E[310]={Acceleration={0,55,0},Color={{0,0.9176,0,1},{0.3109,0.7922,0.0295,1},{0.6442,0,0.2157,1},{0.7651,0,0.7176,1},{1,0,1,0.0824}},Drag=3.9,Lifetime={0.6,0.6},LightEmission=1,LockedToPart=true,Name="1Specs",Rate=100,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.252,0.5,0.5},{1,0,0}},Speed={10,20},SpreadAngle={-360,360},Texture="http://www.roblox.com/asset/?id=13273852131",TimeScale=0.1,Transparency={{0,1,0},{0.368,1,0},{0.5729,0,0},{1,1,0}},ZOffset=1.5}
E[311]={Acceleration={0,0,0},Color={{0,0,0.898,1},{1,1,0,0.9843}},Drag=55,Lifetime={0.1,0.34},LightEmission=1,Name="6",RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.2202,0.6875,0},{0.48,0,0},{0.7374,0.9375,0},{1,0,0}},Speed={50,50},SpreadAngle={360,-360},Texture="rbxassetid://16009847884",Transparency={{0,0,0},{1,0,0}},ZOffset=3}
E[312]={Acceleration={0,0,0},Color={{0,1,0.4,0.0549},{0.1851,1,0,0.8314},{0.346,0.0745,1,0.1059},{0.4965,0.0667,0.0118,0.8627},{0.6678,1,0,0.0157},{0.7889,1,1,1},{0.8824,1,0.9686,0},{1,0,1,1}},Drag=10,Lifetime={0.6,0.7},LightEmission=1,LockedToPart=true,Name="StarGlow",Orientation="VelocityPerpendicular",RotSpeed={0,0},Rotation={-360,360},Size={{0,3.2245,0},{1,4.2322,0}},Speed={0.6449,0.6449},SpreadAngle={1,1},Texture="rbxassetid://12397489619",Transparency={{0,1,0},{0.3996,0.9125,0},{0.5988,0.9,0},{1,1,0}}}
E[313]={Acceleration={0,0,0},Color={{0,1,0.4,0.0549},{0.1851,1,0,0.8314},{0.346,0.0745,1,0.1059},{0.4965,0.0667,0.0118,0.8627},{0.6678,1,0,0.0157},{0.7889,1,1,1},{0.8824,1,0.9686,0},{1,0,1,1}},Drag=10,Lifetime={0.6,0.7},LightEmission=1,LockedToPart=true,Name="Glow",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={360,360},Rotation={-360,360},Size={{0,12.898,0},{1,12.898,0}},Speed={0.0064,0.0064},SpreadAngle={0,0},Texture="rbxassetid://12159555294",Transparency={{0,1,0},{0.3996,0.8813,0},{0.601,0.8313,0},{1,1,0}}}
E[314]={Acceleration={0,0,0},Color={{0,1,0.4,0.0549},{0.1851,1,0,0.8314},{0.346,0.0745,1,0.1059},{0.4965,0.0667,0.0118,0.8627},{0.6678,1,0,0.0157},{0.7889,1,1,1},{0.8824,1,0.9686,0},{1,0,1,1}},Drag=10,Lifetime={0.6,0.7},LightEmission=1,LockedToPart=true,Name="Star",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,4.5143,0},{1,4.5143,0}},Speed={0.0064,0.0064},SpreadAngle={0,0},Texture="rbxassetid://10598374841",Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[315]={Acceleration={0,0,0},Color={{0,1,0.4,0.0549},{0.1851,1,0,0.8314},{0.346,0.0745,1,0.1059},{0.4965,0.0667,0.0118,0.8627},{0.6678,1,0,0.0157},{0.7889,1,1,1},{0.8824,1,0.9686,0},{1,0,1,1}},Drag=10,Lifetime={0.6,0.7},LightEmission=1,LockedToPart=true,Name="RingGlow",Orientation="VelocityPerpendicular",RotSpeed={0,0},Rotation={-360,360},Size={{0,7.0939,0},{1,6.2001,0}},Speed={0.6449,0.6449},SpreadAngle={1,1},Texture="rbxassetid://13156870577",Transparency={{0,1,0},{0.3996,0.9125,0},{0.5988,0.9,0},{1,1,0}}}
E[316]={Acceleration={0,0,0},Color={{0,1,0.4,0.0549},{0.1851,1,0,0.8314},{0.346,0.0745,1,0.1059},{0.4965,0.0667,0.0118,0.8627},{0.6678,1,0,0.0157},{0.7889,1,1,1},{0.8824,1,0.9686,0},{1,0,1,1}},Drag=10,Lifetime={0.6,0.7},LightEmission=1,LockedToPart=true,Name="Ring",Orientation="VelocityPerpendicular",RotSpeed={360,360},Rotation={-360,360},Size={{0,4.5143,0},{1,4.7561,0}},Speed={0.6449,0.6449},SpreadAngle={1,1},Texture="http://www.roblox.com/asset/?id=11557895555",Transparency={{0,1,0},{0.4006,0.4812,0},{0.6025,0.4312,0},{1,1,0}}}
E[317]={Acceleration={0,32.245,0},Color={{0,1,0.4,0.0549},{1,1,0.4,0.0549}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris2",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="rbxassetid://13278236180",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[318]={Acceleration={0,32.245,0},Color={{0,1,0.1176,0.9569},{1,1,0.1176,0.9569}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris2",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="rbxassetid://13278236180",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[319]={Acceleration={0,32.245,0},Color={{0,1,0.0431,0.0588},{1,1,0.0431,0.0588}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris2",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="rbxassetid://13278236180",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[320]={Acceleration={0,32.245,0},Color={{0,0.4941,1,0.1098},{1,0.4941,1,0.1098}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris2",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="rbxassetid://13278236180",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[321]={Acceleration={0,32.245,0},Color={{0,0.0275,0.1569,1},{1,0.0275,0.1569,1}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris2",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="rbxassetid://13278236180",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[322]={Acceleration={0,32.245,0},Color={{0,0.0275,0.1569,1},{1,0.0275,0.1569,1}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris",Rate=50,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="http://www.roblox.com/asset/?id=8090715771",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[323]={Acceleration={0,32.245,0},Color={{0,0.4941,1,0.1098},{1,0.4941,1,0.1098}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris",Rate=50,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="http://www.roblox.com/asset/?id=8090715771",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[324]={Acceleration={0,32.245,0},Color={{0,1,0.4,0.0549},{1,1,0.4,0.0549}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris",Rate=50,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="http://www.roblox.com/asset/?id=8090715771",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[325]={Acceleration={0,32.245,0},Color={{0,1,0.1176,0.9569},{1,1,0.1176,0.9569}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris",Rate=50,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="http://www.roblox.com/asset/?id=8090715771",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[326]={Acceleration={0,32.245,0},Color={{0,1,0.0431,0.0588},{1,1,0.0431,0.0588}},Drag=10,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="Debris",Rate=50,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.5159,0},{1,0.5159,0}},Speed={29.02,32.245},SpreadAngle={180,180},Texture="http://www.roblox.com/asset/?id=8090715771",TimeScale=0.5,Transparency={{0,1,0},{0.4017,0,0},{0.6004,0,0},{1,1,0}},ZOffset=0.01}
E[327]={Acceleration={0,0,0},Color={{0,1,0,0.0157},{0.1782,0,0,0.9294},{0.3668,0.9451,0,0.9451},{0.5294,0.9608,0.9608,0},{0.6471,0.251,0.9451,0},{0.7768,1,0.451,0},{0.8806,0.8157,0.8157,0.8157},{1,0,1,0.9333}},Lifetime={0.5,0.5},LightEmission=1,Name="Circle",Rate=4,RotSpeed={10,10},Rotation={-360,360},Size={{0,0,0},{0.6002,3.7082,0},{1,3.7485,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://8096254696",Transparency={{0,1,0},{0.5189,0,0},{0.6993,0,0},{1,1,0}}}
E[328]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Rate=5,RotSpeed={60,60},Rotation={0,0},Size={{0,1.2898,0},{1,1.2898,0}},Speed={0.0193,0.0193},SpreadAngle={360,360},Texture="rbxassetid://2160514894",Transparency={{0,0,0},{1,0,0}}}
E[329]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Drag=2,Lifetime={2,2},LightEmission=1,LightInfluence=1,LockedToPart=true,Rate=5,RotSpeed={200,200},Rotation={360,360},Size={{0,0.6449,0},{1,0.6449,0}},Speed={0.6449,0.6449},SpreadAngle={360,360},Texture="rbxassetid://7216849325",Transparency={{0,0,0},{0.501,0,0},{1,1,0}}}
E[330]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,0.6449,0},{1,0.6449,0}},Speed={0.0193,0.0193},SpreadAngle={360,360},Texture="rbxassetid://7216847514",Transparency={{0,1,0},{0.4521,0.5,0},{1,1,0}}}
E[331]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Rate=5,RotSpeed={60,60},Rotation={0,0},Size={{0,1.2898,0},{1,1.2898,0}},Speed={0.0645,0.0645},SpreadAngle={360,360},Texture="rbxassetid://1075864321",Transparency={{0,0,0},{1,0,0}}}
E[332]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Drag=2,Lifetime={2,2},LightEmission=1,LightInfluence=1,LockedToPart=true,Rate=5,RotSpeed={200,200},Rotation={360,360},Size={{0,0.6449,0},{1,0.6449,0}},Speed={0.4514,0.4514},SpreadAngle={360,360},Texture="rbxassetid://867619398",Transparency={{0,0,0},{1,0,0}}}
E[333]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,2.5796,0},{1,2.5796,0}},Speed={0.0193,0.0193},SpreadAngle={360,360},Texture="rbxassetid://7216847514",Transparency={{0,1,0},{0.4521,0.5,0},{1,1,0}}}
E[334]={Acceleration={0,0,0},Color={{0,1,0.4,0.0549},{0.1851,1,0,0.8314},{0.346,0.0745,1,0.1059},{0.4965,0.0667,0.0118,0.8627},{0.6678,1,0,0.0157},{0.7889,1,1,1},{0.8824,1,0.9686,0},{1,0,1,1}},Drag=10,Lifetime={0.6,0.7},LightEmission=1,LockedToPart=true,Name="Glow",Rate=5,RotSpeed={360,360},Rotation={-360,360},Size={{0,6.449,0},{1,6.449,0}},Speed={0.0064,0.0064},SpreadAngle={0,0},Texture="rbxassetid://12159555294",Transparency={{0,1,0},{0.3996,0.8813,0},{0.601,0.8313,0},{1,1,0}}}
E[335]={Acceleration={0,0,0},Color={{0,1,1,1},{0.1574,0.0157,1,0},{0.3426,1,0,0.0157},{0.4602,0.0314,0,1},{0.564,1,0.9333,0},{0.6713,1,0,1},{0.7803,0,0.949,1},{0.8979,1,0.4392,0.0627},{1,0.7176,0,1}},Lifetime={0.4,0.5},LightEmission=1,LockedToPart=true,Name="Traces",Orientation="VelocityParallel",Rate=50,RotSpeed={0,0},Rotation={-90,-90},Size={{0,0,0},{1,3.4663,0}},Speed={9.6735,16.122},SpreadAngle={-360,360},Texture="rbxassetid://8099322194",Transparency={{0,1,0},{0.4928,0,0},{1,1,0}}}
E[336]={Acceleration={0,0,0},Color={{0,0.9294,0.9294,0.9294},{0.1869,0,0.9294,0.1412},{0.327,0.9294,0,0.0157},{0.4619,1,0.6353,0},{0.5727,0,0.8039,0.9843},{0.6955,0,0,0.9686},{0.8183,0.8745,0,0.9529},{1,0,0,0}},Lifetime={0.6,0.6},LightEmission=1,Name="Flash",Rate=2,RotSpeed={0,0},Rotation={-360,360},Size={{0,4.8368,0},{1,4.8368,0}},Speed={0,0},SpreadAngle={-360,360},Texture="rbxassetid://11372772717",Transparency={{0,0,0},{1,0,0}},ZOffset=3.3}
E[337]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Lifetime={1,1},LightEmission=0.4,LightInfluence=1,LockedToPart=true,Rate=5,RotSpeed={60,60},Rotation={0,0},Size={{0,2.5796,0},{1,2.5796,0}},Speed={0.0193,0.0193},SpreadAngle={360,360},Texture="rbxassetid://2160514894",Transparency={{0,0,0},{1,0,0}},ZOffset=0.5}
E[338]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Lifetime={1,1},LightEmission=0.4,LightInfluence=1,LockedToPart=true,Rate=5,RotSpeed={60,60},Rotation={0,0},Size={{0,2.5796,0},{1,2.5796,0}},Speed={0.0645,0.0645},SpreadAngle={360,360},Texture="rbxassetid://1075864321",Transparency={{0,0,0},{1,0,0}},ZOffset=0.3}
E[339]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Drag=2,Lifetime={2,2},LightEmission=0.4,LightInfluence=1,LockedToPart=true,Rate=5,RotSpeed={200,200},Rotation={360,360},Size={{0,1.9347,0},{1,1.9347,0}},Speed={0.6449,0.6449},SpreadAngle={360,360},Texture="rbxassetid://7216849325",Transparency={{0,0,0},{0.501,0,0},{1,1,0}},ZOffset=0.2}
E[340]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Lifetime={1,1},LightEmission=0.4,LightInfluence=1,LockedToPart=true,Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,2.5796,0},{1,2.5796,0}},Speed={0.0193,0.0193},SpreadAngle={360,360},Texture="rbxassetid://7216847514",Transparency={{0,1,0},{0.4521,0.5,0},{1,1,0}},ZOffset=0.1}
E[341]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Lifetime={1,1},LightEmission=0.4,LightInfluence=1,LockedToPart=true,Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,1.9347,0},{1,1.9347,0}},Speed={0.0193,0.0193},SpreadAngle={360,360},Texture="rbxassetid://7216847514",Transparency={{0,1,0},{0.4521,0.5,0},{1,1,0}},ZOffset=0.6}
E[342]={Acceleration={0,0,0},Color={{0,0.4471,1,0.3843},{0.173,1,0,0.0157},{0.3581,0.8745,0.7725,0},{0.5156,0.0314,0,1},{0.6142,0.851,0,1},{0.7491,1,1,1},{0.8616,0,1,0.3176},{1,0,1,1}},Drag=2,Lifetime={2,2},LightEmission=0.4,LightInfluence=1,LockedToPart=true,Rate=5,RotSpeed={200,200},Rotation={360,360},Size={{0,1.9347,0},{1,1.9347,0}},Speed={0.4514,0.4514},SpreadAngle={360,360},Texture="rbxassetid://867619398",Transparency={{0,0,0},{1,0,0}},ZOffset=0.4}
E[343]={Acceleration={0,0,0},Color={{0,1,1,1},{0.1782,0.302,1,0},{0.3322,0,0.1333,1},{0.4827,1,0,0.0157},{0.6125,1,0.9333,0},{0.7215,0.9686,0,1},{0.8304,1,0.4157,0},{1,0,1,1}},Lifetime={0.55,0.55},LockedToPart=true,Name="Star",RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{1,2.4154,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://9504165696",Transparency={{0,1,0},{0.35,0.65,0},{1,1,0}},ZOffset=2}
E[344]={Acceleration={0,0,0},Color={{0,1,1,1},{0.1782,0.302,1,0},{0.3322,0,0.1333,1},{0.4827,1,0,0.0157},{0.6125,1,0.9333,0},{0.7215,0.9686,0,1},{0.8304,1,0.4157,0},{1,0,1,1}},Drag=1,EmissionDirection="Back",Lifetime={0.75,1},Name="Specs",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.35,0.4529,0},{1,0,0}},Speed={1.6103,3.2206},SpreadAngle={-2.5,2.5},Texture="rbxassetid://8030760338",Transparency={{0,0,0},{1,0,0}}}
E[345]={Acceleration={0,0,0},Color={{0,1,1,1},{0.1782,0.302,1,0},{0.3322,0,0.1333,1},{0.4827,1,0,0.0157},{0.6125,1,0.9333,0},{0.7215,0.9686,0,1},{0.8304,1,0.4157,0},{1,0,1,1}},Lifetime={0.55,0.55},LightEmission=0.02,LockedToPart=true,Name="Rainbow",Rate=22,RotSpeed={0,0},Rotation={0,0},Size={{0,0.5636,0},{1,0.8051,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://9958883762",Transparency={{0,1,0},{0.4377,0.9333,0},{1,1,0}},ZOffset=2}
E[346]={Acceleration={0,0,0},Color={{0,1,1,1},{1,0.5137,0.6588,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Spiral",Orientation="VelocityPerpendicular",Rate=1,RotSpeed={50,55},Rotation={0,0},Size={{0,4.0437,3},{0.3706,5.6831,2},{1,7.98,2.02}},Speed={0.2,0.2},SpreadAngle={0,0},Texture="rbxassetid://7948615545",Transparency={{0,1,0},{0.3636,0.9125,0},{0.6899,0.875,0},{1,1,0}}}
E[347]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Drag=1,Lifetime={1.5,2},LightEmission=1,LockedToPart=true,Name="Wind Main2",Orientation="VelocityPerpendicular",Rate=6,RotSpeed={60,70},Rotation={-360,360},Size={{0,5.14,4},{1,5.5191,1}},Speed={1,1},SpreadAngle={0,0},Texture="rbxassetid://11973936966",Transparency={{0,1,0},{0.2964,0.75,0},{0.4981,0.4812,0},{1,1,0}}}
E[348]={Acceleration={0,0,0},Color={{0,0.6471,0.7882,1},{1,0.6471,0.7882,1}},Drag=0.1,Lifetime={7,8},LightEmission=1,LockedToPart=true,Name="2x2 Particles",Rate=8,RotSpeed={-30,30},Rotation={-90,90},Shape="Disc",ShapeStyle="Surface",Size={{0,0.35,0},{0.7314,0.3279,0},{1,0,0}},Speed={1.6,1.9},SpreadAngle={90,90},Texture="rbxassetid://16551322174",Transparency={{0,0,0},{1,0,0}}}
E[349]={Acceleration={0,0,0},Color={{0,0.6471,0.7882,1},{1,0.6471,0.7882,1}},Drag=0.2,Lifetime={4,4},LightEmission=1,LockedToPart=true,Name="Centre Specs",Rate=10,RotSpeed={-30,30},Rotation={-90,90},Shape="Disc",ShapeStyle="Surface",Size={{0,0.35,0},{0.7314,0.3279,0},{1,0,0}},Speed={1.6,1.6},SpreadAngle={0,0},Texture="rbxassetid://16551322174",Transparency={{0,0,0},{1,0,0}}}
E[350]={Acceleration={0,0,0},Color={{0,0.6471,0.7882,1},{1,0.6471,0.7882,1}},Drag=0.1,Lifetime={5,6.5},LightEmission=1,LockedToPart=true,Name="Stars",Rate=10,RotSpeed={-30,30},Rotation={-90,90},Shape="Disc",ShapeStyle="Surface",Size={{0,0.6011,0},{0.7395,0.4372,0},{1,0,0}},Speed={1.6,1.8},SpreadAngle={90,90},Texture="rbxassetid://669133414",Transparency={{0,0,0},{1,0,0}}}
E[351]={Acceleration={0,0,0},Color={{0,0.6392,0.3451,1},{1,0.6392,0.3451,1}},Lifetime={6,6},LightEmission=1,LockedToPart=true,Name="Spiral",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={30,30},Rotation={-180,180},Size={{0,10,0},{1,10,0}},Speed={0.3,0.3},SpreadAngle={6,6},Texture="http://www.roblox.com/asset/?id=7447854952",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5455,0.9,0},{0.8804,0.9688,0},{1,1,0}}}
E[352]={Acceleration={0,0,0},Color={{0,0.5569,0.6157,1},{1,0.5569,0.6157,1}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Middle Star",Orientation="VelocityParallel",Rate=1,RotSpeed={0,0},Rotation={45,45},Size={{0,9,0},{1,9,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://7216848832",Transparency={{0,1,0},{0.1245,0.2812,0},{0.4981,0,0},{0.873,0.2562,0},{1,1,0}}}
E[353]={Acceleration={0,0,0},Color={{0,0.5569,0.3333,1},{1,0.5569,0.3333,1}},Lifetime={6,6},LightEmission=1,LockedToPart=true,Name="SpiralLarge",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={10,10},Rotation={-180,180},Size={{0,13,0},{1,13,0}},Speed={0.3,0.3},SpreadAngle={6,6},Texture="http://www.roblox.com/asset/?id=7447854952",Transparency={{0,1,0},{0.0672,1,0},{0.3375,0.9312,0},{0.5529,0.9312,0},{0.8804,0.9688,0},{1,1,0}}}
E[354]={Acceleration={0,0,0},Color={{0,0.5686,0.2588,1},{0.304,0.4802,0.3226,1},{1,0.0902,0.6039,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Main Ambient",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={30,30},Rotation={-90,90},Size={{0,10,0},{0.6877,9.1257,0},{1,7.541,0}},Speed={0.3,0.3},SpreadAngle={0,0},Texture="rbxassetid://7216854486",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5455,0.9,0},{0.8804,0.9688,0},{1,1,0}}}
E[355]={Acceleration={0,0,0},Color={{0,0.7451,0.5373,1},{1,0.5137,0.6588,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Ambient2",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={30,30},Rotation={-90,90},Size={{0,4,0},{1,5.5738,0}},Speed={0.3,0.3},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=9573351641",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5729,0.8875,0},{0.8804,0.9688,0},{1,1,0}}}
E[356]={Acceleration={0,0,0},Color={{0,0.7451,0.5373,1},{1,0.5137,0.6588,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Ambient",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={30,30},Rotation={-90,90},Size={{0,0,0},{0.0534,10,0},{0.651,6.45,2},{1,4.97,2}},Speed={0.3,0.3},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5098383956",Transparency={{0,1,0},{0.0722,0.975,0},{0.3238,0.8438,0},{0.5928,0.875,0},{0.8804,0.9688,0},{1,1,0}}}
E[357]={Acceleration={0,0,0},Color={{0,0.5569,0.6157,1},{1,0.5569,0.6157,1}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Centre",Orientation="VelocityParallel",Rate=1,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.2411,5.1366,0},{0.7977,5.082,0},{1,0,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://196969716",Transparency={{0,1,0},{0.4981,0.9,0},{1,1,0}}}
E[358]={Acceleration={0,0,0},Color={{0,0.4235,0.702,1},{1,0.4235,0.702,1}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Centre",Orientation="VelocityParallel",Rate=1,RotSpeed={0,0},Rotation={125,125},Size={{0,1,0},{1,1,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://75202463",Transparency={{0,1,0},{0.1245,0.2812,0},{0.4981,0,0},{0.873,0.2562,0},{1,1,0}}}
E[359]={Acceleration={0,0,0},Color={{0,0.5569,0.6157,1},{1,0.5569,0.6157,1}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Centre",Orientation="VelocityParallel",Rate=1,RotSpeed={0,0},Rotation={45,45},Size={{0,2,0},{1,2,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://75202463",Transparency={{0,1,0},{0.1245,0.2812,0},{0.4981,0,0},{0.873,0.2562,0},{1,1,0}}}
E[360]={Acceleration={0,0,0},Color={{0,0.3255,0.5059,1},{1,0.3255,0.5059,1}},Lifetime={6,6},LightEmission=1,LockedToPart=true,Name="SpiralLarge",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={10,10},Rotation={-180,180},Size={{0,13,0},{1,13,0}},Speed={0.3,0.3},SpreadAngle={6,6},Texture="http://www.roblox.com/asset/?id=7447854952",Transparency={{0,1,0},{0.0672,1,0},{0.3375,0.9312,0},{0.5529,0.9312,0},{0.8804,0.9688,0},{1,1,0}}}
E[361]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={1,1.2},LightEmission=1,LockedToPart=true,Name="Fragmented circle",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={100,160},Rotation={-90,90},Size={{0,2.5137,2.5137},{1,4.9727,0}},Speed={0.5,0.5},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=8553497052",Transparency={{0,1,0},{0.3973,0.475,0},{0.6189,0.4437,0},{1,1,0}}}
E[362]={Acceleration={0,0,0},Color={{0,0.7412,0.5569,1},{1,0.3333,0.5686,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Ambient",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={30,30},Rotation={-90,90},Size={{0,0,0},{0.0663,6.2295,0},{0.9256,0.5464,0},{1,0,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5098383956",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5455,0.9,0},{0.8804,0.9688,0},{1,1,0}}}
E[363]={Acceleration={0,0,0},Color={{0,1,1,1},{1,0.5137,0.6588,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Spiral",Orientation="VelocityPerpendicular",Rate=1,RotSpeed={300,300},Rotation={0,0},Size={{0,0,0},{0.767,3.9344,0},{1,4.2623,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5171039460",Transparency={{0,1,0},{0.3537,0.8438,0},{1,1,0}}}
E[364]={Acceleration={0,0,0},Color={{0,0.8157,0.8902,1},{1,0.8157,0.8902,1}},Drag=15,Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Centre",Orientation="FacingCameraWorldUp",Rate=1,RotSpeed={0,0},Rotation={90,90},Size={{0,4,0},{1,4,0}},Speed={5,5},SpreadAngle={0,0},Texture="rbxassetid://7216854591",Transparency={{0,1,0},{0.1245,0.2812,0},{0.4981,0,0},{0.873,0.2562,0},{1,1,0}}}
E[365]={Acceleration={0,0,0},Color={{0,0.5569,0.6157,1},{1,0.5569,0.6157,1}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Middle Star",Orientation="VelocityParallel",Rate=1,RotSpeed={0,0},Rotation={45,45},Size={{0,1,0},{1,1,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://7216848832",Transparency={{0,1,0},{0.1245,0.2812,0},{0.4981,0,0},{0.873,0.2562,0},{1,1,0}}}
E[366]={Acceleration={0,0,0},Color={{0,0.7451,0.5373,1},{1,0.5137,0.6588,1}},Lifetime={6,6},LightEmission=1,LockedToPart=true,Name="Spiral",Orientation="VelocityPerpendicular",Rate=1.7,RotSpeed={30,30},Rotation={-180,180},Size={{0,1.6,0},{1,1.6,0}},Speed={0.001,0.001},SpreadAngle={6,6},Texture="http://www.roblox.com/asset/?id=7447854952",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5455,0.9,0},{0.8804,0.9688,0},{1,1,0}}}
E[367]={Acceleration={0,0,0},Color={{0,0.7451,0.5373,1},{1,0.5137,0.6588,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Ambient",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={30,30},Rotation={-90,90},Size={{0,0,0},{0.0322,1.4208,0},{0.6915,0.8743,0},{1,0.4918,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5098383956",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5455,0.9,0},{0.8804,0.9688,0},{1,1,0}}}
E[368]={Acceleration={0,0,0},Color={{0,0.7451,0.5373,1},{1,0.5137,0.6588,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Ambient",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.0322,1.4208,0},{0.6915,0.8743,0},{1,0.4918,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5098383956",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5455,0.9,0},{0.8804,0.9688,0},{1,1,0}}}
E[369]={Acceleration={0,5,0},Color={{0,0.2,0.2431,0.3294},{1,0.2471,0.1647,0.3294}},Drag=5,Lifetime={1.5,2},LightEmission=1,LockedToPart=true,Name="Fire",Rate=10,RotSpeed={-22,22},Rotation={-360,360},Size={{0,0.8197,0},{0.9153,1.6393,0},{1,1.2022,0}},Speed={1.3,1.8},SpreadAngle={360,360},Texture="rbxassetid://11163755167",Transparency={{0,1,0},{0.1046,0.3,0},{0.2902,0,0},{0.807,0,0},{1,1,0}},VelocityInheritance=2}
E[370]={Acceleration={0,2,0},Color={{0,0.4863,0.6667,1},{0.3161,0.5324,0.6966,1},{1,1,1,1}},EmissionDirection="Bottom",Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Floor Specs",Orientation="VelocityParallel",RotSpeed={0,0},Rotation={90,90},ShapeStyle="Surface",Size={{0,0.929,0},{0.6748,0.2732,0},{1,0,0}},Speed={-3,-3},SpreadAngle={90,90},Texture="http://www.roblox.com/asset/?id=243660364",Transparency={{0,0,0},{1,0,0}}}
E[371]={Acceleration={0,0,0},Color={{0,1,0.949,0.3882},{1,1,0.949,0.3882}},Lifetime={0.6,0.6},LightEmission=1,LockedToPart=true,Name="2",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,1.4375,0},{1,5,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://11669838662",Transparency={{0,1,0},{0.4992,0,0},{1,1,0}}}
E[372]={Acceleration={0,0,0},Color={{0,1,0.2392,0.9882},{1,1,0.2392,0.9882}},Lifetime={0.6,0.6},LightEmission=1,LockedToPart=true,Name="1",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,1.4375,0},{1,5,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://11342829960",Transparency={{0,1,0},{0.4992,0,0},{1,1,0}}}
E[373]={Acceleration={0,0,0},Color={{0,1,0.9647,0.4549},{1,1,0.9647,0.4549}},Drag=55,Lifetime={0.5,0.5},LightEmission=1,Name="6",RotSpeed={360,360},Rotation={0,0},Size={{0,0,0},{0.2076,0.125,0},{0.48,0,0},{0.7347,0.4375,0},{1,0,0}},Speed={10,35},SpreadAngle={360,-360},Texture="rbxassetid://16009847884",Transparency={{0,0,0},{1,0,0}},ZOffset=3}
E[374]={Acceleration={0,0,0},Color={{0,1,0.949,0.3882},{1,0.8706,0.1451,1}},Lifetime={0.6,0.6},LockedToPart=true,Name="Boom",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.0822,2.25,0},{0.1134,1.5625,0},{0.9436,1.8125,0},{1,0,0}},Speed={0,0},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=117627895272269",Transparency={{0,1,0},{0.4992,0,0},{1,1,0}}}
E[375]={Acceleration={0,0,0},Color={{0,0.9922,0.7882,1},{1,0.9922,0.7882,1}},Lifetime={1,1},LockedToPart=true,Name="Orb",Rate=50,RotSpeed={0,0},Rotation={0,0},Size={{0,0.6,0},{1,0.6,0}},Speed={0,0},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=132524905400810",Transparency={{0,1,0},{0.4854,0.9625,0},{1,1,0}}}
E[376]={Acceleration={0,0,0},Color={{0,0.7725,0.7176,0.3137},{1,0.7725,0.1765,0.7412}},Drag=5,Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Aura2",Rate=11,RotSpeed={-30,30},Rotation={-360,360},Size={{0,0.6875,0},{1,9,0}},Speed={0,1},SpreadAngle={5,5},Texture="rbxassetid://12656840930",TimeScale=0.55,Transparency={{0,1,0},{0.5113,0.55,0},{1,1,0}},ZOffset=1}
E[377]={Acceleration={0,42.318,0},Color={{0,0.5843,0.6471,1},{1,0.5843,0.6471,1}},Drag=3.9,Lifetime={0.6,0.6},LightEmission=1,LockedToPart=true,Name="2Specs",Rate=200,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.252,0.4328,0.1443},{1,0,0}},Speed={7.6941,15.388},SpreadAngle={-360,360},Texture="http://www.roblox.com/asset/?id=8926705013",TimeScale=0.05,Transparency={{0,1,0},{0.368,1,0},{0.5729,0,0},{1,1,0}},ZOffset=1.5}
E[378]={Acceleration={0,42.318,0},Color={{0,0.5843,0.6471,1},{1,0.5843,0.6471,1}},Drag=3.9,Lifetime={0.6,0.6},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="1Specs",Rate=200,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.252,0.4328,0.1443},{1,0,0}},Speed={7.6941,15.388},SpreadAngle={-360,360},Texture="http://www.roblox.com/asset/?id=8926705013",TimeScale=0.05,Transparency={{0,1,0},{0.368,1,0},{0.5729,0,0},{1,1,0}},ZOffset=1.5}
E[379]={Acceleration={0,0,0},Color={{0,0.4039,0.3255,1},{1,0.4039,0.3255,1}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="BiggestFog",Orientation="VelocityPerpendicular",RotSpeed={0,0},Rotation={-360,360},Size={{0,1.2984,0},{1,9.3968,0}},Speed={0.0077,0.0077},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5872447086",TimeScale=0.55,Transparency={{0,1,0},{0.2997,0.25,0},{0.4994,0.25,0},{0.5982,0.2437,0},{1,1,0}}}
E[380]={Acceleration={0,0,0},Color={{0,0.5725,0.4667,1},{1,0.5725,0.4667,1}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Pulse",Orientation="VelocityPerpendicular",Rate=0.7,RotSpeed={0,0},Rotation={-360,360},Size={{0,2.3082,0},{0.1936,4.8569,0},{0.3627,6.1072,0},{1,6.8766,0}},Speed={0.0077,0.0077},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=6835970470",TimeScale=0.45,Transparency={{0,1,0},{0.3475,1,0},{0.6081,0,0},{1,0.9937,0}}}
E[381]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={2,2},LightInfluence=1,LockedToPart=true,Name="Black",Orientation="VelocityPerpendicular",RotSpeed={200,200},Rotation={0,0},Size={{0,6.1553,0},{1,6.1553,0}},Speed={0.0077,0.0077},SpreadAngle={0,0},Texture="rbxassetid://1075864321",Transparency={{0,0.7688,0},{1,1,0}},ZOffset=-0.001}
E[382]={Acceleration={0,0,0},Color={{0,0.851,0,1},{0.3599,0.9333,0,1},{0.6228,0,0.651,1},{1,0,0.7843,1}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Ring",Orientation="VelocityPerpendicular",Rate=40,RotSpeed={0,0},Rotation={-360,360},Size={{0,6.617,0},{1,6.617,0}},Speed={0.0385,0.0385},SpreadAngle={0,0},Texture="rbxassetid://14054635072",Transparency={{0,1,0},{0.2997,0.25,0},{0.4994,0.25,0},{0.5982,0.2437,0},{1,1,0}}}
E[383]={A0="Star",A1="HighAttachment",Color={{0,0.0745,0.0078,0.1686},{1,0.0745,0.0078,0.1686}},FaceCamera=true,Name="Beam",Segments=20,Texture="rbxassetid://12781828706",TextureLength=0.375,TextureSpeed=-0.3,Transparency={{0,1,0},{0.189,0.5312,0},{0.4622,0.2562,0},{1,1,0}},Width0=0.7694,Width1=15.388,ZOffset=-0.001}
E[384]={Acceleration={0,30.777,0},Color={{0,0.251,0,0.5608},{1,0.251,0,0.5608}},Drag=9,Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="mist",Rate=25,RotSpeed={-20,20},Rotation={-360,360},Size={{0,7.6941,0},{1,7.6941,0}},Speed={0.7694,15.388},SpreadAngle={90,90},Texture="rbxassetid://16172858603",TimeScale=0.35,Transparency={{0,1,0},{0.4682,0.9438,0},{1,1,0}},ZOffset=-1}
E[385]={Acceleration={0,0,0},Color={{0,0.5059,0.5137,1},{1,0.5059,0.5137,1}},Drag=1,Lifetime={1,1},LightEmission=1,Rate=5,RotSpeed={-10,10},Rotation={-1000,1000},Size={{0,1.5388,0},{1,1.5388,0}},Speed={0,0},SpreadAngle={-1000,1000},Texture="rbxassetid://14354336687",TimeScale=0.55,Transparency={{0,1,0},{0.2367,0,0},{1,1,0}}}
E[386]={Acceleration={0,0,0},Color={{0,0.1216,0.0745,0.2118},{1,0.1216,0.0745,0.2118}},Lifetime={3,6},LockedToPart=true,Name="Fog",Orientation="VelocityParallel",Rate=50,RotSpeed={0,0},Rotation={-180,180},Shape="Disc",Size={{0,7.6941,0},{1,7.6941,0}},Speed={0.0769,0.2308},SpreadAngle={0,0},Texture="rbxassetid://11336710093",Transparency={{0,1,0},{0.494,0.925,0},{1,1,0}},ZOffset=-5}
E[387]={Acceleration={0,0,0},Color={{0,0.5098,0.6824,1},{1,0.5098,0.6824,1}},Drag=5,Lifetime={0.7,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Specs 1",Rate=200,RotSpeed={-720,720},Rotation={-360,360},Size={{0,0,0},{0.1989,0.2885,0.2885},{1,0,0}},Speed={7.6941,7.6941},SpreadAngle={360,360},Texture="http://www.roblox.com/asset/?id=8926705013",TimeScale=0.2,Transparency={{0,0,0},{1,0,0}},ZOffset=-0.2}
E[388]={Acceleration={0,0,0},Color={{0,0.6549,0.4824,1},{1,0.6549,0.4824,1}},Lifetime={2,2},LightEmission=1,Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,1.8754,0},{0.4735,1.2022,0},{1,0.7694,0}},Speed={3.8471,3.8471},SpreadAngle={0,0},Texture="rbxassetid://9563725311",TimeScale=0.75,Transparency={{0,1,0},{0.4383,0,0},{1,1,0}}}
E[389]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={1,1},LightInfluence=1,LockedToPart=true,Name="Orb",RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{1,1.4907,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://1084982817",Transparency={{0,1,0},{0.492,0.3187,0},{1,1,0}},ZOffset=3.2}
E[390]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={1,2},LockedToPart=true,Name="base2",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={-30,-15},Rotation={0,360},Size={{0,3.1738,0},{1,0,0}},Speed={0.0126,0.0126},SpreadAngle={0,0},Texture="rbxassetid://17223810605",Transparency={{0,1,0},{0.5011,0,0},{1,1,0}},ZOffset=-1}
E[391]={Acceleration={0,0,0},Color={{0,0.4667,0.3059,1},{1,0.4667,0.3059,1}},Lifetime={1,2},LightEmission=1,LockedToPart=true,Name="ring",Orientation="VelocityPerpendicular",Rate=60,RotSpeed={0,0},Rotation={0,360},Size={{0,3.1738,0},{1,0,0}},Speed={0.0126,0.0126},SpreadAngle={0,0},Texture="rbxassetid://14054635072",Transparency={{0,1,0},{0.5005,0.7125,0},{1,1,0}},ZOffset=3}
E[392]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={2,5},LockedToPart=true,Name="base",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={-60,-30},Rotation={0,360},Size={{0,3.1738,0},{1,0,0}},Speed={0.0126,0.0126},SpreadAngle={3,3},Texture="rbxassetid://17222880434",Transparency={{0,1,0},{0.0999,0.7563,0},{1,1,0}},ZOffset=-1}
E[393]={Acceleration={0,0,0},Color={{0,0.3882,0.5529,1},{1,0.3882,0.5529,1}},EmissionDirection="Right",Lifetime={1,2},LightEmission=1,LockedToPart=true,Name="RingBH",Rate=60,RotSpeed={0,0},Rotation={0,360},Size={{0,1.106,0},{1,0.6251,0}},Speed={0.0126,0.0126},SpreadAngle={0,0},Texture="rbxassetid://14054635072",Transparency={{0,1,0},{0.5005,0.7125,0},{1,1,0}},ZOffset=3.3}
E[394]={Acceleration={0,0,0},Color={{0,0.5451,0.2196,1},{1,0.5451,0.2196,1}},EmissionDirection="Right",Lifetime={1,2},LightEmission=1,LockedToPart=true,Name="RingBH2",Rate=60,RotSpeed={0,0},Rotation={0,360},Size={{0,0.8656,0},{1,1.2022,0}},Speed={0.0126,0.0126},SpreadAngle={0,0},Texture="rbxassetid://14054635072",Transparency={{0,1,0},{0.494,0.8375,0},{1,1,0}},ZOffset=3.4}
E[395]={Acceleration={0,0,0},Color={{0,0.5216,0.2157,0.7098},{1,0.5216,0.2157,0.7098}},EmissionDirection="Left",Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Water",Rate=3,RotSpeed={0,0},Rotation={-360,360},Size={{0,2.3082,0},{1,2.3082,0}},Speed={0.0769,0.0769},SpreadAngle={5,5},Texture="rbxassetid://14476165199",Transparency={{0,1,0},{0.4377,0,0},{0.8369,0.1438,0},{1,1,0}},ZOffset=0.001}
E[396]={Acceleration={0,0,0},Color={{0,0.7137,0.5098,1},{1,0.7137,0.5098,1}},Drag=5,Lifetime={0.7,1},LightInfluence=1,LockedToPart=true,Name="Specs 1",Rate=50,RotSpeed={-720,720},Rotation={-360,360},Size={{0,0,0},{0.2013,0.5436,0.3763},{1,0,0}},Speed={9.233,9.233},SpreadAngle={360,360},Texture="http://www.roblox.com/asset/?id=8926705013",TimeScale=0.1,Transparency={{0,0,0},{1,0,0}},ZOffset=-0.2}
E[397]={Acceleration={0,0,0},Color={{0,0.4667,0.3059,1},{1,0.4667,0.3059,1}},Lifetime={2,5},LightEmission=1,LockedToPart=true,Name="particle ring",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={-60,-30},Rotation={0,360},Size={{0,4.1837,0},{1,0,0}},Speed={0.0126,0.0126},SpreadAngle={5,5},Texture="rbxassetid://17223867020",Transparency={{0,1,0},{0.7003,0,0},{1,1,0}},ZOffset=1}
E[398]={Acceleration={0,0,0},Color={{0,0.4667,0.3059,1},{1,0.4667,0.3059,1}},Lifetime={5,10},LightEmission=1,LockedToPart=true,Name="star",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={-30,-15},Rotation={0,360},Size={{0,3.1738,0},{1,0,0}},Speed={0.0126,0.0126},SpreadAngle={0,0},Texture="rbxassetid://14054642335",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=0.1}
E[399]={Acceleration={0,0,0},Color={{0,0.0471,0.0392,0.1333},{1,0.0471,0.0392,0.1333}},Drag=5,Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Aura2",Rate=11,RotSpeed={-30,30},Rotation={-360,360},Size={{0,0.2404,0},{1,7.6941,0}},Speed={0,0.7694},SpreadAngle={5,5},Texture="rbxassetid://12656840930",TimeScale=0.4,Transparency={{0,1,0},{0.5093,0,0},{1,1,0}},ZOffset=3}
E[400]={Acceleration={0,0,0},Color={{0,1,0.7765,0.3255},{1,1,0.7765,0.3255}},Lifetime={1,1},LockedToPart=true,Name="Circle",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,1.6535,0},{1,6.8852,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://15947563064",Transparency={{0,0,0},{0.4533,0,0},{0.6974,0.1937,0},{1,1,0}}}
E[401]={Acceleration={0,0,0},Color={{0,1,0.4863,0.1176},{1,1,0.4863,0.1176}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-90,90},Size={{0,2.5,0},{0.5695,4.0437,0},{1,7.9235,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://1084999891",Transparency={{0,1,0},{0.3101,0.4,0},{0.792,0.2188,0},{0.924,0.3687,0},{1,1,0}}}
E[402]={Acceleration={0,0,0},Color={{0,1,0.5608,0.0627},{1,1,0.5608,0.0627}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-90,90},Size={{0,2.5,0},{0.5695,4.0437,0},{1,5.5738,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://1084999891",Transparency={{0,1,0},{0.3101,0.4,0},{0.792,0.2188,0},{0.924,0.3687,0},{1,1,0}}}
E[403]={Acceleration={0,0,0},Color={{0,1,0.7765,0.3255},{1,1,0.7765,0.3255}},Lifetime={0.5,0.5},LockedToPart=true,Name="Circle",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,1.3115,0},{1,2.8962,0}},Speed={0.0025,0.0025},SpreadAngle={0,0},Texture="rbxassetid://15947563064",Transparency={{0,0,0},{0.4533,0,0},{0.6974,0.1937,0},{1,1,0}}}
E[404]={Acceleration={0,0,0},Color={{0,1,0.4824,0.1843},{1,1,0.4824,0.1843}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Ambient",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.0322,1.4208,0},{0.6915,0.8743,0},{1,0.4918,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5098383956",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5455,0.9,0},{0.8804,0.9688,0},{1,1,0}}}
E[405]={Acceleration={0,0,0},Color={{0,1,0.7765,0.3255},{1,1,0.7765,0.3255}},Lifetime={3,3},LockedToPart=true,Name="Circle",Orientation="VelocityPerpendicular",Rate=0.34,RotSpeed={0,0},Rotation={0,0},Size={{0,1.1475,0},{1,1.5301,0}},Speed={0.0025,0.0025},SpreadAngle={0,0},Texture="rbxassetid://15947563064",Transparency={{0,1,0},{0.2428,0,0},{0.4533,0,0},{0.6974,0.1937,0},{1,1,0}}}
E[406]={Acceleration={0,0,0},Color={{0,1,0.7059,0.4471},{1,1,0.7059,0.4471}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Ambient",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={30,30},Rotation={-90,90},Size={{0,0,0},{0.0322,1.4208,0},{0.6915,0.8743,0},{1,0.4918,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5098383956",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5455,0.9,0},{0.8804,0.9688,0},{1,1,0}}}
E[407]={Acceleration={0,-20,0},Color={{0,1,0.5765,0.2275},{1,1,0.5765,0.2275}},Lifetime={1,1},LightEmission=0.95,LockedToPart=true,Name="Sparks",Orientation="VelocityParallel",RotSpeed={0,0},Rotation={0,0},Size={{0,0.3,0},{1,0.3,0}},Speed={10,10},SpreadAngle={90,90},Texture="rbxassetid://7216979701",Transparency={{0,0,0},{1,0,0}}}
E[408]={Acceleration={0,5.9934,0},Color={{0,0.3294,0.3294,0.3294},{1,0.3294,0.3294,0.3294}},Drag=5,Lifetime={1.5,2},LockedToPart=true,Name="Steam",Rate=10,RotSpeed={-22,22},Rotation={-360,360},Size={{0,1.4984,0},{1,3.0625,0}},Speed={2,2},SpreadAngle={50,50},Texture="rbxassetid://11974712699",Transparency={{0,0.5,0},{0.5,0.5,0},{1,1,0}},VelocityInheritance=2}
E[409]={Acceleration={0,0,0},Color={{0,1,0.302,0.0235},{1,1,0.302,0.0235}},Lifetime={0.5,1},LightEmission=1,LockedToPart=true,Name="Rays",Orientation="VelocityParallel",Rate=25,RotSpeed={-25,25},Rotation={-360,360},Size={{0,2.4828,0},{0.1,3.4759,0},{0.2,4.469,0},{0.3,5.4621,0},{0.4,6.4552,0},{0.5,7.4483,0},{0.6,8.4414,0},{0.7,9.4345,0},{0.8,10.428,0},{0.9,11.421,0},{1,12.414,0},{1,12.414,0}},Speed={0.0058,0.0058},SpreadAngle={360,360},Texture="rbxassetid://15823517398",TimeScale=0.9,Transparency={{0,1,0},{0.0899,0,0},{0.7504,0.8466,0},{1,1,0}}}
E[410]={Acceleration={0,0,0},Color={{0,1,0.7765,0.3255},{1,1,0.7765,0.3255}},Lifetime={1,1},LockedToPart=true,Name="Circle",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,1.6535,0},{1,9.3069,0}},Speed={0.0025,0.0025},SpreadAngle={0,0},Texture="rbxassetid://15947563064",Transparency={{0,0,0},{0.4533,0,0},{0.6974,0.1937,0},{1,1,0}}}
E[411]={Acceleration={0,0,0},Color={{0,1,0.4784,0.0235},{1,0.6588,0.2353,0.0392}},Lifetime={0.3,1},LightEmission=1,LockedToPart=true,Name="shine",Rate=30,RotSpeed={0,0},Rotation={-360,360},Size={{0,2.4828,0},{0.1,8.234,0},{0.2,9.6418,0},{0.3,10.49,0},{0.4,11.071,0},{0.5,11.491,0},{0.6,11.803,0},{0.7,12.035,0},{0.8,12.206,0},{0.9,12.33,0},{1,12.414,0},{1,12.414,0}},Speed={0.0025,0.0025},SpreadAngle={0,0},Texture="rbxassetid://1084975295",Transparency={{0,0.9036,0.0964},{1,1,0}},ZOffset=1}
E[412]={Acceleration={-1.9862,0,0},Color={{0,1,0.7529,0.4667},{1,1,0.7529,0.4667}},Drag=3.2,EmissionDirection="Right",Lifetime={0.55,0.92},LightEmission=1,LockedToPart=true,Name="Sparks",Orientation="VelocityParallel",Rate=250,RotSpeed={-125,125},Rotation={-360,360},Size={{0,0,0},{0.5092,0.312,0.0466},{1,0,0}},Speed={12.414,14.897},SpreadAngle={360,-360},Texture="rbxassetid://10205180639",Transparency={{0,0,0},{1,0,0}}}
E[413]={Acceleration={0,0,0},Color={{0,1,0.7176,0},{1,1,0.7176,0}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="AmbientBlack",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,4.2353,0},{1,4.2353,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://196969716",Transparency={{0,1,0},{0.1059,0,0},{1,1,0}}}
E[414]={Acceleration={0,0,0},Color={{0,1,0.651,0.4157},{1,1,0.651,0.4157}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="BigAmbience",Rate=5,RotSpeed={0,0},Rotation={0,0},Size={{0,15.882,0},{1,15.882,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://867619398",Transparency={{0,0.98,0},{1,0.98,0}}}
E[415]={Acceleration={0,0,0},Color={{0,1,0.8275,0.7255},{1,1,0.8275,0.7255}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="FlipbookLightning",Rate=3,RotSpeed={0,0},Rotation={-360,360},ShapePartial=5,Size={{0,4.2353,0},{1,4.2353,0}},Speed={0.0176,0.0176},SpreadAngle={360,360},Texture="rbxassetid://11564576961",Transparency={{0,0,0},{1,0,0}}}
E[416]={Acceleration={0,0,0},Color={{0,0.8118,0.1961,0.1961},{1,0.8118,0.3647,0.3647}},Drag=1,Lifetime={0.5,2},LightEmission=0.6,LockedToPart=true,Name="Top",Orientation="VelocityPerpendicular",Rate=60,RotSpeed={0,0},Rotation={-5,5},Size={{0,0,0},{1,10,0}},Speed={8,8},SpreadAngle={999,5},Texture="http://www.roblox.com/asset/?id=12221915979",Transparency={{0,1,0},{0.5,0.8188,0.1812},{1,1,0}}}
E[417]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Drag=1,Lifetime={0.5,2},LockedToPart=true,Name="Top",Orientation="VelocityPerpendicular",Rate=60,RotSpeed={0,0},Rotation={-5,5},Size={{0,0,0},{1,3.8125,0}},Speed={8,8},SpreadAngle={999,5},Texture="http://www.roblox.com/asset/?id=12221915979",Transparency={{0,1,0},{0.5,0.75,0.1812},{1,1,0}},ZOffset=0.1}
E[418]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={2,2},LockedToPart=true,Orientation="FacingCameraWorldUp",Rate=1.2,RotSpeed={0,0},Rotation={0,0},Size={{0,4.875,0},{1,7.3125,0}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://14162694001",Transparency={{0,1,0},{0.5004,0.4812,0},{1,1,0}}}
E[419]={Acceleration={0,0,0},Color={{0,1,0.2588,0.2588},{1,1,0.2588,0.2588}},Lifetime={2.5,2.5},LightEmission=0.5,LockedToPart=true,Name="RealisticFire",Rate=1,RotSpeed={0,0},Rotation={-360,360},Size={{0,3.75,0},{1,6.4375,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://11858203067",Transparency={{0,1,0},{0.0983,1,0},{0.6991,0,0},{1,1,0}},ZOffset=1}
E[420]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={2,2},LockedToPart=true,Rate=1.2,RotSpeed={0,0},Rotation={-360,360},Size={{0,5,0},{1,7.5,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=13712000835",Transparency={{0,1,0},{0.5004,0,0},{1,1,0}},ZOffset=1.5}
E[421]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={1.5,2},LockedToPart=true,Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.5004,2.8125,1.5},{1,5.6875,0}},Speed={0.5,1},SpreadAngle={0,0},Texture="rbxassetid://14004145197",Transparency={{0,0,0},{1,0,0}},ZOffset=0.1}
E[422]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={2,2},LockedToPart=true,Rate=2,RotSpeed={0,0},Rotation={-360,360},Size={{0,1.625,0},{1,6.8125,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://13992220545",Transparency={{0,1,0},{0.5008,0.5,0},{1,1,0}},ZOffset=0.2}
E[423]={Acceleration={0,-0.12,0},Color={{0,1,0.3098,0.3216},{0.5175,1,0.2078,0.2196},{1,1,0.3333,0.3451}},Drag=1.55,Lifetime={8,9},LightEmission=1,LockedToPart=true,Name="Stars",Rate=12,RotSpeed={-360,360},Rotation={-30,30},Size={{0,0.6,0},{0.01,0.3,0},{0.1871,0.2732,0},{0.2362,0.1639,0},{0.2715,0.1093,0},{0.301,0.08,0},{0.3977,0.2186,0},{0.4247,0.3279,0},{0.4527,0.3279,0},{0.4739,0.6011,0},{0.4903,0.8743,0},{0.501,0.9836,0},{0.5125,0.8197,0},{0.5299,0.4372,0},{0.5647,0.2186,0},{0.6255,0.1093,0},{0.8378,0.0546,0},{1,0,0}},Speed={5,7},SpreadAngle={120,120},Texture="rbxassetid://9247898760",Transparency={{0,0,0},{0.0112,0.5291,0},{0.0276,0.8199,0},{0.0946,0.9806,0},{0.1608,1,0},{0.2532,0.9751,0},{0.3306,0.8892,0},{0.3783,0.6205,0},{0.3976,0.3573,0},{0.4043,0,0},{0.4073,0.1667,0},{0.4162,0.2841,0},{0.446,0.4167,0},{0.5138,0.5568,0},{0.6672,0.6742,0},{0.8191,0.7348,0},{0.9196,0.8182,0},{0.9687,0.8939,0},{1,1,0}},ZOffset=-0.5}
E[424]={Acceleration={0,-0.12,0},Color={{0,0.5804,0.1725,0.1804},{0.5125,0.9608,0.1294,0.1412},{1,0.5529,0.1333,0.1412}},Drag=1.55,Lifetime={4,4},LightEmission=1,LockedToPart=true,Name="Dust2",Rate=10,RotSpeed={-90,90},Rotation={-30,30},Size={{0,3,0},{1,3,0}},Speed={5,7},SpreadAngle={360,360},Texture="rbxassetid://9248060680",Transparency={{0,1,0},{0.0537,0.9727,0.0055},{0.1012,0.9563,0.0164},{0.8543,0.9454,0.0109},{0.862,1,0},{1,1,0}},ZOffset=-1}
E[425]={Acceleration={0,0,0},Color={{0,0.3922,0.0667,0.0745},{1,0.3176,0.1137,0.1176}},Lifetime={0.5,0.5},LightEmission=0.2,LockedToPart=true,Name="| main star |",Orientation="FacingCameraWorldUp",Rate=10,RotSpeed={-1,1},Rotation={20,20},Size={{0,8.1875,0},{1,9.75,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16669702010",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=2}
E[426]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={2,2},LockedToPart=true,Rate=1.2,RotSpeed={0,0},Rotation={-360,360},Size={{0,7.4375,0},{1,10,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=13712000835",Transparency={{0,1,0},{0.5004,0,0},{1,1,0}},ZOffset=1.5}
E[427]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},Lifetime={2,4},LockedToPart=true,Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,7.4375,0},{1,10,0}},Speed={0.5,1},SpreadAngle={0,0},Texture="rbxassetid://14004145197",Transparency={{0,1,0},{0.5008,0.2437,0},{1,1,0}},ZOffset=0.1}
E[428]={Acceleration={0,0,0},Color={{0,0.1725,0.1412,0.2627},{1,0.1725,0.1412,0.2627}},Lifetime={0.7,1.3},LockedToPart=true,Name="Smoke",Rate=8,RotSpeed={-45,45},Rotation={-360,360},Size={{0,2,0},{1,2,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16156699975",Transparency={{0,1,0},{0.4555,0.3964,0.142},{1,0,0}}}
E[429]={Acceleration={0,0,0},Color={{0,0.1725,0.1569,0.2196},{1,0.1725,0.1569,0.2196}},Lifetime={0.7,1.3},LockedToPart=true,Name="Smoke",Rate=15,RotSpeed={-45,45},Rotation={-360,360},Size={{0,3,0},{1,3,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16156745674",Transparency={{0,0.2,0},{1,0.2,0}},ZOffset=-1}
E[430]={Acceleration={0,0,0},Color={{0,0.0902,0.0588,0.3255},{1,0.0902,0.0588,0.3255}},Lifetime={0.3,0.5},LightEmission=1,LockedToPart=true,Name="Eye",Rate=10,RotSpeed={0,0},Rotation={0,0},Size={{0,3,0.5},{1,3,0.5}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16231179085",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[431]={Acceleration={0,0,0},Color={{0,0.0667,0.0549,0.102},{1,0.0667,0.0549,0.102}},Drag=2,Lifetime={0.6,1},LightEmission=0.4,Name="Flames",Rate=12,RotSpeed={-15,15},Rotation={-360,360},Size={{0,0.8874,0.2048},{0.1011,1.2287,0.2048},{1,0.4778,0.2389}},Speed={1,1},SpreadAngle={0,0},Texture="rbxassetid://11822996479",Transparency={{0,1,0},{0.1887,0,0},{0.4095,0,0},{1,1,0}},ZOffset=-0.5}
E[432]={Acceleration={0,0,0},Color={{0,0.0706,0.0588,0.1059},{1,0.0706,0.0588,0.1059}},Lifetime={0.6,1.3},LightEmission=0.5,LockedToPart=true,Name="Small",Orientation="VelocityPerpendicular",Rate=12,RotSpeed={-15,15},Rotation={-360,360},Size={{0,0.6485,0.1024},{1,0.9556,0.1024}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://8114032502",Transparency={{0,1,0},{0.4678,0,0},{1,1,0}}}
E[433]={Acceleration={0,0,0},Color={{0,0.2588,0.2118,0.3529},{1,0.2588,0.2118,0.3529}},Drag=2,Lifetime={0.6,1.3},LightEmission=-1,LockedToPart=true,Name="Smoke",Rate=12,RotSpeed={-15,15},Rotation={-360,360},Size={{0,0.785,0.2389},{1,1.2628,0.273}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://6928325971",Transparency={{0,1,0},{0.4693,0.2899,0.0296},{1,1,0}}}
E[434]={Acceleration={0,0,0},Color={{0,0.4784,0.2353,1},{1,0.4784,0.2353,1}},Drag=3,Lifetime={2,5},LightEmission=1,LockedToPart=true,Name="Aura",Rate=8,RotSpeed={-10,10},Rotation={-360,360},Shape="Disc",Size={{0,2.3497,0.9836},{1,6.2842,1.1475}},Speed={0,0},SpreadAngle={0,0},Texture="rbxassetid://17512732198",Transparency={{0,1,0},{0.2439,0.35,0.2},{1,1,0}},ZOffset=-1}
E[435]={Acceleration={0,0.2,0},Color={{0,0.6627,0.2745,1},{0.1401,1,0.1843,0.9608},{0.2422,0.6415,0.2947,1},{0.4567,0.498,0.4314,1},{0.7405,0.6481,0.2885,1},{0.8512,0.7752,0.2444,0.9869},{1,0.6627,0.2745,1}},Drag=3,Lifetime={1.5,4},LightEmission=1,LockedToPart=true,Name="Star",Rate=15,RotSpeed={0,0},Rotation={0,0},Shape="Disc",Size={{0,0,0},{0.2,0.18,0.03},{1,0,0}},Speed={0.3,0.7},SpreadAngle={30,30},Texture="rbxassetid://17230644739",Transparency={{0,0,0},{1,0,0}}}
E[436]={Acceleration={0,0.2,0},Color={{0,0.8784,0.4471,1},{1,0.8784,0.4471,1}},Drag=3,Lifetime={1.5,4},LightEmission=1,LockedToPart=true,Name="Star",Rate=15,RotSpeed={-3,3},Rotation={-360,360},Shape="Disc",Size={{0,1.2,0},{1,1.2,0}},Speed={0.3,0.7},SpreadAngle={30,30},Texture="rbxassetid://17767378497",Transparency={{0,1,0},{0.5,0.7,0.1},{1,1,0}}}
E[437]={Acceleration={0,1,0},Color={{0,1,0.2745,0.5529},{1,1,0.2745,0.5529}},Drag=7.5,Lifetime={1.5,2.6},LightEmission=1,LockedToPart=true,Name="WavyConfetti",Rate=3,RotSpeed={-10,10},Rotation={-360,360},Shape="Disc",Size={{0,0,0},{0.2,0.25,0.05},{0.4,0.3,0.05},{0.7,0.2,0.05},{1,0,0}},Speed={0,0},SpreadAngle={360,45},Texture="rbxassetid://11769843993",Transparency={{0,0,0},{1,0,0}},ZOffset=-0.5}
E[438]={Acceleration={0,1,0},Color={{0,0.3804,0.2235,1},{1,0.3804,0.2235,1}},Drag=7.5,Lifetime={1.5,2.6},LightEmission=1,LockedToPart=true,Name="WavyConfetti",Rate=3,RotSpeed={-10,10},Rotation={-360,360},Shape="Disc",Size={{0,0,0},{0.2,0.25,0.05},{0.4,0.3,0.05},{0.7,0.2,0.05},{1,0,0}},Speed={0,0},SpreadAngle={360,45},Texture="rbxassetid://11769843993",Transparency={{0,0,0},{1,0,0}},ZOffset=-0.5}
E[439]={Acceleration={0,1,0},Color={{0,0.2078,1,0.2353},{1,0.2078,1,0.2353}},Drag=7.5,Lifetime={1.5,2.6},LightEmission=1,LockedToPart=true,Name="WavyConfetti",Rate=3,RotSpeed={-10,10},Rotation={-360,360},Shape="Disc",Size={{0,0,0},{0.2,0.25,0.05},{0.4,0.3,0.05},{0.7,0.2,0.05},{1,0,0}},Speed={0,0},SpreadAngle={360,45},Texture="rbxassetid://11769843993",Transparency={{0,0,0},{1,0,0}},ZOffset=-0.5}
E[440]={Acceleration={0,1,0},Color={{0,1,0.6863,0.1843},{1,1,0.6863,0.1843}},Drag=7.5,Lifetime={1.5,2.6},LightEmission=1,LockedToPart=true,Name="WavyConfetti",Rate=3,RotSpeed={-10,10},Rotation={-360,360},Shape="Disc",Size={{0,0,0},{0.2,0.25,0.05},{0.4,0.3,0.05},{0.7,0.2,0.05},{1,0,0}},Speed={0,0},SpreadAngle={360,45},Texture="rbxassetid://11769843993",Transparency={{0,0,0},{1,0,0}},ZOffset=-0.5}
E[441]={Acceleration={0,-2.88,0},Color={{0,0.9333,0.6157,0.3373},{0.5623,0.9333,0.3451,0.4235},{1,0.9333,0.3451,0.4235}},Drag=3,Lifetime={1,2.4},Name="IceEmitter",Rate=15,RotSpeed={-130,140},Rotation={-180,165},Shape="Sphere",Size={{0,0.2602,0.0867},{1,0.2819,0.1301}},Speed={2.88,5.76},SpreadAngle={40,40},Texture="rbxassetid://18671876469",Transparency={{0,1,0},{0.1687,0.1257,0},{0.5184,0,0},{0.8896,0.0807,0},{1,1,0}},ZOffset=-1}
E[442]={Acceleration={0,-4.9766,0},Color={{0,0.9333,0.6157,0.3373},{0.5623,0.9333,0.3451,0.4235},{1,0.9333,0.3451,0.4235}},Drag=3,Lifetime={1,2.4},Name="IceEmitter",Rate=15,RotSpeed={-130,140},Rotation={-180,165},Shape="Sphere",Size={{0,0.4497,0.1499},{1,0.4872,0.2248}},Speed={4.9766,9.9533},SpreadAngle={40,40},Texture="rbxassetid://16879659749",Transparency={{0,1,0},{0.1687,0.1257,0},{0.5184,0,0},{0.8896,0.0807,0},{1,1,0}},ZOffset=-1}
E[443]={Acceleration={0,6.912,0},Color={{0,0.9333,0.6157,0.3373},{0.5623,0.9333,0.3451,0.4235},{1,0.9333,0.3451,0.4235}},Drag=6,EmissionDirection="Front",Lifetime={0.5,1.2},Name="StarEmitter",Rate=15,RotSpeed={-360,360},Rotation={-180,180},Size={{0,0.1301,0.052},{1,0.1561,0.1561}},Speed={5.184,13.824},SpreadAngle={180,180},Texture="rbxassetid://12872162107",Transparency={{0,1,0},{0.0399,0,0},{0.4539,0.05,0},{0.7708,0.2812,0},{1,1,0}}}
E[444]={Acceleration={0,0,0},Color={{0,1,0.3412,0.549},{1,1,0.3412,0.549}},Lifetime={0.5,1},LightEmission=1,Rate=4,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0915,1.4689,0},{0.2351,2.8814,0},{1,4.6328,0}},Speed={0.0708,0.0708},SpreadAngle={0,0},Texture="rbxassetid://14919880888",Transparency={{0,1,0},{0.0638,0.5557,0},{0.1641,0.4563,0},{0.5039,0.3373,0},{0.8268,0.6437,0},{1,1,0}},ZOffset=-2}
E[445]={Acceleration={0,0,0},Color={{0,1,0.749,0.4},{0.4516,1,0.3861,0.593},{1,1,0.3804,0.5961}},Lifetime={1,2},Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-180,180},Size={{0,1.5288,0},{0.2821,2.9218,0},{1,5.4358,0}},Speed={0.0078,0.0078},SpreadAngle={0,0},Texture="rbxassetid://76951334461630",TimeScale=0.6,Transparency={{0,0,0},{0.3553,0.0875,0},{0.5154,0.2688,0},{1,1,0}}}
E[446]={Acceleration={0,0,0},Color={{0,1,0.749,0.4},{0.4516,1,0.3861,0.593},{1,1,0.3804,0.5961}},Lifetime={1,2},Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-180,180},Size={{0,1.0192,0},{0.2821,1.9478,0},{1,3.6239,0}},Speed={0.0052,0.0052},SpreadAngle={0,0},Texture="rbxassetid://76951334461630",TimeScale=0.6,Transparency={{0,0,0},{0.3553,0.0875,0},{0.5154,0.2688,0},{1,1,0}}}
E[447]={Acceleration={0,0,0},Color={{0,1,0.749,0.4},{0.4516,1,0.3861,0.593},{1,1,0.3804,0.5961}},Lifetime={0.5,1},Name="water wave",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-1000,1000},Size={{0,1.4785,0},{1,5.0332,0}},Speed={0.0005,0.0005},SpreadAngle={0,0},Texture="rbxassetid://13992197350",TimeScale=0.6,Transparency={{0,0,0},{1,1,0}}}
E[448]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Drag=5,Lifetime={0.5,0.5},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="out",Rate=35,RotSpeed={-100,100},Rotation={-360,360},Size={{0,1,0},{1,0,0}},Speed={3.5,3.5},SpreadAngle={360,360},Texture="rbxassetid://7216852934",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[449]={Acceleration={0,0,0},Color={{0,1,0.6667,1},{1,1,0.6667,1}},Lifetime={0.5,0.5},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Shines",Rate=25,RotSpeed={-100,100},Rotation={-360,360},Size={{0,0.4375,0},{0.5005,0,0},{1,0.5,0}},Speed={0.25,0.25},SpreadAngle={360,360},Texture="rbxassetid://8214517543",Transparency={{0,1,0},{0.5,0.8,0},{1,1,0}},ZOffset=1}
E[450]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={0.35,0.35},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Spark",Rate=55,RotSpeed={-200,200},Rotation={-360,360},Size={{0,0.25,0},{1,0.375,0}},Speed={0.5,0.5},SpreadAngle={360,360},Texture="rbxassetid://4787159578",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-1}
E[451]={Acceleration={0,0.005,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={0.35,0.35},LightEmission=3,LightInfluence=1,LockedToPart=true,Name="Flame",Orientation="VelocityParallel",Rate=55,RotSpeed={-100,100},Rotation={-360,360},Size={{0,0.3,0},{1,0.5,0}},Speed={0.5,0.5},SpreadAngle={400,400},Texture="rbxassetid://8285438061",Transparency={{0,1,0},{0.1,0.5,0},{0.9,0.5,0},{1,1,0}},ZOffset=-1}
E[452]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={0.35,0.35},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Boom",Rate=55,RotSpeed={-200,200},Rotation={-360,360},Size={{0,0.625,0},{1,0.375,0}},Speed={0.5,0.5},SpreadAngle={360,360},Texture="rbxassetid://10741166746",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-1}
E[453]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Rate=4,RotSpeed={0,0},Rotation={0,0},Size={{0,4.25,0},{0.5,0,0},{1,3.375,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://1075864321",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-1}
E[454]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Drag=5,Lifetime={0.5,0.5},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="out",Rate=15,RotSpeed={-100,100},Rotation={-360,360},Size={{0,1,0},{1,0,0}},Speed={3.5,3.5},SpreadAngle={360,360},Texture="rbxassetid://7216852934",Transparency={{0,0,0},{1,0,0}},ZOffset=-1}
E[455]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={0.35,0.35},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Spark",Rate=35,RotSpeed={-200,200},Rotation={-360,360},Size={{0,0.25,0},{1,0.375,0}},Speed={0.5,0.5},SpreadAngle={360,360},Texture="rbxassetid://4787159578",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-1}
E[456]={Acceleration={0,0,0},Color={{0,1,0.6667,1},{1,1,0.6667,1}},Lifetime={0.5,0.5},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Shines",Rate=15,RotSpeed={-100,100},Rotation={-360,360},Size={{0,0.4375,0},{0.5005,0,0},{1,0.5,0}},Speed={0.25,0.25},SpreadAngle={360,360},Texture="rbxassetid://8214517543",Transparency={{0,1,0},{0.5,0.8,0},{1,1,0}},ZOffset=1}
E[457]={Acceleration={0,0.005,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={0.35,0.35},LightEmission=3,LightInfluence=1,LockedToPart=true,Name="Flame",Orientation="VelocityParallel",Rate=35,RotSpeed={-100,100},Rotation={-360,360},Size={{0,0.3,0},{1,0.5,0}},Speed={0.5,0.5},SpreadAngle={400,400},Texture="rbxassetid://8285438061",Transparency={{0,1,0},{0.1,0.5,0},{0.9,0.5,0},{1,1,0}},ZOffset=-1}
E[458]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={0.35,0.35},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Boom",Rate=35,RotSpeed={-200,200},Rotation={-360,360},Size={{0,0.625,0},{1,0.375,0}},Speed={0.5,0.5},SpreadAngle={360,360},Texture="rbxassetid://10741166746",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-1}
E[459]={Acceleration={0,0,0},Color={{0,0.3059,0.8471,0.8471},{1,0.3059,0.8471,0.8471}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="curve",Orientation="VelocityPerpendicular",Rate=50,RotSpeed={-200,200},Rotation={-360,360},Size={{0,0,0},{1,4.3125,0}},Speed={0.01,0.01},SpreadAngle={1,1},Texture="rbxassetid://11973936966",Transparency={{0,1,0},{0.4861,0.3938,0},{1,1,0}}}
E[460]={Acceleration={0,0,0},Color={{0,0.3059,0.8471,0.8471},{1,0.3059,0.8471,0.8471}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="curve",Orientation="VelocityPerpendicular",Rate=50,RotSpeed={-200,200},Rotation={-360,360},Size={{0,0,0},{1,4.3125,0}},Speed={0.01,0.01},SpreadAngle={1,1},Texture="rbxassetid://1084996536",Transparency={{0,1,0},{0.4861,0.3938,0},{1,1,0}}}
E[461]={Acceleration={0,0,0},Color={{0,0.3961,0.9882,1},{1,0.3961,0.9882,1}},Drag=1,Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="big star",Orientation="VelocityPerpendicular",Rate=30,RotSpeed={0,0},Rotation={0,0},Shape="Disc",Size={{0,0,0},{1,6.3125,0}},Speed={0.1,0.1},SpreadAngle={0.001,0.001},Texture="rbxassetid://14590086212",Transparency={{0,1,0},{0.4987,0.7437,0},{1,1,0}},ZOffset=0.001}
E[462]={Acceleration={0,0,0},Color={{0,0.502,1,0.9412},{1,0.502,1,0.9412}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="vng",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,4.9225,0},{1,10,0}},Speed={0.01,0.01},SpreadAngle={0.001,0.001},Texture="rbxassetid://8214519968",Transparency={{0,1,0},{0.4794,0.7875,0},{1,1,0}},ZOffset=-0.001}
E[463]={Acceleration={0,0,0},Color={{0,0.502,1,0.9412},{1,0.502,1,0.9412}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="vng",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,4.9225,0},{1,10,0}},Speed={0.01,0.01},SpreadAngle={180,180},Texture="rbxassetid://8214519968",Transparency={{0,1,0},{0.4748,0.8625,0},{0.8274,1,0},{1,1,0}}}
E[464]={Acceleration={0,0,0},Color={{0,0.4667,1,1},{1,0.4667,1,1}},Drag=3,Lifetime={0.6,1.2},LightEmission=1,Name="dots",Rate=30,RotSpeed={-150,150},Rotation={-360,360},Size={{0,0,0},{0.1969,0.1994,0},{1,0,0}},Speed={6.3812,6.3812},SpreadAngle={360,360},Texture="rbxassetid://16171528032",TimeScale=0.15,Transparency={{0,0,0},{1,0,0}},ZOffset=0.4}
E[465]={Acceleration={0,0,0},Color={{0,0.3843,1,0.8784},{1,0.3843,1,0.8784}},Drag=55,Lifetime={0.1,0.34},LightEmission=1,Name="6",RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.2228,0.5625,0},{0.48,0,0},{0.7347,0.625,0},{1,0,0}},Speed={25,50},SpreadAngle={360,-360},Texture="rbxassetid://16009847884",Transparency={{0,0,0},{1,0,0}},ZOffset=3}
E[466]={Acceleration={0,0,0},Color={{0,0.4667,1,0.9569},{1,0.4667,1,0.9569}},Drag=1,Lifetime={1,1},LightEmission=0.45,LockedToPart=true,Name="big star",RotSpeed={0,0},Rotation={0,0},Shape="Disc",Size={{0,0.6,0},{1,0.6,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=6899689159",Transparency={{0,1,0},{0.4987,0.7437,0},{1,1,0}},ZOffset=3}
E[467]={Acceleration={0,0,0},Color={{0,0.6118,0.9922,1},{1,0.6118,0.9922,1}},Drag=2,Lifetime={1,1.4},LightEmission=1,LockedToPart=true,Name="2",RotSpeed={0,0},Rotation={-360,360},Size={{0,2.3125,0},{1,3.875,0}},Speed={2,3},SpreadAngle={360,360},Texture="rbxassetid://11163755167",Transparency={{0,1,0},{0.496,0.9312,0},{1,1,0}},ZOffset=-2}
E[468]={Acceleration={0,0,0},Color={{0,0.4392,1,0.9608},{1,0.4392,1,0.9608}},Drag=4,Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="1",Rate=15,RotSpeed={0,0},Rotation={-360,360},Size={{0,0.3,0.3},{1,0.3,0.3}},Speed={8,12},SpreadAngle={360,360},Texture="rbxassetid://11137599166",Transparency={{0,1,0},{0.4186,1,0},{0.4751,0.7688,0},{1,1,0}}}
E[469]={Acceleration={0,0,0},Color={{0,0.5765,0.9451,1},{1,0.5765,0.9451,1}},Drag=2,Lifetime={1,1.4},LightEmission=1,LockedToPart=true,Name="3",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={0,0},Rotation={-360,360},Size={{0,1.1875,0},{1,3.625,0}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://14198091244",Transparency={{0,1,0},{0.4974,0.8125,0},{1,1,0}}}
E[470]={Acceleration={0,7,0},Color={{0,0.6039,0.1176,1},{1,0.6039,0.1176,1}},Drag=10,EmissionDirection="Right",Lifetime={1.85,2.45},LightEmission=10,LockedToPart=true,Name="Stars",Orientation="FacingCameraWorldUp",Rate=5,RotSpeed={-20,20},Rotation={0,0},Shape="Disc",Size={{0,0,0},{0.3799,0,0},{0.485,0.5,0},{0.83,0.5,0},{1,0,0}},Speed={9,20},SpreadAngle={0,180},Texture="rbxassetid://7216849703",Transparency={{0,1,0},{0.1822,0,0},{0.2149,0.7688,0},{0.2956,0.7375,0},{0.3237,0,0},{0.5014,0,0},{0.5277,0.625,0},{0.6056,0.6687,0},{0.6473,0,0},{0.7987,0,0},{1,1,0}}}
E[471]={Acceleration={0,1,0},Color={{0,1,1,1},{1,1,1,1}},Drag=2,EmissionDirection="Right",Lifetime={1.85,2.45},LightEmission=10,Name="Specs",Rate=35,RotSpeed={0,0},Rotation={-180,180},Shape="Disc",Size={{0,0.2,0},{0.411,0.2,0},{1,0,0}},Speed={1,5},SpreadAngle={0,180},Texture="rbxassetid://7216849215",Transparency={{0,1,0},{0.1822,0,0},{0.2149,0.7688,0},{0.2956,0.7375,0},{0.3237,0,0},{0.5014,0,0},{0.5277,0.625,0},{0.6056,0.6687,0},{0.6473,0,0},{0.7987,0,0},{1,1,0}}}
E[472]={Acceleration={0,0,0},Color={{0,0.7843,0,1},{0.5786,0.3718,0.152,1},{1,0,0.6,1}},Lifetime={2,2},LightEmission=0.15,LightInfluence=1,LockedToPart=true,Name="Pulse",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={25,50},Rotation={-180,180},Size={{0,2.6875,0},{0.7053,2.5625,0},{0.8803,3.5,0},{1,4.625,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://196969716",Transparency={{0,1,0},{0.1378,0.6437,0},{0.5911,0.4688,0},{0.8422,0.2125,0},{1,1,0}}}
E[473]={Acceleration={0,0,0},Color={{0,0.2824,0.0627,1},{1,0.2824,0.0627,1}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Middle Star",Orientation="VelocityParallel",Rate=1,RotSpeed={60,60},Rotation={45,45},Size={{0,4,0},{1,4,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="rbxassetid://7216848832",Transparency={{0,1,0},{0.1245,0.2812,0},{0.4981,0,0},{0.873,0.2562,0},{1,1,0}}}
E[474]={Acceleration={0,0,0},Color={{0,0.5294,0.1451,1},{1,0.0784,0.6314,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Ambient",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={30,30},Rotation={-90,90},Size={{0,0,0},{0.0299,2.6875,0},{0.7011,1.625,0},{1,0.75,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5098383956",Transparency={{0,1,0},{0.0672,1,0},{0.3263,0.9125,0},{0.5455,0.9,0},{0.8804,0.9688,0},{1,1,0}}}
E[475]={Acceleration={0,0,0},Color={{0,0.4706,0.1176,1},{0.2712,0.4294,0.1616,1},{1,0.0667,0.549,1}},Lifetime={5,5},LightEmission=1,LockedToPart=true,Name="Ambient",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.0286,3.125,0},{0.7123,1.8125,0},{1,1.125,0}},Speed={0.001,0.001},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=5098383956",Transparency={{0,1,0},{0.0672,1,0},{0.2889,0.8313,0},{0.5741,0.8438,0},{0.8991,0.9062,0},{1,1,0}}}
E[476]={Acceleration={0,3,0},Color={{0,0.4078,0.1137,1},{0.3834,0.383,0.1433,1},{1,0.0392,0.5529,1}},Drag=1,Lifetime={3,3},LightEmission=1,LockedToPart=true,Name="Wind Main2",Orientation="VelocityPerpendicular",Rate=4,RotSpeed={125,195},Rotation={-360,360},Size={{0,1.375,0.5},{1,3.5625,0.5}},Speed={1,1},SpreadAngle={25,35},Texture="rbxassetid://11973936966",Transparency={{0,1,0},{0.3073,0.4312,0},{0.5141,0.275,0},{1,1,0}}}
E[477]={Acceleration={0,1,0},Color={{0,0.5882,0.0078,1},{0.2729,0.5039,0.1,1},{1,0,0.651,1}},Lifetime={1,1.5},LightEmission=1,LockedToPart=true,Name="FlipbookLightning",Orientation="FacingCameraWorldUp",Rate=6,RotSpeed={0,0},Rotation={-360,360},ShapePartial=5,Size={{0,1.7,0},{1,1.7,0}},Speed={0.0333,0.0333},SpreadAngle={360,360},Texture="rbxassetid://11564576961",Transparency={{0,0,0},{1,0,0}}}
E[478]={Acceleration={0,0,0},Color={{0,0.3294,0.0392,0.6157},{0.1623,0.3294,0.0392,0.6157},{1,0,0.6196,0.8824}},Drag=12,EmissionDirection="Front",Lifetime={1,2},LightEmission=5,Name="DustNew",Rate=25,RotSpeed={-40,40},Rotation={-360,360},Size={{0,0.8424,0.2237},{0.4617,1.7148,0.1992},{1,2.0301,0.172}},Speed={0.2,0.3},SpreadAngle={0,180},Texture="rbxassetid://11402221943",TimeScale=0.5,Transparency={{0,1,0},{0.4994,0.8562,0.1438},{1,1,0}}}
E[479]={Acceleration={0,0,0},Color={{0,0.4706,0.0392,1},{0.4611,0.1748,0.1602,1},{1,0.0392,0.2157,1}},Lifetime={0.35,0.35},LightEmission=0.45,LockedToPart=true,Name="Impact2D",Orientation="VelocityPerpendicular",Rate=15,RotSpeed={0,0},Rotation={-180,180},Size={{0,0,0},{0.0996,1.6875,0},{0.6775,1.6875,0},{1,1.5625,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16626206177",Transparency={{0,1,0},{0.2276,0,0},{0.4814,0,0},{0.7244,0.6875,0},{1,1,0}}}
E[480]={Acceleration={0,0,0},Color={{0,0.4706,0.0392,1},{0.4611,0.1748,0.1602,1},{1,0.0392,0.2157,1}},Lifetime={0.15,0.25},LightEmission=0.5,LockedToPart=true,Name="Impact",Orientation="VelocityPerpendicular",Rate=35,RotSpeed={0,0},Rotation={-45,-45},Size={{0,0,0},{0.0959,1.4375,0},{0.6725,2,0},{1,1.6875,0}},Speed={0.01,0.01},SpreadAngle={90,90},Texture="rbxassetid://16626206177",Transparency={{0,1,0},{0.2276,0,0},{0.4814,0,0},{0.7244,0.6875,0},{1,1,0}}}
E[481]={Acceleration={0,0,0},Color={{0,0.5882,0.0078,1},{0.5147,0.2442,0.0156,1},{1,0.0078,0.1882,1}},Lifetime={2,2},LightEmission=0.7,LightInfluence=1,LockedToPart=true,Name="Pulse",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={25,50},Rotation={-180,180},Size={{0,1.4375,0},{0.7011,1.4375,0},{0.8917,1.5625,0},{1,2.1875,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://196969716",Transparency={{0,1,0},{0.1378,0.6437,0},{0.5911,0.4688,0},{0.8422,0.2125,0},{1,1,0}}}
E[482]={Acceleration={0,0,0},Color={{0,0.4706,0.0392,1},{0.7047,0.1748,0.1602,1},{1,0.0392,0.2157,1}},Drag=1,Lifetime={1,1},LightEmission=0.85,LockedToPart=true,Name="Stars",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0.4,0},{0.572,0.4,0},{1,0,0}},Speed={2,2},SpreadAngle={90,90},Texture="rbxassetid://7216848960",Transparency={{0,1,0},{0.3019,0,0},{0.806,0,0},{1,1,0}}}
E[483]={Acceleration={0,0,0},Color={{0,0.5647,0.7333,1},{0.5156,0.902,0.902,0.902},{1,0.6196,0.6902,1}},Drag=5,Lifetime={2,2},LightEmission=0.4,LightInfluence=1,Rate=10,RotSpeed={3,3},Rotation={5,5},Size={{0,1,0},{1,1,0}},Speed={5,5},SpreadAngle={180,180},Texture="rbxassetid://14197120140",Transparency={{0,0,0},{1,0,0}}}
E[484]={Acceleration={0,0,0},Color={{0,1,0,0.0157},{0.5,0.8745,1,0.5294},{1,0.1176,0,1}},Drag=3.5,Lifetime={3.5,3.5},LightEmission=0.5,LightInfluence=1,Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.2032,0.5625,0},{0.2456,1.25,0},{0.2855,0.6875,0},{0.4863,0.8125,0},{0.5012,3.25,0.875},{0.5162,0.8125,0},{0.6908,0.5,0},{0.7219,1.125,0},{0.7569,0.375,0},{1,0,0}},Speed={8,8},SpreadAngle={180,180},Texture="rbxassetid://14590086212",Transparency={{0,0,0},{1,0,0}}}
E[485]={Acceleration={0,0,0},Color={{0,1,0,0.0157},{1,1,1,1}},Drag=5,Lifetime={3,3},LightEmission=1,LightInfluence=1,Rate=1,RotSpeed={0,0},Rotation={0,0},Size={{0,1.8125,0},{0.0374,1.375,0},{0.12,2,0},{0.5412,1.25,0},{0.5848,0.5625,0},{1,0,0}},Speed={10,10},SpreadAngle={55,55},Texture="rbxassetid://17426863133",Transparency={{0,1,0},{0.1746,1,0},{0.2244,0.0062,0},{0.4501,1,0},{1,1,0}}}
E[486]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Drag=3,Lifetime={7,7},LightEmission=0.9,LightInfluence=1,Rate=0.3,RotSpeed={0,0},Rotation={0,0},Size={{0,0.4375,0},{1,1.5,0}},Speed={4,4},SpreadAngle={90,90},Texture="http://www.roblox.com/asset/?id=12800350244",Transparency={{0,0,0},{0.1958,0,0},{0.4289,0,0},{0.5536,1,0},{1,1,0}}}
E[487]={Acceleration={0,0,0},Color={{0,1,0.749,0},{0.5173,1,1,1},{1,1,1,0}},Drag=3,Lifetime={5,5},LightEmission=1,LightInfluence=1,LockedToPart=true,Rate=9,RotSpeed={0,0},Rotation={0,0},Size={{0,1,0},{1,1,0}},Speed={5,5},SpreadAngle={90,90},Texture="http://www.roblox.com/asset/?id=12800312727",Transparency={{0,0,0},{0.4489,0,0},{0.7855,1,0},{1,1,0}}}
E[488]={Acceleration={0,0,0},Color={{0,1,0.7765,0.4667},{1,1,0.7765,0.4667}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Circle",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={0,0},Rotation={-360,360},Size={{0,4.825,0},{1,9.0209,0}},Speed={0.0727,0.0727},SpreadAngle={0.01,0.01},Texture="rbxassetid://10558425570",Transparency={{0,1,0},{0.4914,0.5437,0},{1,1,0}},ZOffset=0.006}
E[489]={Acceleration={0,0,0},Color={{0,1,1,0.3843},{1,1,1,0.3843}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="PulseRing",Orientation="VelocityPerpendicular",Rate=2,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.0787,2.1491,0},{0.2561,4.6587,0},{1,8.5694,0}},Speed={0.0073,0.0073},SpreadAngle={0.01,0.01},Texture="rbxassetid://14762708319",TimeScale=0.4,Transparency={{0,1,0},{0.1512,0,0},{0.8952,0,0},{1,1,0}},ZOffset=0.003}
E[490]={Acceleration={0,0,0},Color={{0,1,0.7412,0.2941},{1,1,0.7412,0.2941}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.6671,0,0},{1,20.05,0}},Speed={0.0727,0.0727},SpreadAngle={0.01,0.01},Texture="rbxassetid://8037777212",TimeScale=0.7,Transparency={{0,1,0},{0.508,0,0},{1,1,0}},ZOffset=0.002}
E[491]={Acceleration={0,0,0},Color={{0,1,0.6627,0.3255},{1,1,0.6627,0.3255}},Lifetime={1,1},LockedToPart=true,Orientation="VelocityPerpendicular",Rate=30,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,14.254,0}},Speed={0.0727,0.0727},SpreadAngle={0.01,0.01},Texture="rbxassetid://12385813444",Transparency={{0,1,0},{0.4927,0.6625,0},{1,1,0}},ZOffset=-0.001}
E[492]={Acceleration={0,0,0},Color={{0,1,0.6627,0.3255},{1,1,0.6627,0.3255}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=15,RotSpeed={0,0},Rotation={-360,360},Size={{0,1.2263,0},{1,17.128,0}},Speed={0.0727,0.0727},SpreadAngle={0.01,0.01},Texture="rbxassetid://12385813444",Transparency={{0,1,0},{0.4927,0.6625,0},{1,1,0}}}
E[493]={Acceleration={0,0,0},Color={{0,1,0.7412,0.2941},{1,1,0.7412,0.2941}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=15,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,16.868,0}},Speed={0.3634,0.7267},SpreadAngle={0.01,0.01},Texture="rbxassetid://9281305957",TimeScale=0.7,Transparency={{0,1,0},{0.5027,0.675,0},{1,1,0}},ZOffset=0.001}
E[494]={Acceleration={0,0,0},Color={{0,1,0.7765,0.4667},{1,1,0.7765,0.4667}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Star",Rate=25,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.6671,0,0},{1,8.5826,0}},Speed={0.0727,0.0727},SpreadAngle={0,0},Texture="rbxassetid://8037777212",TimeScale=0.7,Transparency={{0,1,0},{0.508,0,0},{1,1,0}},ZOffset=0.002}
E[495]={Acceleration={0,0,0},Color={{0,0.4549,0.3373,0.2392},{1,0.4549,0.3373,0.2392}},Lifetime={1,1},LockedToPart=true,Name="Star",Rate=25,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.6321,2.5416,0},{1,8.5826,0}},Speed={0.0727,0.0727},SpreadAngle={0,0},Texture="rbxassetid://8037777212",TimeScale=0.7,Transparency={{0,1,0},{0.508,0,0},{1,1,0}},ZOffset=0.001}
E[496]={Acceleration={0,0,0},Color={{0,1,0.8824,0.4118},{1,1,0.8824,0.4118}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Rate=10,RotSpeed={0,0},Rotation={-360,360},Size={{0,1.0088,0},{1,8.1793,0}},Speed={0,0},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=13712002536",Transparency={{0,1,0},{0.4992,0,0},{1,1,0}}}
E[497]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="rainbow",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,2.9068,0},{1,2.9068,0}},Speed={0.0007,0.0007},SpreadAngle={0,0},Texture="rbxassetid://14738257845",Transparency={{0,1,0},{0.4967,0.4937,0.01},{1,1,0}}}
E[498]={Acceleration={0,0,0},Color={{0,1,0.7765,0.4667},{1,1,0.7765,0.4667}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Circle",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,5.0415,0}},Speed={0.0727,0.0727},SpreadAngle={360,360},Texture="rbxassetid://10558425570",TimeScale=0.7,Transparency={{0,1,0},{0.508,0,0},{1,1,0}},ZOffset=0.002}
E[499]={Acceleration={0,0,0},Color={{0,0.2431,0.1373,0.0431},{1,0.2431,0.1373,0.0431}},Drag=10,Lifetime={0.5,0.5},LightEmission=1,LightInfluence=1,Name="4",Rate=4,RotSpeed={-40,40},Rotation={-180,180},Size={{0,1.4534,0},{1,5.1778,0}},Speed={29.795,29.795},SpreadAngle={40,40},Texture="rbxassetid://13083885853",TimeScale=0.7,Transparency={{0,0.475,0},{1,0.8438,0}},ZOffset=2}
E[500]={Acceleration={0,0,0},Color={{0,0.2431,0.1373,0.0431},{1,0.2431,0.1373,0.0431}},Drag=10,Lifetime={0.5,0.5},LightEmission=1,LightInfluence=1,Name="1",Rate=21,RotSpeed={0,0},Rotation={-180,180},Size={{0,1.4534,0},{1,5.1778,0}},Speed={45.782,45.782},SpreadAngle={90,90},Texture="rbxassetid://13083885853",TimeScale=0.7,Transparency={{0,0.475,0},{1,0.8438,0}},ZOffset=1}
E[501]={Acceleration={0,0,0},Color={{0,1,1,1},{1,1,1,1}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="rainbow",Rate=5,RotSpeed={0,0},Rotation={-90,-90},Size={{0,8.7204,0},{1,8.7204,0}},Speed={0.0007,0.0007},SpreadAngle={0,0},Texture="rbxassetid://14738257845",Transparency={{0,1,0},{0.4934,0.6875,0.01},{1,1,0}}}
E[502]={Acceleration={0,39.969,0},Color={{0,1,0.8314,0.2196},{1,1,0.8314,0.2196}},Drag=3.9,Lifetime={0.5,1},LightEmission=1,LightInfluence=1,Name="1Specs",Rate=100,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.2487,0.4996,0.3949},{1,0,0}},Speed={10.9,18.168},SpreadAngle={-360,360},Texture="http://www.roblox.com/asset/?id=8926705013",TimeScale=0.4,Transparency={{0,0,0},{1,0,0}},ZOffset=1.5}
E[503]={Acceleration={0,39.969,0},Color={{0,1,0.8314,0.2196},{1,1,0.8314,0.2196}},Drag=3.9,Lifetime={0.5,1},LightEmission=1,LightInfluence=1,Name="Lông",Rate=100,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.2493,0.4088,0.3949},{1,0,0}},Speed={10.9,18.168},SpreadAngle={-360,360},Texture="http://www.roblox.com/asset/?id=265788038",TimeScale=0.4,Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[504]={Acceleration={0,0,0},Color={{0,1,0.8784,0.4471},{1,1,0.8784,0.4471}},EmissionDirection="Front",Lifetime={0.2,0.575},LightEmission=1,LockedToPart=true,Name="Wind",Orientation="VelocityPerpendicular",Rate=60,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.2434,2.0438,0},{1,8.8542,3.2632}},Speed={0.0034,0.0034},SpreadAngle={-360,360},Texture="rbxassetid://10176632695",TimeScale=0.4,Transparency={{0,1,0},{0.254,0.9375,0},{1,1,0}}}
E[505]={Acceleration={0,0,0},Color={{0,0.8863,0.4745,0},{1,0.8863,0.4745,0}},Lifetime={3,6},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=2,RotSpeed={-25,25},Rotation={-360,360},Size={{0,0,4},{0.1,5.2917,4},{0.2,8.1651,4},{0.3,9.7866,4},{0.4,10.757,4},{0.5,11.379,4},{0.6,11.814,4},{0.7,12.15,4},{0.8,12.441,4},{0.9,12.718,4},{1,13,4}},Speed={0.01,0.01},SpreadAngle={30,30},Texture="rbxassetid://16229809160",Transparency={{0,1,0},{0.3574,0.8894,0.0603},{1,1,0}},ZOffset=-0.01}
E[506]={Acceleration={0,0,0},Color={{0,0.8863,0.4745,0},{1,0.8863,0.4745,0}},EmissionDirection="Front",Lifetime={3,6},LightEmission=-5,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=6,RotSpeed={-25,25},Rotation={-360,360},Size={{0,0,2},{0.1,2.8494,2},{0.2,4.3966,2},{0.3,5.2697,2},{0.4,5.7922,2},{0.5,6.1273,2},{0.6,6.3613,2},{0.7,6.5425,2},{0.8,6.6991,2},{0.9,6.8481,2},{1,7,2}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://16277072896",Transparency={{0,1,0},{0.1902,0.9397,0.0352},{1,1,0}},ZOffset=-5}
E[507]={Acceleration={0,0,0},Color={{0,0.8863,0.4745,0},{1,0.8863,0.4745,0}},EmissionDirection="Front",Lifetime={3,6},LightEmission=-1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=6,RotSpeed={-25,25},Rotation={-360,360},Size={{0,0,2},{0.1,2.8494,2},{0.2,4.3966,2},{0.3,5.2697,2},{0.4,5.7922,2},{0.5,6.1273,2},{0.6,6.3613,2},{0.7,6.5425,2},{0.8,6.6991,2},{0.9,6.8481,2},{1,7,2}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://16229899682",Transparency={{0,1,0},{0.1933,0.9296,0.0352},{1,1,0}},ZOffset=-5}
E[508]={Acceleration={0,0,0},Color={{0,1,0.549,0},{1,1,0.549,0}},Lifetime={0.7,1.5},LightEmission=1,LockedToPart=true,Name="Break",Orientation="VelocityParallel",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0.8191,0.3072},{1,1.6724,0.4437}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16200762321",Transparency={{0,1,0},{0.5,0.2312,0.0854},{1,1,0}}}
E[509]={Acceleration={0,0.2,0},Color={{0,1,0.549,0},{1,1,0.549,0}},Drag=3,EmissionDirection="Left",Lifetime={1.5,2.4},LightEmission=1,LockedToPart=true,Name="Stars",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.4448,0.2048,0.1},{1,0,0}},Speed={1,3},SpreadAngle={360,360},Texture="rbxassetid://16241095388",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[510]={Acceleration={0,0,0},Color={{0,1,0.549,0},{1,1,0.549,0}},Lifetime={0.7,1.5},LightEmission=1,LockedToPart=true,Name="Break",Orientation="VelocityParallel",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0.6143,0.3072},{1,1.2628,0.4437}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16200762321",Transparency={{0,1,0},{0.5,0.2312,0.0854},{1,1,0}}}
E[511]={Acceleration={0,0,0},Color={{0,1,0.7843,0},{1,1,0.7843,0}},Lifetime={0.7,1.5},LightEmission=1,LockedToPart=true,Name="Break",Orientation="VelocityParallel",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0.6143,0.3072},{1,1.2628,0.4437}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16200762321",Transparency={{0,1,0},{0.5,0.2312,0.0854},{1,1,0}}}
E[512]={Acceleration={0,0.2,0},Color={{0,1,0.749,0},{1,1,0.749,0}},Drag=3,EmissionDirection="Left",Lifetime={1.5,2.4},LightEmission=1,LockedToPart=true,Name="Stars",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.4448,0.2048,0.1},{1,0,0}},Speed={1,3},SpreadAngle={360,360},Texture="rbxassetid://16241095388",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[513]={Acceleration={0,0,0},Color={{0,1,0.549,0},{1,1,0.549,0}},Lifetime={2,4},LightEmission=-1,LockedToPart=true,Name="DarkerSpiral",Orientation="VelocityPerpendicular",Rate=4,RotSpeed={15,30},Rotation={-360,360},Size={{0,10,0},{1,10,0}},Speed={0.015,0.015},SpreadAngle={0,0},Texture="rbxassetid://16229899682",Transparency={{0,1,0},{0.4908,0.8291,0.0704},{1,1,0}},ZOffset=0.1}
E[514]={Acceleration={0,0.2,0},Color={{0,1,0.549,0},{1,1,0.549,0}},Drag=3,EmissionDirection="Left",Lifetime={2,4},LightEmission=1,Name="Stars",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.445,0.1,0.05},{1,0,0}},Speed={5,15},SpreadAngle={10,360},Texture="rbxassetid://16229899682",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[515]={Acceleration={0,0.2,0},Color={{0,1,0.549,0},{1,1,0.549,0}},Drag=3,EmissionDirection="Left",Lifetime={1.5,2.4},LightEmission=1,Name="Stars",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.445,0.3,0.1},{1,0,0}},Speed={5,10},SpreadAngle={10,360},Texture="rbxassetid://16241095388",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[516]={Acceleration={0,0,0},Color={{0,1,0.549,0},{1,1,0.549,0}},Lifetime={2,4},LightEmission=1,LockedToPart=true,Name="Light",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={15,30},Rotation={-360,360},Size={{0,1.8089,0.9898},{1,6.8601,0.9898}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://16229723331",Transparency={{0,1,0},{0.2086,0.9246,0.0512},{1,1,0}},ZOffset=0.2}
E[517]={Acceleration={0,0,0},Color={{0,1,0.549,0},{1,1,0.549,0}},Lifetime={2,4},LightEmission=-1,LockedToPart=true,Name="DarkerSpiral",Orientation="VelocityPerpendicular",Rate=8,RotSpeed={15,30},Rotation={-360,360},Size={{0,10,0},{1,10,0}},Speed={0.015,0.015},SpreadAngle={0,0},Texture="rbxassetid://15088631885",Transparency={{0,1,0},{0.1687,0.9209,0.0233},{1,1,0}},ZOffset=0.1}
E[518]={Acceleration={0,0,0},Color={{0,1,0.549,0},{1,1,0.549,0}},Lifetime={2,4},LightEmission=1,LockedToPart=true,Name="Light",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={15,30},Rotation={-360,360},Size={{0,1.8089,0.9898},{1,6.8601,0.9898}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://16276836151",Transparency={{0,1,0},{0.2086,0.9246,0.0512},{1,1,0}},ZOffset=0.2}
E[519]={Acceleration={0,0,0},Color={{0,0.7725,0.6118,0.0314},{1,0.7725,0.6118,0.0314}},EmissionDirection="Front",Lifetime={0.5,0.7},LightEmission=1,LockedToPart=true,Name="Eye",Rate=10,RotSpeed={0,0},Rotation={0,0},Size={{0,2,0},{1,2,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16276470522",Transparency={{0,1,0},{0.5,0,0},{1,1,0}}}
E[520]={Acceleration={0,0,0},Color={{0,0.7725,0.6118,0.0314},{1,0.7725,0.6118,0.0314}},EmissionDirection="Front",Lifetime={0.5,0.7},LockedToPart=true,Name="Eye",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,4,0},{1,4,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16241095388",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-0.1}
E[521]={Acceleration={0,0,0},Color={{0,0.5333,0.3882,0.0157},{1,0.5333,0.3882,0.0157}},EmissionDirection="Front",Lifetime={0.5,0.7},LightEmission=1,LockedToPart=true,Name="Eye",Rate=10,RotSpeed={0,0},Rotation={30,30},Size={{0,0.5,0},{1,0.5,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16276898745",Transparency={{0,1,0},{0.5,0,0},{1,1,0}}}
E[522]={Acceleration={0,0,0},Color={{0,0.5333,0.3882,0.0157},{1,0.5333,0.3882,0.0157}},EmissionDirection="Front",Lifetime={0.5,0.7},LockedToPart=true,Name="Eye",Rate=10,RotSpeed={0,0},Rotation={30,30},Size={{0,0.6,0},{1,0.6,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16276898745",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-0.1}
E[523]={Acceleration={0,0,0},Color={{0,0.102,0.298,1},{1,0.102,0.298,1}},Lifetime={3,6},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=2,RotSpeed={-25,25},Rotation={-360,360},Size={{0,0,4},{0.1,5.2917,4},{0.2,8.1651,4},{0.3,9.7866,4},{0.4,10.757,4},{0.5,11.379,4},{0.6,11.814,4},{0.7,12.15,4},{0.8,12.441,4},{0.9,12.718,4},{1,13,4}},Speed={0.01,0.01},SpreadAngle={30,30},Texture="rbxassetid://16229809160",Transparency={{0,1,0},{0.3574,0.8894,0.0603},{1,1,0}},ZOffset=-0.01}
E[524]={Acceleration={0,0,0},Color={{0,0.0824,0.0902,0.3882},{1,0.0824,0.0902,0.3882}},EmissionDirection="Front",Lifetime={3,6},LightEmission=-5,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=6,RotSpeed={-25,25},Rotation={-360,360},Size={{0,0,2},{0.1,2.8494,2},{0.2,4.3966,2},{0.3,5.2697,2},{0.4,5.7922,2},{0.5,6.1273,2},{0.6,6.3613,2},{0.7,6.5425,2},{0.8,6.6991,2},{0.9,6.8481,2},{1,7,2}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://16277072896",Transparency={{0,1,0},{0.1902,0.9397,0.0352},{1,1,0}},ZOffset=-5}
E[525]={Acceleration={0,0,0},Color={{0,0.0745,0.0431,0.1725},{1,0.0745,0.0431,0.1725}},EmissionDirection="Front",Lifetime={3,6},LightEmission=-1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=6,RotSpeed={-25,25},Rotation={-360,360},Size={{0,0,2},{0.1,2.8494,2},{0.2,4.3966,2},{0.3,5.2697,2},{0.4,5.7922,2},{0.5,6.1273,2},{0.6,6.3613,2},{0.7,6.5425,2},{0.8,6.6991,2},{0.9,6.8481,2},{1,7,2}},Speed={0.01,0.01},SpreadAngle={360,360},Texture="rbxassetid://16229899682",Transparency={{0,1,0},{0.1933,0.9296,0.0352},{1,1,0}},ZOffset=-5}
E[526]={Acceleration={0,0,0},Color={{0,0.0902,0.1373,1},{1,0.0902,0.1373,1}},Lifetime={0.7,1.5},LightEmission=1,LockedToPart=true,Name="Break",Orientation="VelocityParallel",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0.8191,0.3072},{1,1.6724,0.4437}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16200762321",Transparency={{0,1,0},{0.5,0.2312,0.0854},{1,1,0}}}
E[527]={Acceleration={0,0.2,0},Color={{0,0.3059,0.4314,1},{1,0.3059,0.4314,1}},Drag=3,EmissionDirection="Left",Lifetime={1.5,2.4},LightEmission=1,LockedToPart=true,Name="Stars",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.4448,0.2048,0.1},{1,0,0}},Speed={1,3},SpreadAngle={360,360},Texture="rbxassetid://16241095388",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[528]={Acceleration={0,0,0},Color={{0,0.0902,0.1373,1},{1,0.0902,0.1373,1}},Lifetime={0.7,1.5},LightEmission=1,LockedToPart=true,Name="Break",Orientation="VelocityParallel",Rate=7,RotSpeed={0,0},Rotation={0,0},Size={{0,0.6143,0.3072},{1,1.2628,0.4437}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16200762321",Transparency={{0,1,0},{0.5,0.2312,0.0854},{1,1,0}}}
E[529]={Acceleration={0,0,0},Color={{0,0.1255,0.1608,0.2745},{1,0.1255,0.1608,0.2745}},Lifetime={2,4},LightEmission=-1,LockedToPart=true,Name="DarkerSpiral",Orientation="VelocityPerpendicular",Rate=4,RotSpeed={15,30},Rotation={-360,360},Size={{0,10,0},{1,10,0}},Speed={0.015,0.015},SpreadAngle={0,0},Texture="rbxassetid://16229899682",Transparency={{0,1,0},{0.4908,0.8291,0.0704},{1,1,0}},ZOffset=0.1}
E[530]={Acceleration={0,0.2,0},Color={{0,0.2784,0.5569,1},{1,0.2784,0.5569,1}},Drag=3,EmissionDirection="Left",Lifetime={2,4},LightEmission=1,Name="Stars",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.445,0.1,0.05},{1,0,0}},Speed={5,15},SpreadAngle={10,360},Texture="rbxassetid://16229899682",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[531]={Acceleration={0,0.2,0},Color={{0,0.2784,0.5569,1},{1,0.2784,0.5569,1}},Drag=3,EmissionDirection="Left",Lifetime={1.5,2.4},LightEmission=1,Name="Stars",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.445,0.3,0.1},{1,0,0}},Speed={5,10},SpreadAngle={10,360},Texture="rbxassetid://16241095388",Transparency={{0,0,0},{1,0,0}},ZOffset=1}
E[532]={Acceleration={0,0,0},Color={{0,0.3137,0.4392,1},{1,0.3137,0.4392,1}},Lifetime={2,4},LightEmission=1,LockedToPart=true,Name="Light",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={15,30},Rotation={-360,360},Size={{0,1.8089,0.9898},{1,6.8601,0.9898}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://16229723331",Transparency={{0,1,0},{0.2086,0.9246,0.0512},{1,1,0}},ZOffset=0.2}
E[533]={Acceleration={0,0,0},Color={{0,0.1176,0.2118,0.4157},{1,0.1176,0.2118,0.4157}},Lifetime={2,4},LightEmission=-1,LockedToPart=true,Name="DarkerSpiral",Orientation="VelocityPerpendicular",Rate=8,RotSpeed={15,30},Rotation={-360,360},Size={{0,10,0},{1,10,0}},Speed={0.015,0.015},SpreadAngle={0,0},Texture="rbxassetid://15088631885",Transparency={{0,1,0},{0.1687,0.9209,0.0233},{1,1,0}},ZOffset=0.1}
E[534]={Acceleration={0,0,0},Color={{0,0.3137,0.4392,1},{1,0.3137,0.4392,1}},Lifetime={2,4},LightEmission=1,LockedToPart=true,Name="Light",Orientation="VelocityPerpendicular",Rate=3,RotSpeed={15,30},Rotation={-360,360},Size={{0,1.8089,0.9898},{1,6.8601,0.9898}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://16276836151",Transparency={{0,1,0},{0.2086,0.9246,0.0512},{1,1,0}},ZOffset=0.2}
E[535]={Acceleration={0,0,0},Color={{0,0.1333,0.2196,0.7725},{1,0.1333,0.2196,0.7725}},EmissionDirection="Front",Lifetime={0.5,0.7},LightEmission=1,LockedToPart=true,Name="Eye",Rate=10,RotSpeed={0,0},Rotation={0,0},Size={{0,2,0},{1,2,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16276470522",Transparency={{0,1,0},{0.5,0,0},{1,1,0}}}
E[536]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},EmissionDirection="Front",Lifetime={0.5,0.7},LockedToPart=true,Name="Eye",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,4,0},{1,4,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16241095388",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-0.1}
E[537]={Acceleration={0,0,0},Color={{0,0.1333,0.2196,0.7725},{1,0.1333,0.2196,0.7725}},EmissionDirection="Front",Lifetime={0.5,0.7},LightEmission=1,LockedToPart=true,Name="Eye",Rate=10,RotSpeed={0,0},Rotation={30,30},Size={{0,0.5,0},{1,0.5,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16276898745",Transparency={{0,1,0},{0.5,0,0},{1,1,0}}}
E[538]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},EmissionDirection="Front",Lifetime={0.5,0.7},LockedToPart=true,Name="Eye",Rate=10,RotSpeed={0,0},Rotation={30,30},Size={{0,0.6,0},{1,0.6,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://16276898745",Transparency={{0,1,0},{0.5,0,0},{1,1,0}},ZOffset=-0.1}
E[539]={Acceleration={0,55,0},Color={{0,0.2235,0.8314,1},{1,0.2235,0.8314,1}},Drag=3.9,Lifetime={0.6,0.6},LightEmission=1,LockedToPart=true,Name="1Specs",Rate=100,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.2493,0.1875,0.1875},{1,0,0}},Speed={20,30},SpreadAngle={-360,360},Texture="http://www.roblox.com/asset/?id=281633012",TimeScale=0.85,Transparency={{0,0,0},{1,0,0}},ZOffset=1.5}
E[540]={Acceleration={0,0,0},Color={{0,0,1,0.8353},{1,0,1,0.8353}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,12,0},{1,12,0}},Speed={0.01,0.01},SpreadAngle={0.01,0.01},Texture="rbxassetid://8214517543",Transparency={{0,1,0},{0.4987,0.7437,0},{1,1,0}}}
E[541]={Acceleration={0,0,0},Color={{0,0,1,0.8353},{1,0,1,0.8353}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=6,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,10,0}},Speed={0.01,0.01},SpreadAngle={0.01,0.01},Texture="rbxassetid://10365552478",Transparency={{0,1,0},{0.4987,0.7437,0},{1,1,0}}}
E[542]={Acceleration={0,0,0},Color={{0,0.0235,0.1333,0.1647},{1,0.0235,0.1333,0.1647}},Lifetime={0.3,1.15},LightEmission=1,LockedToPart=true,Name="4",Orientation="VelocityPerpendicular",Rate=25,RotSpeed={75,300},Rotation={-360,360},Size={{0,2.1739,0},{0.1991,6.3307,0},{1,13.895,0}},Speed={3,3},SpreadAngle={0.01,0.01},Texture="https://assetgame.roblox.com/asset/?id=11037291253&assetName=Circle27",Transparency={{0,0,0},{0.2162,0.0188,0},{0.3419,0.1562,0},{0.4693,0.6625,0},{0.5652,0.9312,0},{1,1,0}},ZOffset=0.1}
E[543]={Acceleration={0,40,0},Color={{0,0,0.1137,0.2392},{1,0,0.1137,0.2392}},Drag=9,Lifetime={1,2},LightEmission=0.5,Name="mist",Rate=35,RotSpeed={-20,20},Rotation={-360,360},Size={{0,10,0},{1,10,0}},Speed={1,20},SpreadAngle={90,90},Texture="rbxassetid://16172858603",TimeScale=0.35,Transparency={{0,0.95,0.0188},{1,1,0}},ZOffset=-1}
E[544]={Acceleration={0,0,0},Color={{0,0.251,0.9608,1},{1,0.251,0.9608,1}},Drag=55,Lifetime={0.1,0.34},LightEmission=1,Name="6",Rate=15,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.2208,1.0559,0},{0.48,0,0},{0.7367,1.3043,0},{1,0,0}},Speed={50,150},SpreadAngle={360,-360},Texture="rbxassetid://16009847884",Transparency={{0,0,0},{1,0,0}},ZOffset=3}
E[545]={Acceleration={0,0,0},Color={{0,0.098,1,0.9686},{1,0.098,1,0.9686}},Drag=5,Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="TraceB",Orientation="VelocityParallel",Rate=30,RotSpeed={0,0},Rotation={90,90},Shape="Disc",Size={{0,0,0},{0.1989,0.9375,0.9375},{1,0,0}},Speed={40,40},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=13712001736",TimeScale=0.8,Transparency={{0,0,0},{1,0,0}},ZOffset=0.2}
E[546]={Acceleration={0,0,0},Color={{0,0.4,0.9686,1},{1,0.4,0.9686,1}},Lifetime={0.1,0.1},LightEmission=1,LockedToPart=true,Name="Lightning2",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,4,0},{1,4,0}},Speed={0.01,0.01},SpreadAngle={-360,360},Texture="http://www.roblox.com/asset/?id=12800315509",TimeScale=0.9,Transparency={{0,0,0},{0.8593,0,0},{1,1,0}},ZOffset=1.1}
E[547]={Acceleration={0,55,0},Color={{0,0.2235,0.8314,1},{1,0.2235,0.8314,1}},Drag=3.9,Lifetime={0.6,0.6},LightEmission=1,LockedToPart=true,Name="1Specs",Rate=100,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.2493,0.1875,0.1875},{1,0,0}},Speed={10,10},SpreadAngle={-360,360},Texture="http://www.roblox.com/asset/?id=281633012",TimeScale=0.85,Transparency={{0,0,0},{1,0,0}},ZOffset=1.5}
E[548]={Acceleration={0,0,0},Color={{0,0.2039,1,1},{1,0.2039,1,1}},Lifetime={0.3,0.3},LightEmission=1,LockedToPart=true,Name="Lightning1",RotSpeed={0,0},Rotation={-360,360},Size={{0,1,0},{1,1,0}},Speed={0.001,0.001},SpreadAngle={-360,360},Texture="rbxassetid://11492870634",Transparency={{0,0,0},{0.8593,0,0},{1,1,0}},ZOffset=3}
E[549]={Acceleration={0,0,0},Color={{0,0.1686,1,0.9725},{1,0.1686,1,0.9725}},EmissionDirection="Front",Lifetime={0.2,0.575},LightEmission=1,LockedToPart=true,Name="Wind",Orientation="VelocityPerpendicular",Rate=60,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{0.2434,2.8125,0},{1,12.184,4.4904}},Speed={0.0046,0.0046},SpreadAngle={-360,360},Texture="rbxassetid://10176632695",Transparency={{0,1,0},{0.254,0.95,0},{1,1,0}}}
E[550]={Acceleration={0,0,0},Color={{0,0.2235,1,1},{1,0.2235,1,1}},EmissionDirection="Front",Lifetime={0.5,0.5},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Star",Orientation="VelocityPerpendicular",Rate=30,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{0.4967,0.1875,0},{1,0.9375,0}},Speed={0.1,0.1},SpreadAngle={0,0},Texture="rbxassetid://14221498728",Transparency={{0,1,0},{0.5,0.5027,0},{1,1,0}},ZOffset=0.5}
E[551]={Acceleration={0,0,0},Color={{0,0.3294,0.4745,1},{0.5363,0.3294,0.4745,1},{1,0.5176,0.0392,1}},Lifetime={0.7,1},LockedToPart=true,Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,3.9204,0},{1,3.9204,0}},Speed={0.0098,0.0098},SpreadAngle={0,0},Texture="rbxassetid://17841074130",Transparency={{0,0,0},{1,0,0}}}
E[552]={Acceleration={0,0,0},Color={{0,0.3294,0.4745,1},{0.3045,0.3294,0.4745,1},{0.5104,0.5116,0.0533,1},{1,0.5176,0.0392,1}},Lifetime={0.7,1},LockedToPart=true,Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-180,180},Size={{0,5.5,0},{1,8.5938,2.4062}},Speed={0.11,0.11},SpreadAngle={0,0},Texture="rbxassetid://134660140543497",Transparency={{0,0,0},{1,0,0}}}
E[553]={Acceleration={0,0,0},Color={{0,0.3294,0.4745,1},{0.3045,0.3294,0.4745,1},{0.5104,0.5116,0.0533,1},{1,0.5176,0.0392,1}},Lifetime={0.7,1},LockedToPart=true,Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={-180,180},Size={{0,5.5,0},{1,8.5938,2.4062}},Speed={0.11,0.11},SpreadAngle={0,0},Texture="rbxassetid://131087091781060",Transparency={{0,0,0},{1,0,0}}}
E[554]={Acceleration={0,0,0},Color={{0,0.3294,0.4745,1},{0.692,0.3294,0.4745,1},{1,0.5176,0.0392,1}},Lifetime={0.1,0.5},LockedToPart=true,Orientation="VelocityPerpendicular",Rate=15,RotSpeed={0,0},Rotation={-60,-60},Size={{0,5,0},{1,5,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="rbxassetid://17837655315",Transparency={{0,0,0},{1,0,0}}}
E[555]={Acceleration={0,0,0},Color={{0,0.3294,0.4745,1},{0.692,0.3294,0.4745,1},{1,0.5176,0.0392,1}},Lifetime={0.3,0.3},LightEmission=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=15,RotSpeed={0,0},Rotation={-60,-60},Size={{0,5.5,0},{1,5.5,0}},Speed={4,4},SpreadAngle={0,0},Texture="https://assetgame.roblox.com/asset/?id=12364122981&assetName=22",Transparency={{0,0,0},{1,1,0}}}
E[556]={Acceleration={0,0,0},Color={{0,0.3294,0.4745,1},{0.5363,0.3294,0.4745,1},{1,0.5176,0.0392,1}},Lifetime={0.7,1},LockedToPart=true,Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,2.5091,0},{1,2.5091,0}},Speed={0.0063,0.0063},SpreadAngle={0,0},Texture="rbxassetid://17841074130",Transparency={{0,0,0},{1,0,0}}}
E[557]={Acceleration={0,0,0},Color={{0,0.3294,0.4745,1},{0.5363,0.3294,0.4745,1},{1,0.5176,0.0392,1}},Lifetime={0.7,1},LockedToPart=true,Orientation="VelocityPerpendicular",Rate=3,RotSpeed={0,0},Rotation={0,0},Size={{0,3.9204,0},{1,3.9204,0}},Speed={0.0098,0.0098},SpreadAngle={0,0},Texture="rbxassetid://17842357017",Transparency={{0,0,0},{1,0,0}}}
E[558]={A0="Attachment16",A1="Attachment18",Color={{0,0.5294,0.1922,1},{1,0.5294,0.1922,1}},LightEmission=1,Name="Beam9",Texture="rbxassetid://110811012355416",Transparency={{0,1,0},{0.0603,0.2875,0},{0.1349,0,0},{1,1,0}},Width0=6.6355,Width1=6.6355}
E[559]={A0="Attachment2",A1="Attachment3",Color={{0,0.5294,0.1922,1},{1,0.5294,0.1922,1}},LightEmission=1,Name="Beam1",Texture="rbxassetid://110811012355416",Transparency={{0,1,0},{0.0603,0.2875,0},{0.1349,0,0},{1,1,0}},Width0=8.712,Width1=8.712}
E[560]={A0="Attachment16",A1="Attachment18",Color={{0,0.5294,0.1922,1},{1,0.5294,0.1922,1}},LightEmission=1,Name="Beam10",Texture="rbxassetid://110811012355416",TextureLength=0.1,TextureSpeed=0.3,Transparency={{0,1,0},{0.0603,0.2875,0},{0.1349,0,0},{1,1,0}},Width0=6.6355,Width1=6.6355}
E[561]={A0="Attachment2",A1="Attachment3",Color={{0,0.5294,0.1922,1},{1,0.5294,0.1922,1}},LightEmission=1,Name="Beam2",Texture="rbxassetid://110811012355416",TextureLength=0.1,TextureSpeed=0.3,Transparency={{0,1,0},{0.0603,0.2875,0},{0.1349,0,0},{1,1,0}},Width0=8.712,Width1=8.712}
E[562]={A0="Attachment5",A1="Attachment6",Color={{0,0.5294,0.1922,1},{1,0.5294,0.1922,1}},LightEmission=1,Name="Beam3",Texture="rbxassetid://110811012355416",Transparency={{0,1,0},{0.0603,0.2875,0},{0.1349,0,0},{1,1,0}},Width0=7.2,Width1=7.2}
E[563]={A0="Attachment5",A1="Attachment6",Color={{0,0.5294,0.1922,1},{1,0.5294,0.1922,1}},LightEmission=1,Name="Beam4",Texture="rbxassetid://110811012355416",TextureLength=0.1,TextureSpeed=0.3,Transparency={{0,1,0},{0.0603,0.2875,0},{0.1349,0,0},{1,1,0}},Width0=7.2,Width1=7.2}
E[564]={A0="Attachment8",A1="Attachment15",Color={{0,1,0.8118,0.4314},{1,1,0.8118,0.4314}},FaceCamera=true,Name="Beam5",Texture="rbxassetid://1803393098",TextureLength=0.375,TextureSpeed=3,Transparency={{0,1,0},{0.4978,0,0},{0.7643,0,0},{1,1,0}},Width0=0.6,Width1=0.5}
E[565]={A0="Attachment9",A1="Attachment13",Color={{0,1,0.8118,0.4314},{1,1,0.8118,0.4314}},FaceCamera=true,Name="Beam6",Texture="rbxassetid://1803393098",TextureLength=0.375,TextureSpeed=3,Transparency={{0,1,0},{0.4978,0,0},{0.7643,0,0},{1,1,0}},Width0=0.6,Width1=0.5}
E[566]={A0="Attachment10",A1="Attachment14",Color={{0,1,0.8118,0.4314},{1,1,0.8118,0.4314}},FaceCamera=true,Name="Beam7",Texture="rbxassetid://1803393098",TextureLength=0.25,TextureSpeed=9,Transparency={{0,1,0},{0.4978,0,0},{0.7643,0,0},{1,1,0}},Width0=0.6,Width1=0.5}
E[567]={A0="Attachment11",A1="Attachment12",Color={{0,1,0.8118,0.4314},{1,1,0.8118,0.4314}},FaceCamera=true,Name="Beam8",Texture="rbxassetid://1803393098",TextureLength=1.75,TextureSpeed=9,Transparency={{0,1,0},{0.4978,0,0},{0.7643,0,0},{1,1,0}},Width0=0.6,Width1=0.5}
E[568]={Acceleration={0,50,0},Color={{0,1,0.7922,0.3765},{1,1,0.7922,0.3765}},Drag=6,EmissionDirection="Front",Lifetime={0.2,1},LightEmission=1,Name="Specs23",Rate=50,RotSpeed={-300,300},Rotation={-360,360},Size={{0,0,0},{0.248,0.5996,0.1713},{1,0,0}},Speed={8.5663,34.265},SpreadAngle={100,100},Texture="rbxassetid://9997556038",Transparency={{0,0,0},{1,0,0}}}
E[569]={Acceleration={0,20.48,0},Color={{0,1,0.7922,0.3765},{1,1,0.7922,0.3765}},Drag=10,EmissionDirection="Front",Lifetime={0.2,1},LightEmission=1,Name="Specs23",Rate=50,RotSpeed={-300,300},Rotation={-360,360},Size={{0,0,0},{0.248,0.2456,0.0702},{1,0,0}},Speed={25,50},SpreadAngle={100,100},Texture="rbxassetid://121618485324424",Transparency={{0,0,0},{1,0,0}}}
E[570]={Acceleration={0,0,0},Color={{0,0.3059,0.1686,1},{1,0.3059,0.1686,1}},Lifetime={0.5,1},LightEmission=1,Orientation="VelocityParallel",Rate=5,RotSpeed={0,0},Rotation={-180,180},Size={{0,9.0016,0},{1,9.0016,0}},Speed={0.18,0.18},SpreadAngle={360,360},Texture="rbxassetid://129448582199809",Transparency={{0,0,0},{1,0,0}},ZOffset=-2}
E[571]={Acceleration={0,0,0},Color={{0,1,0.898,0.3843},{1,1,0.898,0.3843}},Drag=50,EmissionDirection="Front",Lifetime={0.1,0.3},Name="1",Rate=25,RotSpeed={0,0},Rotation={0,0},Size={{0,1.4641,0},{1,1.4641,0}},Speed={73.205,250},SpreadAngle={360,360},Texture="rbxassetid://13448020277",Transparency={{0,1,0},{0.3498,1,0},{0.3673,0,0},{1,0,0}},ZOffset=-1}
E[572]={Acceleration={0,0,0},Color={{0,0.302,0.6667,0.5922},{1,0.302,0.6667,0.5922}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="1´'s",Orientation="FacingCameraWorldUp",Rate=40,RotSpeed={0,0},Rotation={0,0},Size={{0,0.5,0.5},{1,0,0}},Speed={4,4},SpreadAngle={20,20},Texture="http://www.roblox.com/asset/?id=12622910157",Transparency={{0,1,0},{0.5019,0,0},{0.8976,0,0},{1,1,0}}}
E[573]={Acceleration={0,1,0},Color={{0,0.1255,0.6667,0.5765},{1,0.1255,0.6667,0.5765}},Lifetime={4,4},LightEmission=1,LockedToPart=true,Name="Aura",Rate=50,RotSpeed={60,60},Rotation={0,360},Size={{0,1.25,0.9756},{1,12.533,0}},Speed={2,2},SpreadAngle={360,360},Texture="rbxassetid://11355872735",Transparency={{0,1,0},{0.141,1,0},{0.5092,0.926,0},{1,1,0}},ZOffset=1}
E[574]={Acceleration={0,5,0},Color={{0,0.1255,0.6667,0.5765},{1,0.1255,0.6667,0.5765}},Lifetime={2,2},LockedToPart=true,Name="Debris 1",Rate=40,RotSpeed={-180,180},Rotation={-180,180},Shape="Disc",Size={{0,0,0},{0.5032,0.2127,0.1887},{1,0,0}},Speed={6,6},SpreadAngle={360,360},Texture="rbxassetid://8511527728",Transparency={{0,0,0},{1,0,0}}}
E[575]={Acceleration={0,3,0},Color={{0,0.1255,0.6667,0.5765},{1,0.1255,0.6667,0.5765}},Lifetime={2,2},LightEmission=1,LockedToPart=true,Name="Debris 2",Orientation="VelocityParallel",Rate=40,RotSpeed={-180,180},Rotation={-180,180},Shape="Disc",Size={{0,1,0},{1,1,0}},Speed={0,6},SpreadAngle={360,360},Texture="rbxassetid://8214517377",Transparency={{0,1,0},{0.5006,0.9438,0},{1,1,0}}}
E[576]={Acceleration={0,0,0},Color={{0,0.1255,0.6667,0.5765},{1,0.1255,0.6667,0.5765}},Lifetime={0.1,0.3},LightEmission=1,LockedToPart=true,Name="Lines",Rate=200,RotSpeed={-20,20},Rotation={0,360},ShapePartial=3,Size={{0,0.15,0},{1,0.5,0}},Speed={0.5,0.5},SpreadAngle={360,360},Texture="rbxassetid://11791539527",Transparency={{0,1,0},{0.1012,0.474,0},{0.4932,0.0707,0.0875},{0.8932,0.4673,0},{1,1,0}},ZOffset=-0.25}
E[577]={Acceleration={0,0,0},Color={{0,0.2118,0.9804,0.8667},{1,0.2118,0.9804,0.8667}},EmissionDirection="Front",Lifetime={1,2},LightEmission=1,LockedToPart=true,Name="Rays",Orientation="FacingCameraWorldUp",Rate=30,RotSpeed={0,0},Rotation={0,0},Size={{0,0,0},{1,10,0}},Speed={3,3},SpreadAngle={0,360},Texture="http://www.roblox.com/asset/?id=13712001736",Transparency={{0,1,0},{0.4993,0.85,0},{1,1,0}}}
E[578]={Acceleration={0,0,0},Color={{0,0.302,0.6667,0.5922},{1,0.302,0.6667,0.5922}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="0's",Orientation="FacingCameraWorldUp",Rate=40,RotSpeed={0,0},Rotation={0,0},Size={{0,0.5,0.5},{1,0,0}},Speed={4,4},SpreadAngle={20,20},Texture="http://www.roblox.com/asset/?id=12622908605",Transparency={{0,1,0},{0.5019,0,0},{0.8976,0,0},{1,1,0}}}
E[579]={Acceleration={0,0,0},Color={{0,0.0745,0.3725,0.3373},{1,0.0745,0.3725,0.3373}},EmissionDirection="Right",Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Orb",Orientation="VelocityPerpendicular",Rate=10,RotSpeed={0,0},Rotation={0,0},Size={{0,2,0},{1,2,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=17320724520",Transparency={{0,1,0},{0.0948,0,0},{0.8826,0,0},{1,1,0}},ZOffset=0.01}
E[580]={Acceleration={0,0,0},Color={{0,0,0.2118,0.1412},{1,0,0.2118,0.1412}},EmissionDirection="Right",Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="VelocityPerpendicular",Rate=2,RotSpeed={0,0},Rotation={0,0},Size={{0,2,0},{0.2991,2.5137,0},{1,2.8962,0}},Speed={0.01,0.01},SpreadAngle={0,0},Texture="http://www.roblox.com/asset/?id=17320724520",TimeScale=0.2,Transparency={{0,1,0},{0.4668,0,0},{0.6101,1,0},{0.7288,1,0},{1,1,0}}}
E[581]={Acceleration={0,0,0},Color={{0,0,1,0.8},{1,0,1,0.8}},Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Orientation="FacingCameraWorldUp",Rate=100,RotSpeed={0,0},Rotation={0,0},Size={{0,0.6011,0},{0.7804,0.3825,0.3825},{1,0.6557,0}},Speed={1,1},SpreadAngle={0,0},Texture="https://assetgame.roblox.com/asset/?id=12363816474&assetName=lines_10",Transparency={{0,1,0},{0.5073,0,0},{1,1,0}}}
E[582]={Acceleration={0,0,0},Color={{0,0.0667,0.4,0.3294},{1,0.0667,0.4,0.3294}},Drag=5,Lifetime={1,1},LightEmission=1,LightInfluence=1,LockedToPart=true,Name="Blue1",Rate=150,RotSpeed={0,0},Rotation={-180,180},Size={{0,1.5,0},{0.5442,0.1875,0},{1,0,0}},Speed={3,3},SpreadAngle={0,0},Texture="rbxassetid://5407030718",TimeScale=0.6,Transparency={{0,1,0},{0.5252,0,0},{1,1,0}},ZOffset=-2}
E[583]={Acceleration={0,8,0},Color={{0,1,0.3686,0},{1,1,0.3686,0}},Lifetime={0.5,1},LockedToPart=true,Name="BlackFIRE",Rate=50,RotSpeed={-15,15},Rotation={-360,360},Size={{0,0,0},{0.889,1.4375,0},{1,0,0}},Speed={0.5,1},SpreadAngle={5,5},Texture="http://www.roblox.com/asset/?id=11534281007",TimeScale=0.8,Transparency={{0,1,0},{0.4914,0,0},{1,1,0}},ZOffset=-0.1}
E[584]={Acceleration={0,8,0},Color={{0,0.1255,0.2431,1},{1,0.1255,0.2431,1}},Lifetime={0.5,1},LightEmission=1,LockedToPart=true,Name="FIRE",Rate=100,RotSpeed={-15,15},Rotation={-360,360},Size={{0,0.9375,0},{0.7756,0.9375,0},{1,0,0}},Speed={0.5,1},SpreadAngle={5,5},Texture="http://www.roblox.com/asset/?id=11534281007",TimeScale=0.8,Transparency={{0,1,0},{0.4938,0.9187,0},{1,1,0}},ZOffset=3}
E[585]={Acceleration={0,55,0},Color={{0,0.0235,0.4471,1},{1,0.0235,0.4471,1}},Drag=10,Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="1Specs",Rate=200,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.2494,0.0625,0.0625},{1,0,0}},Speed={20,30},SpreadAngle={-360,360},Texture="rbxassetid://7216855914",TimeScale=0.4,Transparency={{0,0,0},{1,0,0}},ZOffset=1.5}
E[586]={Acceleration={0,55,0},Color={{0,0.0235,0.4471,1},{1,0.0235,0.4471,1}},Drag=10,Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="1Specs",Rate=200,RotSpeed={-360,360},Rotation={-180,180},Shape="Disc",ShapePartial=2,Size={{0,0,0},{0.2494,0.0625,0.0625},{1,0,0}},Speed={20,30},SpreadAngle={-360,360},Texture="rbxassetid://7216855914",TimeScale=0.8,Transparency={{0,0,0},{1,0,0}},ZOffset=1.5}
E[587]={Acceleration={0,0,0},Color={{0,0,0.1451,0.9765},{1,0,0.1451,0.9765}},Lifetime={1,1},LockedToPart=true,Name="Star",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,5.5929,0},{1,10.526,0}},Speed={0.001,0.001},SpreadAngle={0.01,0.01},Texture="rbxassetid://14049414463",Transparency={{0,1,0},{0.4994,0,0},{1,1,0}}}
E[588]={Acceleration={0,0,0},Color={{0,0,0.4392,0.9765},{1,0,0.4392,0.9765}},Lifetime={1,1},LightEmission=1,LockedToPart=true,Name="Star",Orientation="VelocityPerpendicular",Rate=5,RotSpeed={0,0},Rotation={-360,360},Size={{0,0,0},{1,10,0}},Speed={0.001,0.001},SpreadAngle={0.01,0.01},Texture="rbxassetid://14049414463",Transparency={{0,1,0},{0.51,0.4,0},{1,1,0}},ZOffset=0.002}
E[589]={Acceleration={0,0,0},Color={{0,0,0.2353,1},{1,0,0.2353,1}},EmissionDirection="Front",Lifetime={1,1},LightEmission=1,LockedToPart=true,Orientation="FacingCameraWorldUp",RotSpeed={0,0},Rotation={0,0},Shape="Cylinder",ShapeStyle="Surface",Size={{0,1,0},{1,1,0}},Speed={3,3},SpreadAngle={0,0},Texture="rbxassetid://11517935503",TimeScale=0.5,Transparency={{0,1,0},{0.2057,0,0},{0.702,0,0},{1,1,0}},ZOffset=1}
E[590]={Acceleration={0,0,0},Color={{0,0,0,0},{1,0,0,0}},EmissionDirection="Front",Lifetime={1,1},LightEmission=0.65,LockedToPart=true,Orientation="FacingCameraWorldUp",Rate=40,RotSpeed={0,0},Rotation={0,0},Shape="Cylinder",ShapeStyle="Surface",Size={{0,4,0},{1,4,0}},Speed={3,3},SpreadAngle={0,0},Texture="rbxassetid://11517935503",TimeScale=0.55,Transparency={{0,1,0},{0.0477,0,0},{0.8137,0,0},{1,1,0}},ZOffset=-2}
E[591]={Acceleration={0,1,0},Color={{0,0.5294,0.2549,1},{1,0.5294,0.2549,1}},Drag=1,Lifetime={1.5,2.4},LockedToPart=true,Name="fogbacl",Rate=60,RotSpeed={0,0},Rotation={-360,360},Size={{0,3,0},{1,3,0}},Speed={5,5},SpreadAngle={30,30},Texture="rbxassetid://11381560992",TimeScale=0.4,Transparency={{0,1,0},{0.4975,0.7812,0},{1,1,0}},ZOffset=0.5}
E[592]={Acceleration={0,1,0},Color={{0,0,0.3843,1},{1,0,0.3843,1}},Drag=1,Lifetime={1.5,2.4},LightEmission=1,LockedToPart=true,Name="fogbacl",Rate=60,RotSpeed={0,0},Rotation={-360,360},Size={{0,3,0},{1,3,0}},Speed={5,5},SpreadAngle={30,30},Texture="rbxassetid://11381560992",TimeScale=0.4,Transparency={{0,1,0},{0.4975,0.7812,0},{1,1,0}},ZOffset=0.4}
E[593]={Acceleration={0,0,0},Color={{0,0,0.2353,1},{1,0,0.2353,1}},EmissionDirection="Front",Lifetime={1,1},LightEmission=1,LockedToPart=true,Orientation="FacingCameraWorldUp",RotSpeed={0,0},Rotation={0,0},Shape="Cylinder",ShapeStyle="Surface",Size={{0,0.3,0},{1,0.3,0}},Speed={3,3},SpreadAngle={0,0},Texture="rbxassetid://11517935503",TimeScale=0.5,Transparency={{0,1,0},{0.2057,0,0},{0.702,0,0},{1,1,0}},ZOffset=1}
E[594]={Acceleration={0,8,0},Color={{0,0.1255,0.2431,1},{1,0.1255,0.2431,1}},Lifetime={0.5,1},LightEmission=1,LockedToPart=true,Name="FIRE",Rate=100,RotSpeed={-15,15},Rotation={-360,360},Size={{0,0.9375,0},{0.7756,0.9375,0},{1,0,0}},Speed={0.5,1},SpreadAngle={5,5},Texture="http://www.roblox.com/asset/?id=11534281007",TimeScale=0.8,Transparency={{0,1,0},{0.49,0.925,0},{1,1,0}},ZOffset=3}
A["angel1"]={{Name="LeftUpperArm",particles={1,2,3}},{Name="LeftUpperLeg",particles={1,2,3}},{Name="RightUpperArm",particles={1,2,3}},{Name="RightUpperLeg",particles={1,2,3}},{Name="Head",attachments={{CFrame={0,0.8564,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={4}}},particles={1,2,3}},{Name="HumanoidRootPart",attachments={{CFrame={-1.6173,-0.1571,1.203,0,0.5736,0.8192,1,0,0,0,0.8192,-0.5736},Name="Wing Left",children={5}},{CFrame={1.6044,-0.1571,1.0399,0,0.4999,-0.8661,1,0,0,0,-0.8661,-0.4999},Name="Wing right",children={5}}}}}
A["angel2"]={{Name="RightUpperLeg",particles={6,7}},{Name="LowerTorso",particles={6,7}},{Name="RightLowerLeg",particles={6,7}},{Name="RightFoot",particles={6,7}},{Name="LeftUpperLeg",particles={6,7}},{Name="UpperTorso",attachments={{CFrame={1.6044,-0.1571,1.0399,0,0.4999,-0.8661,1,0,0,0,-0.8661,-0.4999},Name="Wing right",children={8}},{CFrame={-1.6173,-0.1571,1.203,0,0.5736,0.8192,1,0,0,0,0.8192,-0.5736},Name="Wing Left",children={8}}},particles={6,7}},{Name="LeftLowerLeg",particles={6,7}},{Name="LeftFoot",particles={6,7}},{Name="RightUpperArm",particles={6,7}},{Name="LeftUpperArm",particles={6,7}},{Name="RightLowerArm",particles={6,7}},{Name="LeftLowerArm",particles={6,7}},{Name="RightHand",particles={6,7}},{Name="LeftHand",particles={6,7}},{Name="Head",attachments={{CFrame={0.0001,1.9464,0.1276,1,0,0,0,0.9063,-0.4226,0,0.4226,0.9063},Name="Halo ",children={9}}},particles={6,7}},{Name="HumanoidRootPart",attachments={{CFrame={-1.1035,0.3985,1.0233,1,0,0,0,1,0,0,0,1},Name="Feather Left",children={10}},{CFrame={0.909,0.3985,1.0233,1,0,0,0,1,0,0,0,1},Name="Feather Right",children={10}},{CFrame={0,-2,0,1,0,0,0,1,0,0,0,1},Name="Light",children={}},{CFrame={0,-2.4041,0,1,0,0,0,1,0,0,0,1},Name="Circle",children={11}}}}}
A["antannas"]={{Name="RightUpperLeg",particles={12}},{Name="LowerTorso",particles={12}},{Name="RightLowerLeg",particles={12}},{Name="RightFoot",particles={12}},{Name="LeftUpperLeg",particles={12}},{Name="UpperTorso",particles={12}},{Name="LeftLowerLeg",particles={12}},{Name="LeftFoot",particles={12}},{Name="RightUpperArm",particles={12}},{Name="LeftUpperArm",particles={12}},{Name="RightLowerArm",particles={13,12}},{Name="LeftLowerArm",particles={13,12}},{Name="RightHand",particles={12}},{Name="LeftHand",particles={12}},{Name="Head",particles={14,12}},{Name="HumanoidRootPart",attachments={{CFrame={0,-0.0765,1.3044,1,0,0,0,1,0,0,0,1},Name="Attachment2",children={15}},{CFrame={-4.2871,2.9842,-3.0451,0.7426,-0.2938,-0.6018,-0.0005,0.8984,-0.4392,0.6697,0.3265,0.667},Name="Attachment28",children={16}},{CFrame={3.7039,2.5534,0.2683,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={17,18,19,20,21,22}},{CFrame={4.1899,3.9215,0.2683,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment3",children={}},{CFrame={-4.1645,3.5138,-1.9268,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment14",children={}},{CFrame={-3.0618,4.4002,-4.2412,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment15",children={}},{CFrame={-5.9991,4.5397,0.3344,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment16",children={}},{CFrame={-4.5576,2.8746,-1.6676,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment17",children={}},{CFrame={-5.6471,4.0164,-4.401,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment18",children={}},{CFrame={-5.9858,4.5613,0.3256,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment10",children={}},{CFrame={-4.922,2.2821,-1.4274,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment11",children={}},{CFrame={-7.3667,2.0166,-3.7053,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment12",children={}},{CFrame={-6.0009,4.5369,0.3355,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment13",children={}},{CFrame={-4.1645,3.5138,-1.9268,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment7",children={}},{CFrame={-2.5638,5.6772,-0.793,-0.4434,-0.8614,-0.2479,0.4445,0.0289,-0.8953,0.7783,-0.5072,0.3701},Name="Attachment8",children={}},{CFrame={-5.9991,4.5397,0.3344,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment9",children={}},{CFrame={-4.9375,4.1828,1.3002,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment1",children={}},{CFrame={-6.027,4.446,-0.5793,-0.4799,-0.4952,0.7243,0.5667,-0.8051,-0.1749,0.6697,0.3265,0.667},Name="Attachment4",children={}},{CFrame={-0.5074,0.2661,0.5,-0.7425,0.3127,0.5924,-0.0152,-0.892,0.4518,0.6697,0.3264,0.667},Name="Attachment5",children={}},{CFrame={4.1832,3.0848,-2.9958,0.7231,-0.0824,-0.6858,-0.1689,0.9416,-0.2913,0.6697,0.3265,0.667},Name="Attachment6",children={16}},{CFrame={4.9549,2.5506,-1.9268,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment33",children={}},{CFrame={6.5775,3.8869,0.3344,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment34",children={}},{CFrame={5.5961,2.0429,-4.2412,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment29",children={}},{CFrame={4.5023,3.1492,-1.6677,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment30",children={}},{CFrame={5.1436,4.0685,-4.1357,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment31",children={}},{CFrame={6.5928,3.8666,0.3256,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment32",children={}},{CFrame={4.0829,3.704,-1.4274,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment19",children={}},{CFrame={4.7241,6.078,-3.7053,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment20",children={}},{CFrame={6.5756,3.8895,0.3355,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment21",children={}},{CFrame={4.9549,2.5506,-1.9268,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment22",children={}},{CFrame={2.0336,5.6414,-0.793,0.5752,0.34,-0.744,0.2516,0.792,0.5564,0.7784,-0.5072,0.37},Name="Attachment23",children={}},{CFrame={6.5775,3.8869,0.3344,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment24",children={}},{CFrame={5.8591,3.0276,1.3002,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment25",children={}},{CFrame={6.5003,3.9469,-0.5793,0.7024,-0.5701,-0.4262,0.2411,0.7539,-0.6111,0.6697,0.3265,0.667},Name="Attachment26",children={}},{CFrame={0.3557,0.3842,0.5,0.6997,0.0232,-0.714,-0.2486,0.9449,-0.2129,0.6698,0.3265,0.667},Name="Attachment27",children={}}},beams={23,24,25,26,27,28,29,30,31,32},particles={14}}}
A["aura"]={{Name="HumanoidRootPart",attachments={{CFrame={0,5.4,0,1,0,0,0,1,0,0,0,1},Name="1",children={}},{CFrame={0,-3.6,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}},{CFrame={0,-2.8,0,1,0,0,0,1,0,0,0,1},Name="Vòng",children={33,34,35}}},particles={36}},{ExtraPart=true,Name="Tia",ParentPart="HumanoidRootPart",RelativeCFrame={-0.163,-2.6,-0.059,-1,0,0,0,1,0,0,0,-1},Size={7.6,1,7.4},particles={37}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}},particles={38,39,40}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}},particles={38,39,40}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}},particles={38,39,40}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}},particles={38,39,40}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}},particles={38,39,40}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}},particles={38,39,40}}}
A["aura2"]={{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}},particles={41,42,43}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}},particles={41,42,43}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}},{CFrame={0,-1,0,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Attachment",children={}}},particles={41,42,43}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}},{CFrame={0,-1,0,0.7071,0,-0.7071,0,1,0,0.7071,0,0.7071},Name="Attachment",children={}}},particles={41,42,43}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}},particles={41,42,43}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}},particles={41,42,43}}}
A["aura_44"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}},{ExtraPart=true,Name="Main",ParentPart="HumanoidRootPart",RelativeCFrame={-0.0211,-0.4815,-0.8338,-1,0,0.0001,0,1,0,-0.0001,0,-1},Size={0.8055,1.5952,1.5865},attachments={{CFrame={0.2,-2.3328,2.9176,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={-0.0966,-2.1597,-0.2318,0,0,1,0,1,0,-1,0,0},Name="Attachment",children={44,45,46,47,48,49}},{CFrame={-2.8903,1.7004,1.7417,1,0,0,0,1,0,0,0,1},Name="Beam0",children={}},{CFrame={1.0886,2.0054,2.4493,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={-0.0652,0.7549,0.1711,0,0,1,0,1,0,-1,0,0},Name="A",children={}},{CFrame={-0.1047,0.8367,0.1581,0.2589,0,-0.9659,0,1,0,0.9659,0,0.2589},Name="Beam0",children={}},{CFrame={-0.0643,0.8478,0.1581,0.866,0,0.5,0,1,0,-0.5,0,0.866},Name="A",children={}},{CFrame={-0.0966,-1.581,-0.2318,0,0,1,0,1,0,-1,0,0},Name="Particle coming up",children={50,51}},{CFrame={-0.0966,-2.634,-0.2318,0,0,1,0,1,0,-1,0,0},Name="A",children={52,53}},{CFrame={-0.0966,-2.3241,-0.2318,0,0,1,0,1,0,-1,0,0},Name="G",children={54,55}},{CFrame={2.3582,1.5102,1.7312,0.25,-0.067,-0.9659,0.2588,0.9659,0,0.933,-0.25,0.2588},Name="Beam0",children={}},{CFrame={-0.2259,-1.9691,-0.4286,0,0,1,0,1,0,-1,0,0},Name="Stars",children={}},{CFrame={2.5897,1.6124,1.7744,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={1.5507,-1.7807,1.3224,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={1.5511,-1.781,1.3224,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={2.107,1.7194,1.8371,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={2.0991,1.7004,1.837,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={1.0886,2.0054,2.4493,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={2.2027,2.0514,1.8371,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={2.8643,3.8885,2.2034,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={2.2027,2.0514,1.837,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={2.5892,1.5755,1.7744,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={3.8202,1.7699,1.0569,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={2.8524,3.9428,2.1377,-0.683,-0.2588,-0.683,-0.183,0.9659,-0.1831,0.7071,-0.0001,-0.7071},Name="Att3",children={}},{CFrame={2.6754,1.997,1.7711,0,-0.2589,0.9659,0,0.9659,0.2589,-1,0,0},Name="Att4",children={}},{CFrame={3.82,1.7699,1.0568,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={2.686,2.0475,1.7941,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={-2.7244,2.1395,1.8782,-0.9637,-0.0566,0.2611,-0.08,0.9936,-0.08,-0.2549,-0.098,-0.962},Name="Att3",children={}},{CFrame={-3.0941,3.4218,2.0581,-0.9414,-0.1832,0.2833,-0.2591,0.9304,-0.2592,-0.2161,-0.3174,-0.9233},Name="Att3",children={}},{CFrame={-2.7288,1.6595,1.8315,-0.9637,-0.0566,0.2611,-0.08,0.9936,-0.08,-0.2549,-0.098,-0.962},Name="Att3",children={}},{CFrame={-3.7765,6.5288,2.9177,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={-4.0832,2.067,1.023,-0.9637,-0.0566,0.2611,-0.08,0.9936,-0.08,-0.2549,-0.098,-0.962},Name="Att3",children={}},{CFrame={-4.0452,2.0481,1.027,-0.9637,-0.0566,0.2611,-0.08,0.9936,-0.08,-0.2549,-0.098,-0.962},Name="Att3",children={}},{CFrame={-3.0307,1.7479,1.4337,-0.9637,-0.0566,0.2611,-0.08,0.9936,-0.08,-0.2549,-0.098,-0.962},Name="Att3",children={}},{CFrame={-2.4028,-1.8308,0.9506,-0.9637,-0.0566,0.261,-0.08,0.9936,-0.0801,-0.2548,-0.098,-0.962},Name="Att3",children={}},{CFrame={-1.6498,1.8672,2.6346,0.866,-0.0566,0.4968,0,0.9936,0.1132,-0.5,-0.0981,0.8605},Name="Att4",children={}},{CFrame={-2.7068,2.0881,1.8626,0.8661,-0.1832,0.4652,0,0.9304,0.3665,-0.5,-0.3175,0.8058},Name="Att4",children={}},{CFrame={-1.6495,1.8672,2.6347,0.866,-0.0566,0.4968,0,0.9936,0.1132,-0.5,-0.0981,0.8605},Name="Att4",children={}},{CFrame={-3.145,2.0886,1.6549,0.866,-0.0566,0.4968,0,0.9936,0.1132,-0.5,-0.0981,0.8605},Name="Att4",children={}},{CFrame={-3.1477,2.1367,1.6949,0.866,-0.0566,0.4968,0,0.9936,0.1132,-0.5,-0.0981,0.8605},Name="Att4",children={}},{CFrame={-3.0336,1.7282,1.4286,0.866,-0.0566,0.4968,0,0.9936,0.1132,-0.5,-0.0981,0.8605},Name="Att4",children={}},{CFrame={-2.4031,-1.8308,0.9508,0.866,-0.0566,0.4968,0,0.9936,0.1132,-0.5,-0.0981,0.8605},Name="Att4",children={}},{CFrame={-2.6509,1.6963,1.8165,0.866,-0.0566,0.4968,0,0.9936,0.1132,-0.5,-0.0981,0.8605},Name="Att4",children={}},{CFrame={0.1459,6.3205,2.9172,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={0.2534,-2.3206,2.8732,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={2.717,7.1201,2.9178,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={0.1098,6.3209,2.9175,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={2.7172,7.1201,2.9175,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={0.0212,7.3968,2.9175,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={-1.2272,7.3067,2.9177,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={-1.2271,7.3295,2.9175,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={-1.1506,6.2593,2.9178,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={-1.1503,6.2592,2.9176,0,0,1,0,1,0,-1,0,0},Name="Att4",children={}},{CFrame={0.0363,7.3968,2.9176,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={-3.1406,3.4118,2.0457,-0.9637,-0.0566,0.2611,-0.08,0.9936,-0.08,-0.2549,-0.098,-0.962},Name="Att3",children={}},{CFrame={-3.7764,6.5288,2.9175,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={-0.9133,10.787,2.9178,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}},{CFrame={-0.9132,10.786,2.9177,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Att3",children={}}},beams={56,57,57,58,58,59,60,61,62,63,64,65,66,67,68,68,68,57,57,58,58,59,60,61,62,63,64,65,66,67,69,68,70,70,56,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,71,70,72,70,73,70,74,70,75,76,71,75,76,77,78,79,80,81,82},particles={83,84}},{Name="Eye",attachments={{CFrame={-0.0326,0.0009,-0.0039,1,0,0,0,1,0,0,0,1},Name="Eye",children={85,86,87,88,89}}},particles={90}},{Name="Eye",attachments={{CFrame={-0.1935,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={91,91}},{CFrame={-0.1893,0.0018,-0.0082,1,0,0,0,1,0,0,0,1},Name="Eye",children={92,93,94,95,96}}},particles={97}},{Name="Eye",attachments={{CFrame={-0.0326,0.0009,-0.0043,1,0,0,0,1,0,0,0,1},Name="Eye",children={85,86,87,88,89}}},particles={90}},{ExtraPart=true,Name="2",ParentPart="Main",RelativeCFrame={-0.5615,6.8503,2.8965,0,-0.9962,0.0872,0,-0.0872,-0.9962,1,0,0},Size={0.6619,5.9567,0.6619},attachments={{CFrame={0,-3.3094,0.0001,1,0,0,0,1,0,0,0,1},Name="right",children={}},{CFrame={-0.0001,3.3092,0.0001,1,0,0,0,1,0,0,0,1},Name="left",children={}},{CFrame={-0.0001,2.2802,0,1,0,0,0,1,0,0,0,1},Name="chain1",children={}},{CFrame={0,0.66,0,1,0,0,0,1,0,0,0,1},Name="chain2",children={}},{CFrame={0.0001,-2.2812,0.0001,1,0,0,0,1,0,0,0,1},Name="chain3",children={}}},particles={98}},{ExtraPart=true,Name="2",ParentPart="Main",RelativeCFrame={-2.5002,-0.2229,1.6172,-0.3318,0.914,-0.2335,0.032,0.2583,0.9655,0.9428,0.3129,-0.1149},Size={0.2702,2.4317,0.2702},attachments={{CFrame={-0.0001,-0.9313,0,1,0,0,0,1,0,0,0,1},Name="chain3",children={}},{CFrame={-0.0001,0.2692,0,1,0,0,0,1,0,0,0,1},Name="chain2",children={}},{CFrame={0.0001,0.9308,0,1,0,0,0,1,0,0,0,1},Name="chain1",children={}},{CFrame={0.7472,1.6561,1.7398,1,0,0,0,1,0,0,0,1},Name="left",children={}},{CFrame={0.0229,-1.0433,2.6665,1,0,0,0,1,0,0,0,1},Name="right",children={}}},particles={99}},{ExtraPart=true,Name="1",ParentPart="Main",RelativeCFrame={2.2202,0.821,1.5663,-0.6691,0.1492,-0.728,-0.066,0.9638,0.2581,0.7402,0.2208,-0.6351},Size={0.2702,5.1337,0.2702},attachments={{CFrame={0,1.0808,0.0001,-0.9878,0.0769,-0.1356,-0.0974,0.3748,0.922,0.1217,0.9239,-0.3627},Name="mid",children={}},{CFrame={-0.6948,1.3605,-2.0008,0.9154,-0.2496,-0.3159,0.1767,0.9541,-0.2418,0.3618,0.1655,0.9175},Name="back",children={}},{CFrame={-0.1624,3.247,-0.0628,1,0,0,0,1,0,0,0,1},Name="upper",children={}},{CFrame={0.4021,-2.6685,-0.0221,1,0,0,0,1,0,0,0,1},Name="lower",children={}}},beams={100,101},particles={102}},{ExtraPart=true,Name="2",ParentPart="Main",RelativeCFrame={2.059,-0.2207,1.8049,0.6691,0.728,0.1492,0.066,-0.2582,0.9638,0.7402,-0.6351,-0.2208},Size={0.2702,2.4317,0.2702},attachments={{CFrame={-0.011,-1.728,1.8895,1,0,0,0,1,0,0,0,1},Name="right",children={}},{CFrame={0.7625,1.2383,2.3867,1,0,0,0,1,0,0,0,1},Name="left",children={}},{CFrame={0,0.9308,0.0001,1,0,0,0,1,0,0,0,1},Name="chain1",children={}},{CFrame={0.0001,0.2695,0,1,0,0,0,1,0,0,0,1},Name="chain2",children={}},{CFrame={0,-0.9313,0,1,0,0,0,1,0,0,0,1},Name="chain3",children={}}},particles={99}},{ExtraPart=true,Name="1",ParentPart="Main",RelativeCFrame={-2.7527,0.8206,1.4929,0.7588,-0.1448,-0.635,-0.032,0.9655,-0.2584,0.6505,0.2164,0.728},Size={0.2702,5.1337,0.2702},attachments={{CFrame={-0.4832,1.6545,1.6609,0.9429,0.2951,-0.1546,-0.2122,0.8897,0.4042,0.2568,-0.3483,0.9015},Name="back",children={}},{CFrame={-0.0001,2.7019,0.0001,1,0,0,0,1,0,0,0,1},Name="upper",children={}},{CFrame={0,-2.7019,-0.0001,1,0,0,0,1,0,0,0,1},Name="lower",children={}},{CFrame={0,1.0807,-0.0001,1,0,0,0,1,0,0,0,1},Name="mid",children={}}},beams={100,101},particles={102}},{ExtraPart=true,Name="1",ParentPart="Main",RelativeCFrame={-0.3356,4.2129,2.8895,0,-0.0872,-0.9962,0,0.9962,-0.0872,1,0,0},Size={0.6619,12.575,0.6619},attachments={{CFrame={0,2.6474,0.0001,1,0,0,0,1,0,0,0,1},Name="mid",children={103,104}},{CFrame={-0.0001,-6.6185,0,1,0,0,0,1,0,0,0,1},Name="lower",children={}},{CFrame={-0.0001,6.6184,0.0001,1,0,0,0,1,0,0,0,1},Name="upper",children={}},{CFrame={-0.0001,9.326,0.0001,1,0,0,0,1,0,0,0,1},Name="Back",children={}}},beams={105,106},particles={107}}}
A["bats"]={{Name="RightHand",particles={108,109,110}},{Name="LeftHand",particles={108,109,110}},{Name="Head",particles={108,109,110}},{Name="RightUpperLeg",particles={110,109,108}},{Name="LowerTorso",particles={108,109,110}},{Name="RightLowerLeg",particles={108,109,110}},{Name="RightFoot",particles={108,109,110}},{Name="LeftUpperLeg",particles={108,109,110}},{Name="UpperTorso",particles={111,112,113,114,114,115,116,117}},{Name="LeftLowerLeg",particles={108,109,110}},{Name="LeftFoot",particles={108,109,110}},{Name="RightUpperArm",particles={108,109,110}},{Name="LeftUpperArm",particles={108,109,110}},{Name="RightLowerArm",particles={108,109,110}},{Name="LeftLowerArm",particles={108,109,110}}}
A["butterfly"]={{Name="Left Leg",attachments={{CFrame={0.5,-1,0.3288,1,0,0,0,1,0,0,0,1},Name="Attachment",children={118}},{CFrame={0.5,0,0.3288,1,0,0,0,1,0,0,0,1},Name="Attachment",children={119}}}},{Name="Torso",attachments={{CFrame={2.1859,0.0339,1.9881,0.8228,-0.5684,0,0,0,-1,0.5684,0.8228,0},Name="Attachment",children={120}},{CFrame={-2.186,-0.034,2.012,0.8228,-0.5684,0,0,0,1,-0.5684,-0.8228,0},Name="Attachment",children={120}}},particles={121,122,123,121,122,123}}}
A["chains"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}},{CFrame={-0.4334,0.1817,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={124}},{CFrame={-0.4335,-4.1138,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={125,126}}},particles={127,128,129,130,131}},{ExtraPart=true,Name="Beams",ParentPart="Torso",RelativeCFrame={0,0.7848,1.2834,0,0,1,0,1,0,-1,0,0},Size={1.0132,1.0132,1.0132},attachments={{CFrame={-1.0467,3.3003,-5.8286,1,0,0,0,-0.9063,0.4226,0,-0.4226,-0.9063},Name="LeftStar1",children={132,133,134}},{CFrame={4.4715,0.3633,0.6994,1,0,0,0,-0.9063,0.4226,0,-0.4226,-0.9063},Name="BehindStar1",children={132,133,134}},{CFrame={-2.5341,-1.5817,0.7721,1,0,0,0,1,0,0,0,1},Name="BehindStar1",children={133,132,134}},{CFrame={0.8491,-2.7489,-5.6012,1,0,0,0,1,0,0,0,1},Name="LeftStar1",children={132,133,134}},{CFrame={4.4552,1.9201,-2.8523,1,0,0,0,1,0,0,0,1},Name="LeftStar1",children={132,133,134}},{CFrame={2.8553,4.1016,2.4673,1,0,0,0,1,0,0,0,1},Name="LeftStar1",children={132,133,134}},{CFrame={0.8491,1.8597,5.2061,1,0,0,0,-0.9063,0.4226,0,-0.4226,-0.9063},Name="LeftStar1",children={132,133,134}},{CFrame={-1.0467,0.3344,4.4198,1,0,0,0,1,0,0,0,1},Name="LeftStar1",children={132,133,134}},{CFrame={2.6302,-0.1738,-5.4716,1,0,0,0,-0.9063,0.4226,0,-0.4226,-0.9063},Name="LeftStar1",children={132,133,134}},{CFrame={-2.7389,0.3697,-1.5276,1,0,0,0,-0.9063,0.4226,0,-0.4226,-0.9063},Name="Yu",children={132,133,134}}},beams={135,136,135,136,137,138,138,137,135,136,135,136,139,140,141,142}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}}}
A["cloudy"]={{Name="HumanoidRootPart",attachments={{CFrame={0.23,5.36,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={0,0.1,0,1,0,0,0,1,0,0,0,1},Name="spin",children={}}},particles={143,144,145,146}}}
A["cloudy2"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}},{CFrame={0,0.22,0,1,0,0,0,1,0,0,0,1},Name="Vòng",children={147,148}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}},{CFrame={0,6.57,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={0,-2.8489,0,1,0,0,0,1,0,0,0,1},Name="Ground",children={149,150}},{CFrame={0,-3.6,0,1,0,0,0,1,0,0,0,1},Name="2.3",children={}},{CFrame={0,0.98,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={}},{CFrame={0,-2.55,0,1,0,0,0,1,0,0,0,1},Name="Floating",children={151}},{CFrame={0,-1.77,0,1,0,0,0,1,0,0,0,1},Name="Sao",children={}}}},{ExtraPart=true,Name="FallingStar",ParentPart="HumanoidRootPart",RelativeCFrame={3.7854,3.7501,0.25,0.7071,0.7071,0,-0.7071,0.7071,0,0,0,1},Size={8.5,0.5,7.5},particles={152,153,154}}}
A["collapse"]={{Name="UpperTorso",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment0",children={155}},{CFrame={-0.3586,0.8031,0.374,1,0,0,0,1,0,0,0,1},Name="cape",children={}}},particles={156,157,158,159}},{Name="HumanoidRootPart",attachments={{CFrame={2.7498,0.07,-0.6409,1,0,0,0,1,0,0,0,1},Name="Attachment3",children={}},{CFrame={-3.9444,0.07,-0.6409,1,0,0,0,1,0,0,0,1},Name="Attachment4",children={}},{CFrame={-0.4995,0.2168,-0.6481,1,0,0,0,1,0,0,0,1},Name="Attachment1",children={160,161,162,163}},{CFrame={0,-3.1638,0,1,0,0,0,1,0,0,0,1},Name="Attachment2",children={164,165}}}}}
A["dust"]={{Name="LeftUpperLeg",particles={166,167,168,168,169,170,171,172,173,174,175}},{Name="RightUpperArm",particles={166,167,168,168,169,170,171,172,174,173,175}},{Name="RightUpperLeg",particles={166,167,168,168,169,170,171,173,174,172,175}},{Name="Head",attachments={{CFrame={0,11.6,0,1,0,0,0,1,0,0,0,1},Name="Attachment1",children={}},{CFrame={0,1.3,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={176,177}}},particles={175,166,174,173,172,171,170,169,167,168,168}},{Name="LeftUpperArm",particles={167,168,168,169,170,171,172,174,173,175}},{Name="UpperTorso",attachments={{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment1",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment1",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={-6.2435,1.2981,2.9529,1,0,0,0,0.9943,-0.1067,0,0.1067,0.9943},Name="End",children={}},{CFrame={5.9881,1.3011,3.1182,1,0,0,0,0.9943,-0.1067,0,0.1067,0.9943},Name="End2",children={}}},beams={178,179,180,181,182,183},particles={184,166,175,167,168,168,169,170,171,173,174,172}}}
A["energy"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}},{CFrame={0,5.6,-6.0424,1,0,0,0,1,0,0,0,1},Name="starlight",children={185,186}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}},particles={187,188,189,190,191}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}},particles={192,193,194,195}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="TorsoAttachment",children={196,197,198,199,200}},{CFrame={0.0726,0.0159,0,0.9999,0.0138,0,-0.0138,0.9999,0,0,0,1},Name="Attachment",children={201}},{CFrame={0,-2.9661,0,1,0,0,0,1,0,0,0,1},Name="3",children={202,203}}}}}
A["evil"]={{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}},{CFrame={0,-2.92,0,0,-1,0,0,0,1,-1,0,0},Name="Ground",children={204,205,206}},{CFrame={0,-3.6,0,1,0,0,0,1,0,0,0,1},Name="1",children={}},{CFrame={0,6.57,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={0,5.0226,0,0,-1,0,0,0,1,-1,0,0},Name="Face",children={207,208}}}},{ExtraPart=true,Name="FogOrSmt",ParentPart="HumanoidRootPart",RelativeCFrame={0,1,-0.05,1,0,0,0,1,0,0,0,1},Size={9,8,8.5},particles={209,210,211}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}},particles={212}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}},particles={212}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}},particles={212}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}},particles={212}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}},particles={212}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}},particles={212}}}
A["expand"]={{Name="Head",particles={213,214}},{Name="UpperTorso",attachments={{CFrame={0,0.8354,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={215,216,217,218}}},particles={219,220,221,222,223}},{Name="RightHand",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={224,225,226,227,228,229}}}},{Name="LeftHand",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={225,229,227,226,228,224}}}}}
A["fast"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}},{CFrame={0,3.7047,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={230,231,232,233,234}}}}}
A["flowers"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}},{Name="Ambience",attachments={{CFrame={-1.1881,0.2193,-2.3792,0.7313,0.0321,0.6813,0.0595,0.9921,-0.1107,-0.6794,0.1215,0.7236},Name="Attachment",children={}},{CFrame={-1.0199,0.1796,2.4096,0.9116,-0.0513,-0.4078,0.0554,0.9985,-0.0018,0.4073,-0.0209,0.9131},Name="Attachment",children={}},{CFrame={0.5775,0.2407,-2.3528,0.5354,0,0.8446,0.3104,0.93,-0.1967,-0.7855,0.3675,0.4979},Name="Attachment",children={}},{CFrame={-0.6578,1.336,-3.1366,0.9042,0,-0.4271,0.0812,0.9818,0.1718,0.4194,-0.19,0.8877},Name="Attachment",children={}},{CFrame={-0.3052,1.3152,3.4398,0.6676,-0.7442,-0.0222,0.3095,0.2503,0.9174,-0.6771,-0.6193,0.3974},Name="Attachment",children={}},{CFrame={1.236,3.8457,-2.9665,-0.6242,-0.5764,0.5274,-0.4195,-0.3222,-0.8487,0.659,-0.751,-0.0407},Name="Attachment",children={}},{CFrame={1.236,0.2407,2.6126,-0.5354,0,-0.8446,0.3104,0.93,-0.1967,0.7855,-0.3675,-0.4979},Name="Attachment",children={}},{CFrame={0.5775,4.1238,3.0263,0.6242,0.5764,-0.5274,-0.4195,-0.3222,-0.8487,-0.659,0.751,0.0407},Name="Attachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={235,236,237}},{CFrame={0.9853,1.539,-0.3246,-0.213,-0.0487,0.9758,-0.2229,0.9749,0,-0.9513,-0.2175,-0.2185},Name="Attachment",children={238}},{CFrame={-1.1764,1.539,0.4843,0.1119,-0.3879,-0.9149,0.5009,0.8171,-0.2852,0.8582,-0.4264,0.2858},Name="Attachment",children={238}},{CFrame={-0.8873,3.396,0.1283,0.0372,-0.3496,-0.9361,-0.3559,-0.88,0.3145,-0.9338,0.3215,-0.1572},Name="Attachment",children={238}},{CFrame={0.5,4.4363,-1.1849,0.7552,0.2095,0.6211,-0.2396,-0.7938,0.559,0.6101,-0.571,-0.5493},Name="Attachment",children={238}}},particles={239}}}
A["flowers2"]={{Name="UpperTorso",particles={240,241,242,243}},{Name="HumanoidRootPart",attachments={{CFrame={0,-2.8479,0,1,0,0,0,1,0,0,0,1},Name="Attachment3",children={244,245}}}}}
A["greenleafs"]={{Name="Right Leg",particles={246,246,246,246,246}},{Name="Left Leg",particles={247,247,247,247,247}},{Name="Torso",particles={246,246,246,246,246,248,249}},{Name="Right Arm",particles={247,247,247,247,247}},{Name="Left Arm",particles={247,247,247,247,247}},{Name="Head",particles={247,247,247}}}
A["halo"]={{Name="HumanoidRootPart",attachments={{CFrame={0,-2.88,0.06,1,0,0,0,1,0,0,0,1},Name="Main",children={250,251,252,253}},{CFrame={0,-2.8,0,1,0,0,0,1,0,0,0,1},Name="Specs",children={254}},{CFrame={0,7.8,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={}},{CFrame={0,-3.6,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={}}},particles={255}},{ExtraPart=true,Name="Tia",ParentPart="HumanoidRootPart",RelativeCFrame={-0.21,-3.5611,0.2773,0,0,1,0,1,0,-1,0,0},Size={3.6,1,5.7},particles={256}},{Name="Torso",attachments={{CFrame={-0.0001,0.0001,0,0.9397,0.342,0,-0.342,0.9397,0,0,0,1},Name="Spin",children={}}},particles={257}},{Name="Head",attachments={{CFrame={0,1.5572,0.8687,1,0,0,0,0.8481,-0.5299,0,0.5299,0.8481},Name="Attachment",children={258,259,260,258,261,262}}}}}
A["hearts"]={{Name="HumanoidRootPart",attachments={{CFrame={0,-2.6999,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={263,264}}}},{Name="LeftLowerLeg",particles={265,266,267,268}},{Name="LeftFoot",particles={266,265,268,267}},{Name="LowerTorso",particles={265,267,268,266}},{Name="LeftUpperArm",particles={266,267,268,265}},{Name="RightFoot",particles={266,268,265,267}},{Name="RightUpperArm",particles={265,268,266,267}},{Name="LeftLowerArm",particles={267,268,265,266}},{Name="Head",particles={269,270,271}},{Name="RightLowerLeg",particles={265,266,267,268}},{Name="LeftUpperLeg",particles={268,266,267,265}},{Name="RightLowerArm",particles={266,267,265,268}},{Name="RightUpperLeg",particles={265,268,267,266}},{Name="RightHand",particles={268,265,266,267}},{Name="UpperTorso",particles={272,273,274,275}},{Name="LeftHand",particles={265,267,268,266}}}
A["hearts2"]={{Name="RightUpperLeg",particles={276,277,278,279}},{Name="LowerTorso",particles={276,277,278,279}},{Name="RightLowerLeg",particles={276,277,278,279}},{Name="RightFoot",particles={276,277,278,279}},{Name="LeftUpperLeg",particles={276,277,278,279}},{Name="UpperTorso",particles={280,281,282,283}},{Name="LeftLowerLeg",particles={276,277,278,279}},{Name="LeftFoot",particles={276,277,278,279}},{Name="RightUpperArm",particles={276,277,278,279}},{Name="LeftUpperArm",particles={276,277,278,279}},{Name="RightLowerArm",particles={276,277,278,279}},{Name="LeftLowerArm",particles={276,277,278,279}},{Name="RightHand",particles={276,277,278,279}},{Name="LeftHand",particles={276,277,278,279}},{Name="Head",particles={284,285,286}},{Name="HumanoidRootPart",attachments={{CFrame={0,-2.6999,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={287,288}}}}}
A["minimal"]={{Name="RightUpperLeg",particles={289,290}},{Name="LowerTorso",particles={289,290}},{Name="RightLowerLeg",particles={289,290}},{Name="RightFoot",particles={289,290}},{Name="LeftUpperLeg",particles={289,290}},{Name="UpperTorso",particles={289,290}},{Name="LeftLowerLeg",particles={289,290}},{Name="LeftFoot",particles={289,290}},{Name="RightUpperArm",particles={289,290}},{Name="LeftUpperArm",particles={289,290}},{Name="RightLowerArm",particles={289,290}},{Name="LeftLowerArm",particles={289,290}},{Name="RightHand",particles={289,290}},{Name="LeftHand",particles={289,290}},{Name="Head",particles={289,290}},{Name="HumanoidRootPart",attachments={{CFrame={0,-0.2521,0,1,0,0,0,1,0,0,0,1},Name="Faces",children={291,292}},{CFrame={0,0.9527,0,1,0,0,0,1,0,0,0,1},Name="Cards",children={293}},{CFrame={0,-2.0291,0,1,0,0,0,1,0,0,0,1},Name="Light",children={}},{CFrame={0,-0.9675,0,1,0,0,0,1,0,0,0,1},Name="Particle",children={294,295,296}}}}}
A["moon"]={{Name="HumanoidRootPart",attachments={{CFrame={0,-3.6,0,1,0,0,0,1,0,0,0,1},Name="2.3",children={}},{CFrame={0.23,5.766,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={0,-2.8,0,1,0,0,0,1,0,0,0,1},Name="Specs",children={297}},{CFrame={0.2999,6.6429,0.2,1,0,0,0,1,0,0,0,1},Name="Mây",children={298}},{CFrame={-2.6791,5.2979,0.2,1,0,0,0,1,0,0,0,1},Name="Mây",children={299}},{CFrame={3.6209,5.7239,0.2,1,0,0,0,1,0,0,0,1},Name="Mây",children={300}},{CFrame={0,9.9999,0.6,1,0,0,0,1,0,0,0,1},Name="moon",children={301}},{CFrame={0,0,0,0.7306,0,-0.6828,0,1,0,0.6828,0,0.7306},Name="Chòm sao",children={}},{CFrame={0,-2.215,0,0,-1,0,0,0,1,-1,0,0},Name="Middle",children={302,303,304}}}},{ExtraPart=true,Name="VFX1",ParentPart="HumanoidRootPart",RelativeCFrame={0,1.0535,0,1,0,0,0,1,0,0,0,1},Size={7.8686,6.1489,8.03},particles={305}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Sương",children={306}}}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}}}
A["orbits"]={{Name="HumanoidRootPart",attachments={{CFrame={0,3.75,0,1,0,0,0,1,0,0,0,1},Name="1",children={}},{CFrame={0,-2.92,0,0,-1,0,0,0,1,-1,0,0},Name="Middle",children={307,308}},{CFrame={0,-3.6,0,1,0,0,0,1,0,0,0,1},Name="2.3",children={}},{CFrame={0,-2.8,0,1,0,0,0,1,0,0,0,1},Name="Specs",children={309,310}}},particles={311}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}}}
A["planet"]={{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}},{CFrame={-0.0324,-3.3635,-0.3498,0.9996,0.0001,0.0268,-0.0001,1,-0.0001,-0.0268,0.0001,0.9996},Name="Quake",children={312,313,314,315,316,317,318,319,320,321,322,323,324,325,326}},{CFrame={0,-2.3535,0,1,0,0,0,1,0,0,0,1},Name="Ground",children={}},{CFrame={0,5.5882,-0.3987,1,0,0,0,1,0,0,0,1},Name="Attachment3",children={327,328,329,330,331,332,333,334,335,336}},{CFrame={0,5.5882,-0.3987,1,0,0,0,1,0,0,0,1},Name="Attachment3",children={337,338,339,340,341,342}},{CFrame={-0.004,-2.5478,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={343,344,345}},{CFrame={-0.004,-2.5478,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={345,344,343}},{CFrame={-0.004,-2.4672,0,1,0,0,0,1,0,0,0,1},Name="A1",children={}},{CFrame={-0.004,-2.4672,0,1,0,0,0,1,0,0,0,1},Name="A1",children={}},{CFrame={-0.004,-2.6283,0,1,0,0,0,1,0,0,0,1},Name="A0",children={}},{CFrame={-0.004,-2.6283,0,1,0,0,0,1,0,0,0,1},Name="A0",children={}}}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}}}
A["planet2"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}},{CFrame={-1.4534,0,-0.5544,-1,0,0,0,1,0,0,0,-1},Name="Centre",children={}},{CFrame={0.5129,7.9828,-8.4892,-0.4055,-0.4056,0.8192,-0.6539,0.7549,0.05,-0.6387,-0.5154,-0.5714},Name="Galaxy",children={346,347,348,349,350,351,352,353,354,355,356,357,358,359,360}},{CFrame={0.0354,-3.2,-0.0303,1,0,0,0,1,0,0,0,1},Name="Ground",children={361,362,363,364}},{CFrame={-2.1241,0.8897,-2.0514,-0.6836,0.7298,-0.0073,-0.1743,-0.1535,0.9727,0.7088,0.6662,0.2321},Name="Head",children={365,366,367,368}}},particles={369,370}}}
A["pop"]={{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}},{ExtraPart=true,Name="FogOrSmt",ParentPart="HumanoidRootPart",RelativeCFrame={0,0,-0.05,1,0,0,0,1,0,0,0,1},Size={7,6,6.5},particles={371,372,373,374}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}},{CFrame={0,-1.7,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={375}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}},particles={376}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}}}
A["risen"]={{Name="HumanoidRootPart",attachments={{CFrame={-3.7431,1.2095,0,-0.7071,-0.7071,0,0.7071,-0.7071,0,0,0,1},Name="2",children={}},{CFrame={1.0228,5.9754,0,-0.7071,-0.7071,0,0.7071,-0.7071,0,0,0,1},Name="2.3",children={}},{CFrame={3.4711,5.1594,1.9235,-0.7071,-0.7071,0,0.7071,-0.7071,0,0,0,1},Name="2.3",children={}},{CFrame={-1.2949,0.3934,1.9235,-0.7071,-0.7071,0,0.7071,-0.7071,0,0,0,1},Name="2",children={}},{CFrame={-0.3373,6.7915,-1.9235,-0.7071,-0.7071,0,0.7071,-0.7071,0,0,0,1},Name="2.3",children={}},{CFrame={-5.1033,2.0256,-1.9235,-0.7071,-0.7071,0,0.7071,-0.7071,0,0,0,1},Name="2",children={}},{CFrame={5.1033,3.5272,3.0777,-0.7071,-0.7071,0,0.7071,-0.7071,0,0,0,1},Name="2.3",children={}},{CFrame={0.3373,-1.2388,3.0777,-0.7071,-0.7071,0,0.7071,-0.7071,0,0,0,1},Name="2",children={}},{CFrame={0,-2.1544,0,1,0,0,0,1,0,0,0,1},Name="Specs",children={377,378}},{CFrame={0,-2.2236,0,1,0,0,0,1,0,0,0,1},Name="HighAttachment",children={379,380,381,382}},{CFrame={0,2.5622,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={}}},beams={383},particles={384}},{ExtraPart=true,Name="VFX1",ParentPart="HumanoidRootPart",RelativeCFrame={-0.1394,0.4027,-0.3546,1,0,0,0,1,0,0,0,1},Size={8.3933,4.1155,8.9252},particles={385,386}},{ExtraPart=true,Name="eye",ParentPart="HumanoidRootPart",RelativeCFrame={0.0116,-2.5544,-0.0039,1,0,0,0,1,0,0,0,1},Size={0.7694,0.7694,0.7694},attachments={{CFrame={-3.456,0,4.1966,0.6428,0,0.7661,0,1,0,-0.7661,0,0.6428},Name="EYE 1",children={387,388}},{CFrame={3.5868,0,-4.1966,0.6428,0,0.7661,0,1,0,-0.7661,0,0.6428},Name="EYE 1",children={387,388}},{CFrame={-4.1312,0,-3.5214,0.7661,0,-0.6428,0,1,0,0.6428,0,0.7661},Name="EYE 1",children={387,388}},{CFrame={4.262,0,3.5214,0.7661,0,-0.6428,0,1,0,0.6428,0,0.7661},Name="EYE 1",children={387,388}}}},{ExtraPart=true,Name="BH",ParentPart="HumanoidRootPart",RelativeCFrame={0.0116,0.1522,-0.0039,1,0,0,0,1,0,0,0,1},Size={0.7694,0.7694,0.7694},attachments={{CFrame={3.8278,-0.1539,0,1,0,0,0,1,0,0,0,1},Name="EYE 1",children={389,390,391,392,393,394,395,396,397,398}}}},{Name="Left Arm",attachments={{CFrame={0,0.7694,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-0.7694,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-0.7694,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,0.7694,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-0.7694,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-0.7694,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,0.7694,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.3847,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.3847,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-0.7694,0.7694,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={0.7694,0.7694,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-0.7694,-0.3847,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-0.7694,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-0.7694,0.3847,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}},particles={399}},{Name="Head",attachments={{CFrame={0,0.4616,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.4616,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.4616,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}}}
A["scorching"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}},{Name="Scorching",attachments={{CFrame={0.1212,1.7,0.0432,0,0,-1,0,1,0,1,0,0},Name="Head",children={}},{CFrame={0.1212,-2.8629,0.0432,0,0,-1,0,1,0,1,0,0},Name="Ground",children={400,401,402}},{CFrame={0.1212,0,0.0432,0,0,-1,0,1,0,1,0,0},Name="Centre",children={403}},{CFrame={-6.4788,1.1,0.0432,0,0,-1,0.5,0.866,0,0.866,-0.5,0},Name="Beams",children={}},{CFrame={5.8212,1.1,0.0432,0,0,-1,0.5,0.866,0,0.866,-0.5,0},Name="Beams",children={}},{CFrame={5.8212,6,-3.0569,0,0,-1,-0.5735,0.8192,0,0.8192,0.5735,0},Name="Beams",children={}},{CFrame={-6.4788,6,-3.0569,0,0,-1,-0.5735,0.8192,0,0.8192,0.5735,0},Name="Beams",children={}},{CFrame={0.1212,2.7,-0.0069,0,0,-1,0,1,0,1,0,0},Name="Head",children={404,405,406}}},particles={407,408}},{ExtraPart=true,Name="Sun",ParentPart="Scorching",RelativeCFrame={-0.4291,8.3769,6.342,0,0,1,0.9397,0.342,0,-0.342,0.9397,0},Size={7.2,7.2,7.2},attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Centre",children={409,410,411,412,413,414,415}}}}}
A["shatterspace"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}},{Name="Root",attachments={{CFrame={0,7.168,-0.0168,1,0,0,0,1,0,0,0,1},Name="Attachment",children={}},{CFrame={0,-2.8723,-0.0168,1,0,0,0,1,0,0,0,1},Name="Attachment",children={}},{CFrame={0,-2.7957,0,0,-1,0,1,0,0,0,0,1},Name="Bloww",children={416,417}},{CFrame={0,-3,0.2,1,0,0,0,1,0,0,0,1},Name="| floor |",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="TorsoAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="TorsoAttachment",children={418,419,420,421,422}}}},{Name="Part",attachments={{CFrame={0,0.3,0,1,0,0,0,1,0,0,0,1},Name="stars and space",children={423,424}},{CFrame={0,-0.6,0,1,0,0,0,1,0,0,0,1},Name="| star |",children={425}}},particles={426,427}}}
A["sky"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}},{CFrame={0,4,0.4,1,0,0,0,1,0,0,0,1},Name="void",children={428,429,430}}},particles={431,432,433}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}},particles={431,432,433}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}},{CFrame={0,-1,0,0.7071,0,-0.7071,0,1,0,0.7071,0,0.7071},Name="Attachment",children={}}},particles={431,432,433}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}},{CFrame={0,-1,0,-0.7071,0,-0.7071,0,1,0,0.7071,0,-0.7071},Name="Attachment",children={}}},particles={431,432,433}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}},particles={431,432,433}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}},particles={431,432,433}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}}}
A["smoke"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}},particles={434,435,436,435,437,438,439,440}}}
A["snowflakes"]={{Name="UpperTorso",particles={441,442,443,444}},{Name="HumanoidRootPart",attachments={{CFrame={0,-2.8479,0,1,0,0,0,1,0,0,0,1},Name="Attachment3",children={445,446,447}}}}}
A["snowflakes2"]={{Name="Right Leg",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="Top",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="Bottom",children={}}},particles={448,449,450,451,452}},{Name="Left Leg",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="Top",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="Bottom",children={}}},particles={448,450,449,451,452}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="Top",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Glow",children={453}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="Bottom",children={}},{CFrame={0,-3,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={0,2.125,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={0,5.75,1,0,-1,0,0,0,1,-1,0,0},Name="1TopSymbol",children={}},{CFrame={0,-1.25,1,0,-1,0,0,0,1,-1,0,0},Name="1BottomSymbol",children={}}},particles={448,450,449,451,452}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="Top",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="Bottom",children={}}},particles={448,450,449,451,452}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="Top",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="Bottom",children={}}},particles={448,450,449,451,452}},{Name="Head",attachments={{CFrame={0,0.625,0,1,0,0,0,1,0,0,0,1},Name="Top",children={}},{CFrame={0,-0.5,0,1,0,0,0,1,0,0,0,1},Name="Bottom",children={}}},particles={454,455,456,457,458}}}
A["sparkle"]={{Name="HumanoidRootPart",attachments={{CFrame={0,-2.86,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={459,460,461,462}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="mid",children={463}}},particles={464,465}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}},{CFrame={0,-0.1,0,1,0,0,0,1,0,0,0,1},Name="sTAR",children={466}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Diamond",children={467,468,469}}}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}}}
A["stardom"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}}}},{Name="Main",attachments={{CFrame={0,-2.982,0,1,0,0,0,1,0,0,0,1},Name="Ground",children={470,471,472}},{CFrame={-0.05,2.158,0.004,1,0,0,0,1,0,0,0,1},Name="Head",children={473,474,475}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment",children={476}}},particles={477,478}},{ExtraPart=true,Name="1",ParentPart="Rotation",RelativeCFrame={0,-3,-3.2,1,0,0,0,1,0,0,0,1},Size={1,1,1},attachments={{CFrame={0,0,0,0.4226,0,0.9063,0,1,0,-0.9063,0,0.4226},Name="Attachment",children={479,480,481,482}}}},{ExtraPart=true,Name="2",ParentPart="Rotation",RelativeCFrame={0,-3,3.2,1,0,0,0,1,0,0,0,1},Size={1,1,1},attachments={{CFrame={0,0,0,0.4226,0,0.9063,0,1,0,-0.9063,0,0.4226},Name="Attachment",children={480,479,481,482}}}}}
A["starlight"]={{Name="HumanoidRootPart",attachments={{CFrame={0,-2,0,1,0,0,0,1,0,0,0,1},Name="asap",children={483}},{CFrame={0,0.0001,0,1,0,0,0,1,0,0,0,1},Name="blink",children={484}},{CFrame={0,2,0,1,0,0,0,1,0,0,0,1},Name="danger",children={485}},{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="tengkorak",children={486}},{CFrame={0,-1,0.412,1,0,0,0,1,0,0,0,1},Name="petir",children={487}}}}}
A["starlight2"]={{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}},{CFrame={0,-2.1801,0,1,0,0,0,1,0,0,0,1},Name="Vòng",children={488,489,490,491,492,493}},{CFrame={0.7267,6.3659,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={0,8.5909,0,1,0,0,0,1,0,0,0,1},Name="1",children={494,495,496,497,498}},{CFrame={0,-2.6161,0,1,0,0,0,1,0,0,0,1},Name="1",children={}},{CFrame={0.7267,-2.6161,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={-0.7267,-2.6161,0,1,0,0,0,1,0,0,0,1},Name="3",children={}},{CFrame={-0.7267,6.3659,0,1,0,0,0,1,0,0,0,1},Name="3",children={}},{CFrame={0,-2.1647,0,1,0,0,0,1,0,0,0,1},Name="Ground",children={499,499,500,500}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Rainbow",children={501}}}},{ExtraPart=true,Name="Ground",ParentPart="HumanoidRootPart",RelativeCFrame={0.045,-1.2721,-0.3274,0,0,-1,0,1,0,1,0,0},Size={6.0306,0.3771,6.3659},particles={502,503}},{Name="Left Arm",attachments={{CFrame={0,0.7267,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-0.7267,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-0.7267,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,0.7267,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-0.7267,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-0.7267,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Head",attachments={{CFrame={0,0.436,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.436,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.436,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,0.7267,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.3634,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.3634,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-0.7267,0.7267,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={0.7267,0.7267,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-0.7267,-0.3634,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-0.7267,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-0.7267,0.3634,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}},{CFrame={-1.4534,-0.2834,0.218,1,0,0,0,1,0,0,0,1},Name="n1",children={}},{CFrame={1.3081,-0.2834,0.218,1,0,0,0,1,0,0,0,1},Name="n2",children={}},{CFrame={-6.9037,2.0371,2.2079,1,0,0,0,1,0,0,0,1},Name="n2",children={}},{CFrame={7.703,2.0371,2.2079,1,0,0,0,1,0,0,0,1},Name="n1",children={}}},particles={504}}}
A["stars"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment0",children={505,506,507}},{CFrame={2.4068,-1.387,-2.5441,-0.1562,-0.6836,0.713,-0.0245,0.7243,0.6891,-0.9874,0.0902,-0.1298},Name="Attachment1",children={508,509}},{CFrame={4.5334,2.3562,3.8017,-0.2058,-0.41,-0.8886,0.2176,0.8661,-0.45,0.9541,-0.286,-0.0891},Name="Attachment2",children={508,509}},{CFrame={1.9973,1.8726,1.7974,0.3563,-0.4086,0.8403,-0.8196,0.2953,0.4911,-0.4487,-0.8637,-0.2296},Name="Attachment3",children={508,509}},{CFrame={-4.8568,-0.394,0.169,-0.4827,0.7415,0.4661,0.8696,0.4688,0.1548,-0.1037,0.4801,-0.8711},Name="Attachment4",children={508,509}},{CFrame={3.9658,0.6729,-1.2304,0.8538,-0.4773,-0.2079,0.5202,0.7969,0.307,0.0191,-0.3703,0.9287},Name="Attachment5",children={510,509}},{CFrame={2.5827,2.6784,2.7431,-0.5902,-0.6784,0.4376,-0.7718,0.6331,-0.0595,-0.2367,-0.3728,-0.8972},Name="Attachment6",children={511,512}},{CFrame={-2.2706,-1.3201,-1.9435,0.2816,0.8933,0.3504,-0.2668,0.4236,-0.8656,-0.9217,0.1503,0.3576},Name="Attachment7",children={510,509}},{CFrame={0,-2.9,0,1,0,0,0,1,0,0,0,1},Name="Smoke",children={513,514,515,516,517,518}},{CFrame={0,4.5,3,1,0,0,0,1,0,0,0,1},Name="Star",children={519,520}},{CFrame={-2.7069,2.3703,0.9937,0.8614,0.0086,0.5079,-0.0414,0.9977,0.0534,-0.5063,-0.067,0.8598},Name="Stars0",children={521,522}},{CFrame={-6.3251,3.0819,3.1682,0.8642,-0.4373,-0.2488,0.4631,0.8847,0.0534,0.1968,-0.1614,0.9671},Name="Stars1",children={}},{CFrame={-3.9134,3.5041,2.799,0.9756,-0.2191,0.0099,0.2183,0.9744,0.0534,-0.0213,-0.0499,0.9985},Name="Stars2",children={}}}}}
A["stars2"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="Attachment0",children={523,524,525}},{CFrame={2.4068,-1.387,-2.5441,-0.1562,-0.6836,0.713,-0.0245,0.7243,0.6891,-0.9874,0.0902,-0.1298},Name="Attachment1",children={526,527}},{CFrame={4.5334,2.3562,3.8017,-0.2058,-0.41,-0.8886,0.2176,0.8661,-0.45,0.9541,-0.286,-0.0891},Name="Attachment2",children={526,527}},{CFrame={1.9973,1.8726,1.7974,0.3563,-0.4086,0.8403,-0.8196,0.2953,0.4911,-0.4487,-0.8637,-0.2296},Name="Attachment3",children={526,527}},{CFrame={-4.8568,-0.394,0.169,-0.4827,0.7415,0.4661,0.8696,0.4688,0.1548,-0.1037,0.4801,-0.8711},Name="Attachment4",children={526,527}},{CFrame={3.9658,0.6729,-1.2304,0.8538,-0.4773,-0.2079,0.5202,0.7969,0.307,0.0191,-0.3703,0.9287},Name="Attachment5",children={528,527}},{CFrame={2.5827,2.6784,2.7431,-0.5902,-0.6784,0.4376,-0.7718,0.6331,-0.0595,-0.2367,-0.3728,-0.8972},Name="Attachment6",children={528,527}},{CFrame={-2.2706,-1.3201,-1.9435,0.2816,0.8933,0.3504,-0.2668,0.4236,-0.8656,-0.9217,0.1503,0.3576},Name="Attachment7",children={528,527}},{CFrame={0,-2.9,0,1,0,0,0,1,0,0,0,1},Name="Smoke",children={529,530,531,532,533,534}},{CFrame={0,4.5,3,1,0,0,0,1,0,0,0,1},Name="Star",children={535,536}},{CFrame={-2.7069,2.3703,0.9937,0.8614,0.0086,0.5079,-0.0414,0.9977,0.0534,-0.5063,-0.067,0.8598},Name="Stars0",children={537,538}},{CFrame={-6.3251,3.0819,3.1682,0.8642,-0.4373,-0.2488,0.4631,0.8847,0.0534,0.1968,-0.1614,0.9671},Name="Stars1",children={}},{CFrame={-3.9134,3.5041,2.799,0.9756,-0.2191,0.0099,0.2183,0.9744,0.0534,-0.0213,-0.0499,0.9985},Name="Stars2",children={}}}}}
A["strike"]={{Name="HumanoidRootPart",attachments={{CFrame={0,11.76,0,1,0,0,0,1,0,0,0,1},Name="2",children={}},{CFrame={0,-3.6,0,1,0,0,0,1,0,0,0,1},Name="2.3",children={}},{CFrame={0,-2.8,0,1,0,0,0,1,0,0,0,1},Name="Specs",children={539}},{CFrame={0.1,-2.85,-0.1,1,0,0,0,1,0,0,0,1},Name="v",children={540,541,542}}},particles={543,544,544}},{ExtraPart=true,Name="Tia",ParentPart="HumanoidRootPart",RelativeCFrame={-0.251,-3.52,-0.325,0,0,1,0,1,0,-1,0,0},Size={10.6,0.1,12.4},particles={545}},{ExtraPart=true,Name="VFX1",ParentPart="HumanoidRootPart",RelativeCFrame={0.079,0.4184,0.0089,0,0,-1,0,1,0,1,0,0},Size={9.3086,11.499,9.5},particles={546,547}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}},particles={548}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}},particles={548}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}},particles={549}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}},{CFrame={-0.16,0.16,-0.56,1,0,0,0,1,0,0,0,1},Name="Attachment",children={550}},{CFrame={0.17,0.16,-0.56,1,0,0,0,1,0,0,0,1},Name="Attachment",children={550}}}}}
A["studio"]={{Name="HumanoidRootPart",attachments={{CFrame={0,-2.8479,0,1,0,0,0,1,0,0,0,1},Name="Attachment19",children={}},{CFrame={4.1561,0.2579,2.7163,0.8151,-0.5794,0,0,0,1,-0.5794,-0.8151,0},Name="Attachment4",children={551}},{CFrame={0,-2.988,0,1,0,0,0,1,0,0,0,1},Name="Attachment20",children={552,553,554,555}},{CFrame={-3.2937,0.2579,-2.3313,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment7",children={556}},{CFrame={-2.0529,0.4019,-3.7916,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment15",children={}},{CFrame={-3.217,0.7272,2.7163,-0.8528,-0.5223,0,0,0.0001,1,-0.5223,0.8528,-0.0001},Name="Attachment1",children={557}},{CFrame={-3.2937,0.2579,-2.3313,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment17",children={}},{CFrame={-2.0529,4.4797,-3.7916,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment8",children={}},{CFrame={-2.866,4.4797,-2.6737,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment9",children={}},{CFrame={-3.8923,4.4797,-1.7453,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment10",children={}},{CFrame={-4.7416,4.4797,-1.0248,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment11",children={}},{CFrame={-4.7416,0.4019,-1.0248,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment12",children={}},{CFrame={-2.866,0.4019,-2.6737,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment13",children={}},{CFrame={-3.8922,0.4019,-1.7454,-0.8273,0.3195,-0.4621,0.058,0.8667,0.4954,0.5588,0.383,-0.7356},Name="Attachment14",children={}},{CFrame={-3.8611,0.8096,-3.2344,-0.3194,-0.8273,-0.4621,-0.8667,0.0579,0.4954,-0.3831,0.5588,-0.7356},Name="Attachment18",children={}},{CFrame={-3.217,-1.3705,2.7163,0.5223,-0.8528,0,0,0,1,-0.8528,-0.5223,0},Name="Attachment2",children={}},{CFrame={-3.217,2.6144,2.7163,0.5223,-0.8528,0,0,0,1,-0.8528,-0.5223,0},Name="Attachment3",children={}},{CFrame={4.1561,-1.8398,2.7163,0.5794,0.815,0,0,0,1,0.815,-0.5794,0},Name="Attachment5",children={}},{CFrame={4.1561,2.1451,2.7163,0.5794,0.815,0,0,0,1,0.815,-0.5794,0},Name="Attachment6",children={}},{CFrame={-2.808,-0.194,-1.5583,-0.3194,-0.8273,-0.4621,-0.8667,0.0579,0.4954,-0.3831,0.5588,-0.7356},Name="Attachment16",children={}}},beams={558,559,560,561,562,563,564,565,566,567},particles={568,569,570,571}}}
A["studio2"]={{Name="HumanoidRootPart",attachments={{CFrame={-0.0001,-2.53,-9.95,0,-1,0,1,0,0,0,0,1},Name="3",children={}},{CFrame={0,-2.53,9.95,0,-1,0,1,0,0,0,0,1},Name="2",children={}}}},{ExtraPart=true,Name="Wave",ParentPart="HumanoidRootPart",RelativeCFrame={-0.4682,1.0791,0.0486,0,0,-1,-1,0,0,0,1,0},Size={8.881,11.174,7.9332},particles={572,573,574,575,576,577,578}},{ExtraPart=true,Name="eye",ParentPart="HumanoidRootPart",RelativeCFrame={-0.006,0.26,-0.1733,1,0,0,0,1,0,0,0,1},Size={1,1,1},attachments={{CFrame={4.1602,0.1736,0,0.9848,0.1736,0,-0.1736,0.9848,0,0,0,1},Name="EYE 1",children={579,580}},{CFrame={-4.1902,0.1736,0,0.9848,-0.1736,0,0.1736,0.9848,0,0,0,1},Name="EYE 1",children={580,579}}}},{ExtraPart=true,Name="Tia",ParentPart="HumanoidRootPart",RelativeCFrame={-0.1472,-2.0094,0.0504,0,0,1,0,1,0,-1,0,0},Size={12.993,0.001,16.565},particles={581}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}},particles={582}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}},particles={582}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}},particles={582}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}},particles={582}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}},particles={582}},{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}},particles={582}}}
A["waves"]={{Name="Head",attachments={{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HairAttachment",children={}},{CFrame={0,0.6,0,1,0,0,0,1,0,0,0,1},Name="HatAttachment",children={}},{CFrame={0,0,-0.6,1,0,0,0,1,0,0,0,1},Name="FaceFrontAttachment",children={}},{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="FaceCenterAttachment",children={}}},particles={583,584}},{Name="HumanoidRootPart",attachments={{CFrame={0,0,0,1,0,0,0,1,0,0,0,1},Name="RootAttachment",children={}},{CFrame={0,-2.8,0,1,0,0,0,1,0,0,0,1},Name="Specs",children={585,586}},{CFrame={0,-2.9389,0,1,0,0,0,1,0,0,0,1},Name="Floor",children={587,588}}}},{ExtraPart=true,Name="Part",ParentPart="HumanoidRootPart",RelativeCFrame={0,-1.5,0,0,0,-1,0,1,0,1,0,0},Size={4,2,2},particles={589,590,591,592,593}},{Name="Left Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="LeftShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftGripAttachment",children={}}},particles={594}},{Name="Left Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="LeftFootAttachment",children={}}}},{Name="Right Arm",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="RightShoulderAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightGripAttachment",children={}}},particles={594}},{Name="Right Leg",attachments={{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="RightFootAttachment",children={}}}},{Name="Torso",attachments={{CFrame={0,1,0,1,0,0,0,1,0,0,0,1},Name="NeckAttachment",children={}},{CFrame={0,0,-0.5,1,0,0,0,1,0,0,0,1},Name="BodyFrontAttachment",children={}},{CFrame={0,0,0.5,1,0,0,0,1,0,0,0,1},Name="BodyBackAttachment",children={}},{CFrame={-1,1,0,1,0,0,0,1,0,0,0,1},Name="LeftCollarAttachment",children={}},{CFrame={1,1,0,1,0,0,0,1,0,0,0,1},Name="RightCollarAttachment",children={}},{CFrame={0,-1,-0.5,1,0,0,0,1,0,0,0,1},Name="WaistFrontAttachment",children={}},{CFrame={0,-1,0,1,0,0,0,1,0,0,0,1},Name="WaistCenterAttachment",children={}},{CFrame={0,-1,0.5,1,0,0,0,1,0,0,0,1},Name="WaistBackAttachment",children={}}}}}

return { pool = E, auras = A }

end

local AURA_NAMES = {
    "angel1", "angel2", "antannas", "aura", "aura2", "aura_44", "bats", "butterfly", "chains", "cloudy",
    "cloudy2", "collapse", "dust", "energy", "evil", "expand", "fast", "flowers", "flowers2", "greenleafs",
    "halo", "hearts", "hearts2", "minimal", "moon", "orbits", "planet", "planet2", "pop", "risen",
    "scorching", "shatterspace", "sky", "smoke", "snowflakes", "snowflakes2", "sparkle", "stardom",
    "starlight", "starlight2", "stars", "stars2", "strike", "studio", "studio2", "waves",
}

local LIMB_FALLBACK = {
    ["Left Leg"] = { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" },
    ["Right Leg"] = { "RightUpperLeg", "RightLowerLeg", "RightFoot" },
    ["Left Arm"] = { "LeftUpperArm", "LeftLowerArm", "LeftHand" },
    ["Right Arm"] = { "RightUpperArm", "RightLowerArm", "RightHand" },
    Torso = { "UpperTorso", "LowerTorso" },
    UpperTorso = { "Torso" },
    LowerTorso = { "Torso" },
    LeftUpperArm = { "Left Arm" }, LeftLowerArm = { "Left Arm" }, LeftHand = { "Left Arm" },
    RightUpperArm = { "Right Arm" }, RightLowerArm = { "Right Arm" }, RightHand = { "Right Arm" },
    LeftUpperLeg = { "Left Leg" }, LeftLowerLeg = { "Left Leg" }, LeftFoot = { "Left Leg" },
    RightUpperLeg = { "Right Leg" }, RightLowerLeg = { "Right Leg" }, RightFoot = { "Right Leg" },
}

local ENUMS = {
    Orientation = Enum.ParticleOrientation,
    Shape = Enum.ParticleEmitterShape,
    ShapeStyle = Enum.ParticleEmitterShapeStyle,
    ShapeInOut = Enum.ParticleEmitterShapeInOut,
    EmissionDirection = Enum.NormalId,
}
local RANGES = { Lifetime = true, Speed = true, RotSpeed = true, Rotation = true }
local SEQUENCES = { Size = true, Transparency = true, Squash = true }

local data, conn, hidden = nil, nil, false
local created, effects = {}, {}

local function toCFrame(t)
    return CFrame.new(t[1], t[2], t[3], t[4], t[5], t[6], t[7], t[8], t[9], t[10], t[11], t[12])
end

local function numberSequence(list)
    local points, last = {}, -1
    for _, key in list do
        if key[1] > last then
            table.insert(points, NumberSequenceKeypoint.new(key[1], key[2], key[3] or 0))
            last = key[1]
        end
    end
    return NumberSequence.new(points)
end

local function colorSequence(list)
    local points, last = {}, -1
    for _, key in list do
        if key[1] > last then
            table.insert(points, ColorSequenceKeypoint.new(key[1], Color3.new(key[2], key[3], key[4])))
            last = key[1]
        end
    end
    return ColorSequence.new(points)
end

local function applyProperties(instance, props)
    for key, value in props do
        if key ~= "A0" and key ~= "A1" then
            pcall(function()
                if key == "Color" then
                    instance.Color = colorSequence(value)
                elseif SEQUENCES[key] then
                    instance[key] = numberSequence(value)
                elseif RANGES[key] then
                    instance[key] = NumberRange.new(value[1], value[2])
                elseif key == "Acceleration" then
                    instance.Acceleration = Vector3.new(value[1], value[2], value[3])
                elseif key == "SpreadAngle" then
                    instance.SpreadAngle = Vector2.new(value[1], value[2])
                elseif ENUMS[key] then
                    instance[key] = ENUMS[key][value]
                else
                    instance[key] = value
                end
            end)
        end
    end
end

local function findLimb(character, name)
    local direct = character:FindFirstChild(name)
    if direct and direct:IsA("BasePart") then
        return direct
    end
    for _, other in LIMB_FALLBACK[name] or {} do
        local part = character:FindFirstChild(other)
        if part and part:IsA("BasePart") then
            return part
        end
    end
    return nil
end

local module = { Names = AURA_NAMES }

function module.GetInstances()
    local list = {}
    for _, entry in ipairs(effects) do
        if entry.inst.Parent then list[#list + 1] = entry.inst end
    end
    return list
end

function module.Unload()
    if conn then conn:Disconnect() conn = nil end
    for _, instance in ipairs(created) do pcall(function() instance:Destroy() end) end
    table.clear(created)
    table.clear(effects)
    hidden = false
end

local function build(name, character)
    data = data or loadAuraData()
    local records = data.auras[name]
    local root = character:FindFirstChild("HumanoidRootPart")
    if not records or not root then return false end
    local pool = data.pool
    local folder = Instance.new("Folder")
    folder.Name = "PW_Aura_" .. name
    folder.Parent = workspace.CurrentCamera
    table.insert(created, folder)
    local extras = {}

    for _, record in records do
        local part
        if record.ExtraPart then
            local parent = extras[record.ParentPart] or findLimb(character, record.ParentPart or "") or root
            part = Instance.new("Part")
            part.Name = record.Name
            part.Size = Vector3.new(record.Size[1], record.Size[2], record.Size[3])
            part.Transparency = 1
            part.CanCollide, part.CanQuery, part.CanTouch = false, false, false
            part.CastShadow = false
            part.Massless = true
            part.Anchored = false
            part.CFrame = parent.CFrame * toCFrame(record.RelativeCFrame)
            local weld = Instance.new("Weld")
            weld.Part0, weld.Part1 = parent, part
            weld.C0 = toCFrame(record.RelativeCFrame)
            weld.Parent = part
            part.Parent = folder
            extras[record.Name] = extras[record.Name] or part
        else
            part = findLimb(character, record.Name)
        end

        if part then
            local namedAttachments, pendingBeams = {}, {}
            local function makeEffect(id, parent)
                local props = pool[id]
                if not props then return end
                local effect
                if props.A0 then
                    effect = Instance.new("Beam")
                    table.insert(pendingBeams, { effect, props.A0, props.A1 })
                else
                    effect = Instance.new("ParticleEmitter")
                    effect.Rate = 20
                end
                applyProperties(effect, props)
                effect.Parent = parent
                table.insert(effects, { inst = effect, enabled = effect.Enabled })
                if parent == part then table.insert(created, effect) end
            end

            for _, att in record.attachments or {} do
                local attachment = Instance.new("Attachment")
                attachment.Name = att.Name
                attachment.CFrame = toCFrame(att.CFrame)
                attachment.Parent = part
                table.insert(created, attachment)
                namedAttachments[att.Name] = namedAttachments[att.Name] or attachment
                for _, id in att.children or {} do
                    makeEffect(id, attachment)
                end
            end
            for _, id in record.beams or {} do
                makeEffect(id, part)
            end
            for _, id in record.particles or {} do
                makeEffect(id, part)
            end
            for _, pending in pendingBeams do
                local beam = pending[1]
                beam.Attachment0 = namedAttachments[pending[2]]
                beam.Attachment1 = namedAttachments[pending[3]]
                if not (beam.Attachment0 and beam.Attachment1) then
                    beam:Destroy()
                end
            end
        end
    end
    return true
end

function module.Load(names, character)
    module.Unload()
    if #names == 0 then return end
    for _, name in names do
        local ok, err = pcall(build, name, character)
        if not ok then warn("[PW_Aura] " .. name .. ": " .. tostring(err)) end
    end

    -- 第一人稱時藏起來，不擋畫面（看鏡頭距離；偽裝會把本尊設成透明，不能用透明度判斷）
    conn = RunService.Heartbeat:Connect(function()
        local head, camera = character:FindFirstChild("Head"), workspace.CurrentCamera
        local hide = head ~= nil and camera ~= nil and (camera.CFrame.Position - head.Position).Magnitude < 3
        if hide == hidden then return end
        hidden = hide
        for _, entry in ipairs(effects) do entry.inst.Enabled = entry.enabled and not hide end
    end)
end

return module
end)()
local player = game:GetService("Players").LocalPlayer
local auraOn, auraConn = false, nil
local auraColor = Color3.fromRGB(133, 220, 255) -- 原本的淡藍色
-- 款式可多選：1 = 原本的天使光環，2 起是 Auras 裡的 46 款
local auraStyles, auraOriginal, auraAmount = { 1 }, true, 1
local auraBase = setmetatable({}, { __mode = "k" }) -- 每個特效原本的顏色、發光、粒子量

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

local function paintEffect(inst, angel, color)
	if not (inst:IsA("ParticleEmitter") or inst:IsA("Beam")) then return end
	local base = auraBase[inst]
	if not base then
		base = { color = inst.Color, emission = inst.LightEmission, rate = inst:IsA("ParticleEmitter") and inst.Rate }
		auraBase[inst] = base
	end
	if base.rate then inst.Rate = base.rate * auraAmount end
	-- 46 款可以保留自己的配色；開了漸變或整體配色就照那邊的顏色
	if not angel and auraOriginal and not syncOn and not auraFade then
		inst.Color, inst.LightEmission = base.color, base.emission
	else
		inst.Color = ColorSequence.new(color)
		-- 原特效是加色發光，黑色會變透明；顏色越暗就越改用一般混色
		local _, _, value = color:ToHSV()
		inst.LightEmission = angel and value or base.emission * value
		if angel and inst:IsA("ParticleEmitter") and GROUND[inst.Texture:match("%d+")] then fadeGround(inst, math.max(value, 0.25)) end
	end
end

local function paintAura()
	local color = auraColor
	if syncOn then
		color = syncColor(os.clock())
	elseif auraFade then
		color = auraColor:Lerp(auraColor2, (1 - math.cos(os.clock() / auraPeriod * math.pi * 2)) / 2)
	end
	for _, inst in ipairs(aura.Engine.GetInstances()) do paintEffect(inst, true, color) end
	for _, inst in ipairs(auras.GetInstances()) do paintEffect(inst, false, color) end
end

local function loadAura(character)
	task.spawn(function()
		if not character:WaitForChild("HumanoidRootPart", 10) then return end
		character:WaitForChild("Head", 5)
		task.wait(0.25)
		-- 等待期間可能已經關掉或又重生了
		if auraOn and player.Character == character then
			aura.Engine.Unload()
			auras.Unload()
			local names = {}
			for _, index in ipairs(auraStyles) do
				if index == 1 then
					aura.Engine.Load(aura.Tree, character)
				else
					table.insert(names, auras.Names[index - 1])
				end
			end
			auras.Load(names, character)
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
	if not on then aura.Engine.Unload() auras.Unload() return end
	auraConn = player.CharacterAdded:Connect(loadAura)
	if player.Character then loadAura(player.Character) end
end

local function setStyles(list)
	-- 多選選單傳進來的是它自己那張表，複製一份才比得出有沒有變
	if table.concat(list, ",") == table.concat(auraStyles, ",") then return end
	auraStyles = table.clone(list)
	aura.Engine.Unload()
	auras.Unload()
	if auraOn and player.Character then loadAura(player.Character) end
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
local visual = visualPage:CreateSection({Name = "視覺", Size = 322, Side = "Left"})
visual:CreateToggle({Name = "光環", State = false, Callback = setAura})
local styleNames = { "天使（原本）" }
for _, name in ipairs(auras.Names) do table.insert(styleNames, name) end
visual:CreateMultibox({Name = "光環款式", State = { 1 }, Options = styleNames, Callback = setStyles})
visual:CreateColorpicker({Name = "光環顏色", State = auraColor, Callback = function(c)
	auraColor = c
	paintAura()
end})
visual:CreateToggle({Name = "使用款式原色", State = true, Callback = function(v)
	auraOriginal = v
	paintAura()
end})
visual:CreateSlider({Name = "粒子量 (%)", Min = 10, Max = 200, State = 100, Decimals = 1, Callback = function(v)
	auraAmount = v / 100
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
		Bolt = false, BoltColor = Color3.fromRGB(214, 230, 255), Interval = 2, Distance = 80, BoltHeight = 1000,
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
		-- 越高的閃電切越多段、分支越長，才不會變成一條直線
		local steps = math.clamp(math.floor(cfg.BoltHeight / 14), 16, 120)
		local stretch = math.clamp(cfg.BoltHeight / 220, 1, 5)
		local points = path(ground + Vector3.new(0, cfg.BoltHeight, 0), ground, steps, cfg.Jagged, cfg.Thickness, cfg.BoltColor, 0.35)
		for _ = 1, cfg.Branches do
			local start = points[math.random(2, #points - 2)]
			path(start, start + Vector3.new(math.random(-20, 20), -math.random(8, 30), math.random(-20, 20)) * stretch, math.floor(5 * stretch), cfg.Jagged * 0.4, cfg.Thickness * 0.35, cfg.BoltColor, 0.25)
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
		if cfg.Bolt and os.clock() >= nextStrike then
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
	local light = lightPage:CreateSection({Name = "光照", Size = 154, Side = "Left"})
	local tone = lightPage:CreateSection({Name = "色調與特效", Size = 155, Side = "Left"})
	local scene = lightPage:CreateSection({Name = "天空 / 聲音 / 鏡頭", Size = 155, Side = "Left"})
	local weather = lightPage:CreateSection({Name = "天氣", Size = 241, Side = "Right"})
	local bolt = lightPage:CreateSection({Name = "閃電", Size = 241, Side = "Right"})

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
	slider(bolt, "高度", "BoltHeight", 50, 3000, 1) slider(bolt, "粗細", "Thickness", 0.5, 12, 0.1)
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
		Style = 1, LineWidth = 2,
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

	-- 四條線（菱形羽刃或直線）：四邊形要用執行器的 Drawing 才畫得出來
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
		-- 旋轉速度 0 = 固定成正十字
		turn = cfg.RotSpeed > 0 and (turn + spinSpeed(turn, cfg.RotSpeed / 10) * dt) % 1 or 0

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
		local straight = cfg.Style == 2
		local gap, width = cfg.Gap * scale, (straight and cfg.LineWidth or cfg.Thickness) * scale

		for i, blade in ipairs(blades) do
			local a = math.rad(turn * 360) + (i - 1) * math.pi / 2
			local out = Vector2.new(math.cos(a), math.sin(a))
			local side = Vector2.new(-out.Y, out.X) * (width / 2)
			local inner = center + out * gap
			local tip = center + out * (gap + length)
			if straight then
				-- 直線：長方形；黑框往外推半格，細線才不會被框蓋掉
				local pad, wide = out * 0.5, side + side.Unit * 0.5
				blade.fill.PointA, blade.fill.PointB, blade.fill.PointC, blade.fill.PointD = inner + side, tip + side, tip - side, inner - side
				blade.edge.PointA, blade.edge.PointB, blade.edge.PointC, blade.edge.PointD = inner - pad + wide, tip + pad + wide, tip + pad - wide, inner - pad - wide
			else
				-- 菱形：最寬處在離內側尖端 38% 的位置
				local waist = center + out * (gap + length * 0.38)
				for _, quad in ipairs({ blade.fill, blade.edge }) do
					quad.PointA, quad.PointB, quad.PointC, quad.PointD = inner, waist + side, tip, waist - side
				end
			end
			blade.fill.Visible, blade.edge.Visible = true, true
			blade.fill.Color = color
			if blade.glow then
				if cfg.Glow then
					-- 發光塊沿著刀刃放，比刀刃四周多 2px，跟著一起轉
					local middle = center + out * (gap + length * (straight and 0.5 or 0.45))
					blade.glow.frame.Position = UDim2.fromOffset(middle.X, middle.Y)
					blade.glow.frame.Size = straight and UDim2.fromOffset(length + 4, width + 4) or UDim2.fromOffset(length * 0.7 + 4, width * 0.45 + 4)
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
	sight:CreateDropdown({Name = "準星樣式", State = cfg.Style, Options = { "菱形", "直線" }, Callback = function(v) cfg.Style = v end})
	toggle("彩虹", "Rainbow")
	toggle("跟隨滑鼠", "FollowMouse")
	sight:CreateColorpicker({Name = "準星顏色", State = cfg.Color, Callback = function(v) cfg.Color = v end})
	toggle("準星漸層", "Gradient")
	sight:CreateColorpicker({Name = "漸層顏色", State = cfg.Color2, Callback = function(v) cfg.Color2 = v end})
	sight:CreateSlider({Name = "漸層週期 (秒)", Min = 1, Max = 10, State = cfg.Period, Decimals = 1, Callback = function(v) cfg.Period = v end})
	slider(sight, "準星大小 (%)", "Scale", 30, 250)
	slider(sight, "旋轉速度", "RotSpeed", 0, 30)
	slider(sight, "脈動速度", "Pulse", 0, 100)
	slider(sight, "刀刃寬度", "Thickness", 2, 25)
	slider(sight, "直線粗細", "LineWidth", 1, 10)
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

-- 音樂分頁
local music = (function()
-- 音樂歌詞：播放器和飄在遊戲裡的 3D 歌詞
-- 歌詞和連線從 kh_Luarmor1 的音樂功能搬過來，播放器畫成跟選單一樣的樣式；點歌和「敵人頭上的歌詞」沒有搬
-- 要先在電腦上開「KH 音樂小幫手」(127.0.0.1:6767)
-- 用法：local unload = require(this)(window)
return function(window)
    local HttpService = game:GetService("HttpService")
    local HOST = "http://127.0.0.1:6767"

    ---- 原本由外掛主體提供的東西 ----
    local K = setmetatable({}, { __index = function(_, key)
        if key == "MenuOpen" then return window.ScreenGui.Enabled end
        return nil
    end })
    local connections, cleanups = {}, {}
    function K.track(c) connections[#connections + 1] = c return c end
    function K.onUnload(f) cleanups[#cleanups + 1] = f end
    local direct = {
        request = request, http_request = http_request, writefile = writefile, delfile = delfile,
        getcustomasset = getcustomasset, isfolder = isfolder, makefolder = makefolder,
    }
    function K.fn(name)
        local v
        pcall(function() v = getgenv()[name] end)
        if type(v) ~= "function" then v = direct[name] end
        return type(v) == "function" and v or nil
    end
    function K.hudParent()
        local ok, h = pcall(function() return gethui() end)
        if ok and h then return h end
        return game:GetService("CoreGui")
    end
    local function LPH_NO_VIRTUALIZE(fn) return fn end
    ---- 設定（預設值同原版）----
    local screenSize = workspace.CurrentCamera.ViewportSize
    local centerX = math.floor((screenSize.X - 300) / 2 / screenSize.X * 1000 + 0.5) / 10 -- 預設放上方中間
    local data = {
        Enabled = false, Hud = true, Cover = true, CoverColor = true, Lyrics3D = true,
        Translation = false, Rainbow = false, Follow = true, Glow = true, NeonGlow = false, WallMount = false,
        FloorReflection = false, ReflectionStrength = 35, ReflectionHeight = 1.5, NeonLevel = 1.2,
        LyricsBloom = true, Opacity = 100, BloomLevel = 0.7, BloomThreshold = 0.95, Wiggle = true, WordPop = true,
        Fallback = true, Spread = 20, Distance = 14, OffsetX = 0, OffsetY = -2.5, Size = 100, Offset = 0,
        Scale = 100, PosX = centerX, PosY = 5, Color = Color3.fromRGB(30, 215, 96),
    }
    local controls = {}
    local config = { Data = { Music = data } }
    function config:Set(path, value)
        data[path[2]] = value
        if controls[path[2]] then controls[path[2]]:Set(value) end
    end

    --  Video titles are full of letters the Roblox fonts cannot draw (they show as empty boxes): the "mathematical bold"
    --  letters of 【𝐇𝐢-𝐑𝐞𝐬无损音质】 become plain A-Z / a-z / 0-9, and what is left that has no glyph (zero-width and
    --  variation marks, private use, other symbols outside the emoji and CJK blocks) is dropped.
    local function cleanText(text)
        text = tostring(text or "")
        local ok, out = pcall(function()
            local parts, n = {}, 0
            for _, cp in utf8.codes(text) do
                local keep = nil
                if cp >= 0x1D400 and cp <= 0x1D6A3 then
                    local i = (cp - 0x1D400) % 52 -- every style is 26 capitals then 26 small letters
                    keep = string.char(i < 26 and (65 + i) or (97 + i - 26))
                elseif cp >= 0x1D7CE and cp <= 0x1D7FF then
                    keep = string.char(48 + (cp - 0x1D7CE) % 10)
                elseif (cp >= 0x200B and cp <= 0x200F) or (cp >= 0x2028 and cp <= 0x202E) or (cp >= 0x2060 and cp <= 0x206F)
                    or (cp >= 0xFE00 and cp <= 0xFE0F) or (cp >= 0xE000 and cp <= 0xF8FF) or cp == 0xFEFF or cp == 0xFFFD or cp < 32 then
                    keep = nil
                elseif cp >= 0x10000 and not ((cp >= 0x1F300 and cp <= 0x1FAFF) or (cp >= 0x20000 and cp <= 0x323AF)) then
                    keep = nil
                else
                    keep = utf8.char(cp)
                end
                if keep then n += 1; parts[n] = keep end
            end
            return table.concat(parts)
        end)
        if not ok then return text end
        out = string.gsub(out, "%s+", " ")
        return (string.gsub(out, "^%s*(.-)%s*$", "%1"))
    end

    --  One copy of the whole runtime (poll thread, HUD, 3D lyrics) per settings group: "MusicLyrics" reads the original
    --  Now Playing service (127.0.0.1:9863), "MusicLyrics2" (0987ww) reads the music helper (127.0.0.1:6767) and owns the
    --  Song Request.
        local function startMusic(KEY, OTHER, HOST, isWw)

        local RunService = game:GetService("RunService")
        local HttpService = game:GetService("HttpService")
        local TextService = game:GetService("TextService")

        local httpRequest = K.fn("request") or K.fn("http_request") or (syn and syn.request) or request or http_request

        local WHITE = Color3.fromRGB(235, 235, 240)
        local GREY = Color3.fromRGB(150, 150, 160)
        local BG = Color3.fromRGB(16, 16, 20)
        local LINE = Color3.fromRGB(48, 48, 56)
        local FONT = Enum.Font.GothamMedium
        local FONT_BOLD = Enum.Font.GothamBold

        --  settings ------------------------------------------------------------------------------------------------
        local function settings()
            local s = config.Data and config.Data[KEY]
            return type(s) == "table" and s or nil
        end
        local state -- the shared state, filled in just below (accentColor reads it)
        local themeColor = nil -- the colour in use (follows the cover colour smoothly)
        local function accentColor(s, dt)
            local base = (s and typeof(s.Color) == "Color3") and s.Color or Color3.fromRGB(30, 215, 96)
            local want = base
            --  cover colour: used when the cover has a real colour; a white / grey / black cover keeps the chosen one,
            --  and a dark colour is lifted so the text stays readable over the world
            local c = state.coverColor
            if s and s.CoverColor ~= false and c ~= nil then
                local h, sat, v = c:ToHSV()
                if sat >= 0.14 and v >= 0.12 then
                    want = Color3.fromHSV(h, math.max(sat, 0.35), math.max(v, 0.78))
                end
            end
            if themeColor == nil then themeColor = want
            else themeColor = themeColor:Lerp(want, 1 - math.exp(-(dt or 0.016) / 0.35)) end
            return themeColor
        end

        --  state shared by the poll thread and the renderer -----------------------------------------------------------
        state = {
            online = false,
            hasSong = false,
            paused = true,
            title = "",
            artist = "",
            shownTitle = "",   -- what the HUD shows: the video's own title / uploader (the music helper sends them), else title / artist
            shownArtist = "",
            album = "",
            duration = 0,      -- seconds
            key = "",
            posMs = 0,
            posAt = os.clock(),
            lyrics = nil,      -- { { t = ms, text = "", tr = "" }, ... } sorted by t
            lyricsState = "none", -- "none" | "loading" | "ready" | "missing"
            cover = nil,       -- asset url of the cover picture (getcustomasset), for state.coverKey
            coverKey = "",
            status = "Waiting for the Now Playing service",
        }
        local alive = true

        --  http ----------------------------------------------------------------------------------------------------
        --  Some executors decode the response body as Latin-1 and encode it again as UTF-8, so every byte of a Chinese
        --  character comes back as its own character (the lyrics then show as "æ³å¦³ç..."). Undo that: when every
        --  character of the body is below U+0100 and the bytes they stand for are valid UTF-8 (or the body is a
        --  picture, which has to be exact), use those bytes. Correct text (any character above U+00FF, or plain
        --  ASCII) is left alone.
        local function fixBody(body, binary)
            if not string.find(body, "[\194\195]") or not utf8.len(body) then return body end
            local chars, n = {}, 0
            for _, cp in utf8.codes(body) do
                if cp > 255 then return body end
                n += 1
                chars[n] = string.char(cp)
            end
            local fixed = table.concat(chars)
            if binary or utf8.len(fixed) then return fixed end
            return body
        end
        local function httpGet(url, binary, headers)
            if type(httpRequest) ~= "function" then return nil, "this executor has no request()" end
            local ok, res = pcall(httpRequest, { Url = url, Method = "GET", Headers = headers })
            if not ok or type(res) ~= "table" then return nil, tostring(res) end
            if res.StatusCode ~= 200 or type(res.Body) ~= "string" then return nil, "HTTP " .. tostring(res.StatusCode) end
            return fixBody(res.Body, binary)
        end
        local function getJson(url, headers)
            local body, err = httpGet(url, false, headers)
            if not body then return nil, err end
            local ok, data = pcall(HttpService.JSONDecode, HttpService, body)
            if not ok or type(data) ~= "table" then return nil, "bad json" end
            return data
        end

        --  LRC -----------------------------------------------------------------------------------------------------
        --  "[01:23.45]text", several tags per line, optional <mm:ss.xx> word tags (dropped), [ar:..] tags ignored
        local function parseLrc(text)
            local out = {}
            if type(text) ~= "string" or text == "" then return out end
            for rawLine in string.gmatch(string.gsub(text, "\r", ""), "[^\n]+") do
                local times = {}
                local rest = rawLine
                while true do
                    local mm, ss, frac, after = string.match(rest, "^%s*%[(%d+):(%d+)[%.:]?(%d*)%](.*)$")
                    if not mm then break end
                    local ms = tonumber(mm) * 60000 + tonumber(ss) * 1000
                    if frac ~= "" then
                        local f = tonumber(frac) or 0
                        if #frac == 1 then f = f * 100 elseif #frac == 2 then f = f * 10 elseif #frac > 3 then f = f / 10 ^ (#frac - 3) end
                        ms += math.floor(f)
                    end
                    table.insert(times, ms)
                    rest = after
                end
                if #times > 0 then
                    rest = string.gsub(rest, "<%d+:%d+[%.:]?%d*>", "")
                    rest = cleanText(string.match(rest, "^%s*(.-)%s*$") or "")
                    for _, t in times do table.insert(out, { t = t, text = rest }) end
                end
            end
            table.sort(out, function(a, b) return a.t < b.t end)
            return out
        end
        --  lines with word times, from the program's "lines" list: { t, e, text, words = { { t, text } } }.
        --  Each word gets its end (the start of the next word, or the end of the line) and its length in glyphs.
        local function linesFromWords(list)
            local out = {}
            for _, raw in list do
                if type(raw) == "table" and type(raw.text) == "string" and tonumber(raw.t) then
                    local line = { t = tonumber(raw.t), e = tonumber(raw.e) or 0, text = raw.text, words = {} }
                    if type(raw.words) == "table" then
                        for _, w in raw.words do
                            if type(w) == "table" and type(w.text) == "string" and tonumber(w.t) then
                                table.insert(line.words, { t = tonumber(w.t), text = w.text })
                            end
                        end
                    end
                    table.insert(out, line)
                end
            end
            table.sort(out, function(a, b) return a.t < b.t end)
            for i, line in out do
                local nextT = out[i + 1] and out[i + 1].t or line.t + 5000
                if line.e <= line.t then line.e = nextT end
                for j, w in line.words do
                    w.e = line.words[j + 1] and line.words[j + 1].t or line.e
                    if w.e <= w.t then w.e = w.t + 200 end
                    local trimmed = string.match(w.text, "^%s*(.-)%s*$") or ""
                    w.n = math.max(utf8.len(trimmed) or #trimmed, 1)
                end
                if #line.words == 0 then line.words = nil end
            end
            return out
        end
        local function buildLyrics(lrc, translated, wordLines)
            local lines = (type(wordLines) == "table" and #wordLines > 0) and linesFromWords(wordLines) or parseLrc(lrc)
            if #lines == 0 then return nil end
            local tr = parseLrc(translated)
            if #tr > 0 then
                local j = 1
                for _, line in lines do
                    while j < #tr and tr[j].t < line.t - 60 do j += 1 end
                    if tr[j] and math.abs(tr[j].t - line.t) <= 60 and tr[j].text ~= "" and tr[j].text ~= line.text then
                        line.tr = tr[j].text
                    end
                end
            end
            return lines
        end

        --  several lyric sources at once, the best match wins ------------------------------------------------------
        local function normText(text)
            text = string.lower(tostring(text or ""))
            local plain = string.gsub(text, "[%s%p]", "")
            local stripped = string.gsub(text, "%b()", "")
            stripped = string.gsub(stripped, "%b[]", "")
            stripped = string.gsub(stripped, "\239\188\136.-\239\188\137", "") -- full-width ( ... )
            stripped = string.gsub(stripped, "[%s%p]", "")
            return stripped ~= "" and stripped or plain
        end
        local function codepoints(text)
            local out = {}
            if utf8.len(text) then
                for _, cp in utf8.codes(text) do out[#out + 1] = cp end
            else
                for i = 1, #text do out[#out + 1] = string.byte(text, i) end
            end
            return out
        end
        --  0..1: 1 = the same text; one inside the other counts a lot (more for artists: "A" / "A, B"); otherwise a
        --  bigram overlap
        local function similarity(x, y, artists)
            x, y = normText(x), normText(y)
            if x == "" or y == "" then return 0 end
            if x == y then return 1 end
            if string.find(x, y, 1, true) or string.find(y, x, 1, true) then
                if artists then return 0.9 end
                return 0.5 + 0.45 * math.min(#x, #y) / math.max(#x, #y)
            end
            local cx, cy = codepoints(x), codepoints(y)
            if #cx < 2 or #cy < 2 then return 0 end
            local grams = {}
            for i = 1, #cx - 1 do
                local k = cx[i] * 1114112 + cx[i + 1]
                grams[k] = (grams[k] or 0) + 1
            end
            local hit = 0
            for i = 1, #cy - 1 do
                local k = cy[i] * 1114112 + cy[i + 1]
                if (grams[k] or 0) > 0 then
                    grams[k] -= 1
                    hit += 1
                end
            end
            return 2 * hit / (#cx + #cy - 2)
        end
        --  how well a candidate { title, artist, dur (seconds) } fits the song: 0..100 (title 50, artist 30, length 20)
        local function baseScore(c, title, artist, duration)
            local ts = similarity(c.title, title, false)
            local as = ((c.artist == nil or c.artist == "" or artist == "") and 0.6) or similarity(c.artist, artist, true)
            local ds = 0.5
            if c.dur ~= nil and c.dur > 0 and duration > 0 then
                local diff = math.abs(c.dur - duration)
                ds = (diff <= 2 and 1) or (diff <= 5 and 0.7) or (diff <= 10 and 0.3) or 0
            end
            return ts * 50 + as * 30 + ds * 20, ts
        end
        local PLACEHOLDERS = { "暂无歌词", "暫無歌詞", "纯音乐", "純音樂", "没有填词", "沒有填詞", "请欣赏", "請欣賞", "歌词获取失败", "no lyrics" }
        local function usable(lines)
            if lines == nil or #lines < 2 then return false end
            if #lines <= 4 then
                for i = 1, #lines do
                    local low = string.lower(lines[i].text or "")
                    for _, mark in PLACEHOLDERS do
                        if string.find(low, mark, 1, true) then return false end
                    end
                end
            end
            return true
        end
        local function unescapeHtml(text)
            text = string.gsub(text, "&apos;", "'")
            text = string.gsub(text, "&quot;", '"')
            text = string.gsub(text, "&lt;", "<")
            text = string.gsub(text, "&gt;", ">")
            text = string.gsub(text, "&amp;", "&")
            return text
        end

        local function fetchLyrics(key, title, artist, duration)
            state.lyricsState = "loading"
            state.lyrics = nil
            state.lyricsSource = nil
            local best = nil
            local pending = 0
            state.helperPending = isWw
            local function wanted() return alive and state.key == key end
            --  a candidate { src, title, artist, dur, lrc, tr, wordLines }: score it, keep it when it beats the one in use
            local function offer(c)
                --  0987ww page: the helper is still matching the lyrics to this video: wait for its answer, so the lyrics do not
                --  start on the online ones (timed to the studio recording) and then jump to another time mid-song
                --  (a copy as long as the video, +-2 s, is the same recording: show it at once)
                if isWw and c.src ~= "program" and not (tonumber(c.dur) and c.dur > 0 and duration > 0 and math.abs(c.dur - duration) <= 2) then
                    local waited = 0
                    while state.helperPending and waited < 15 and wanted() do task.wait(0.4) waited += 0.4 end
                end
                if not wanted() then return end
                local lines = buildLyrics(c.lrc, c.tr or "", c.wordLines)
                if not usable(lines) then return end
                local score, ts = baseScore(c, title, artist, duration)
                local last = lines[#lines]
                if duration > 0 and last ~= nil and last.t / 1000 > duration + 10 then score -= 15 end -- longer than the song
                for _, line in lines do
                    if line.tr ~= nil then score += 3 break end
                end
                if lines[1].words ~= nil then score += 3 end
                if c.src == "program" then
                    --  synced: the helper timed these lines to this very video, online lyrics (timed to the original
                    --  recording) must not replace them
                    if c.kind == "ai" then
                        --  the helper only has the video's AI subtitles (speech-to-text: wrong characters): used only when
                        --  no online source finds the lyrics
                        score = 1
                    else
                        score += c.synced and 100 or (c.assumed and 6 or 3) -- the program's own pick: kept unless something fits clearly better
                    end
                elseif ts < 0.45 or score < 55 then
                    return -- another song
                end
                if best == nil or score > best.score then
                    best = { src = c.src, score = score }
                    state.lyrics = lines
                    state.lyricsState = "ready"
                    state.lyricsSource = c.src
                    pcall(K.Log, "music", string.format("lyrics: %s (%.0f) \"%s\" - \"%s\"", c.src, score, tostring(c.title or ""), tostring(c.artist or "")))
                end
            end
            local function bestOf(list, take)
                for _, c in list do c.pre = baseScore(c, title, artist, duration) end
                table.sort(list, function(x, y) return x.pre > y.pre end)
                local out = {}
                for i = 1, math.min(take, #list) do
                    if list[i].pre >= 55 then out[#out + 1] = list[i] end
                end
                return out
            end
            local function start(fn)
                pending += 1
                task.spawn(function()
                    pcall(fn)
                    pending -= 1
                    if pending <= 0 and best == nil and wanted() then state.lyricsState = "missing" end
                end)
            end
            local q = HttpService:UrlEncode(title .. (artist ~= "" and (" " .. artist) or ""))

            --  the Now Playing program: it finds the lyrics a few seconds after the song starts, ask a few times
            start(function()
                for _ = 1, 40 do -- the helper searches NetEase / QQ / KuGou / Kuwo and matches them to the video in the background (up to ~40 s)
                    if not wanted() then return end
                    local data = getJson(HOST .. "/api/lyric")
                    if wanted() then state.helperPending = data ~= nil and data.pending == true end
                    if data and data.hasLyric and type(data.lrc) == "string" and data.lrc ~= "" then
                        offer({
                            src = "program", title = data.title or title, artist = data.author or data.artist or artist,
                            dur = tonumber(data.duration), assumed = data.title == nil, synced = data.synced == true,
                            lrc = data.lrc, tr = data.hasTranslatedLyric and data.translatedLyric or "", wordLines = data.lines,
                            kind = data.kind, -- the helper: "aligned" = the real lyrics timed to the video, "ai" = speech-to-text subtitles
                        })
                        return
                    end
                    task.wait(1)
                end
                if wanted() then state.helperPending = false end
            end)

            local s = settings()
            if not (s and s.Fallback ~= false and title ~= "") then return end

            --  LRCLIB: the exact lookup and the search
            start(function()
                local url = "https://lrclib.net/api/get?artist_name=" .. HttpService:UrlEncode(artist)
                    .. "&track_name=" .. HttpService:UrlEncode(title)
                    .. (duration > 0 and ("&duration=" .. math.floor(duration + 0.5)) or "")
                local d = getJson(url)
                if d and type(d.syncedLyrics) == "string" and d.syncedLyrics ~= "" then
                    offer({ src = "lrclib", title = d.trackName or d.name, artist = d.artistName, dur = tonumber(d.duration), lrc = d.syncedLyrics })
                end
            end)
            start(function()
                local list = getJson("https://lrclib.net/api/search?track_name=" .. HttpService:UrlEncode(title)
                    .. (artist ~= "" and ("&artist_name=" .. HttpService:UrlEncode(artist)) or ""))
                if type(list) ~= "table" then return end
                local cands = {}
                for _, d in list do
                    if type(d) == "table" and type(d.syncedLyrics) == "string" and d.syncedLyrics ~= "" then
                        cands[#cands + 1] = { src = "lrclib", title = d.trackName or d.name, artist = d.artistName, dur = tonumber(d.duration), lrc = d.syncedLyrics }
                    end
                end
                for _, c in bestOf(cands, 3) do offer(c) end
            end)

            --  NetEase: search, then the lyric (with its translation) of the two closest songs
            start(function()
                local data = getJson("https://music.163.com/api/search/get?s=" .. q .. "&type=1&limit=8&offset=0")
                local songs = data and data.result and data.result.songs
                if type(songs) ~= "table" then return end
                local cands = {}
                for _, song in songs do
                    local names = {}
                    for _, a in song.artists or {} do names[#names + 1] = tostring(a.name or "") end
                    cands[#cands + 1] = { src = "netease", id = song.id, title = song.name, artist = table.concat(names, " "), dur = (tonumber(song.duration) or 0) / 1000 }
                end
                for _, c in bestOf(cands, 2) do
                    if not wanted() then return end
                    local d = getJson("https://music.163.com/api/song/lyric?id=" .. tostring(c.id) .. "&lv=-1&tv=-1&kv=-1")
                    if d then
                        c.lrc = d.lrc and d.lrc.lyric
                        c.tr = d.tlyric and d.tlyric.lyric
                        if type(c.lrc) == "string" then offer(c) end
                    end
                end
            end)

            --  QQ Music: the suggestion list of the search box, then the lyric (with its translation)
            start(function()
                local data = getJson("https://c.y.qq.com/splcloud/fcgi-bin/smartbox_new.fcg?format=json&key=" .. q, { Referer = "https://y.qq.com/" })
                local items = data and data.data and data.data.song and data.data.song.itemlist
                if type(items) ~= "table" then return end
                local cands = {}
                for _, song in items do
                    cands[#cands + 1] = { src = "qq", mid = song.mid, title = song.name, artist = song.singer }
                end
                for _, c in bestOf(cands, 2) do
                    if not wanted() then return end
                    local d = getJson("https://c.y.qq.com/lyric/fcgi-bin/fcg_query_lyric_new.fcg?format=json&nobase64=1&g_tk=5381&songmid=" .. tostring(c.mid), { Referer = "https://y.qq.com/" })
                    if d and type(d.lyric) == "string" and d.lyric ~= "" then
                        c.lrc = unescapeHtml(d.lyric)
                        c.tr = type(d.trans) == "string" and unescapeHtml(d.trans) or nil
                        offer(c)
                    end
                end
            end)
        end

        --  cover: GET /api/cover (the picture itself), written to the workspace and shown with getcustomasset. The
        --  player updates the picture a moment after the title, so it is asked twice (1 s and 4 s after the change).
        local coverFiles, coverCounter = {}, 0
        local function applyCover(key, body)
            local ext
            if string.sub(body, 1, 4) == "\137PNG" then ext = ".png"
            elseif string.sub(body, 1, 2) == "\255\216" then ext = ".jpg"
            elseif string.sub(body, 1, 4) == "RIFF" then ext = ".webp"
            else return end
            local writefile_ = K.fn("writefile")
            local asset_ = K.fn("getcustomasset") or K.fn("getsynasset")
            if not (writefile_ and asset_) then return end
            local isfolder_, makefolder_ = K.fn("isfolder"), K.fn("makefolder")
            for _, dir in { "MyUI", "MyUI/music" } do
                if makefolder_ and isfolder_ and not isfolder_(dir) then pcall(makefolder_, dir) end
            end
            coverCounter += 1
            --  a NEW file name every time: getcustomasset keeps showing the first picture ever written under a name, so a
            --  name reused after a reload (cover_..._2.jpg) showed an old cover
            local path = "MyUI/music/cover_" .. KEY .. "_" .. os.time() .. "_" .. coverCounter .. ext
            if not pcall(writefile_, path, body) then return end
            table.insert(coverFiles, path)
            local ok, asset = pcall(asset_, path)
            if ok and type(asset) == "string" and asset ~= "" and state.key == key then
                state.cover = asset
                state.coverKey = key
            end
        end
        local function fetchCover(key)
            state.cover = nil
            state.coverColor = nil
            task.spawn(function()
                local lastSize
                for _, delay in { 1, 2, 3, 6 } do -- (waits add up: 1, 3, 6, 12 s after the change; the picture is applied only when it differs)
                    task.wait(delay)
                    if not alive or state.key ~= key then return end
                    local s = settings()
                    if not (s and s.Cover ~= false) then return end
                    local body = httpGet(HOST .. "/api/cover", true)
                    if body and #body > 100 and #body ~= lastSize then
                        lastSize = #body
                        applyCover(key, body)
                        --  the colour of the cover (the program picks the most common colour of the picture)
                        local c = getJson(HOST .. "/api/cover/color")
                        if c and tonumber(c.r) and tonumber(c.g) and tonumber(c.b) and state.key == key then
                            state.coverColor = Color3.fromRGB(math.clamp(c.r, 0, 255), math.clamp(c.g, 0, 255), math.clamp(c.b, 0, 255))
                        end
                    end
                end
            end)
        end

        --  poll thread: /api/query once a second, /api/query/progress about 3 times a second ------------------------------
        task.spawn(function()
            local tick = 0
            while alive do
                local s = settings()
                if s and s.Enabled then
                    if tick % 3 == 0 then
                        local q, err = getJson(HOST .. "/api/query")
                        if q then
                            state.online = true
                            local player, track = q.player, q.track
                            state.hasSong = type(player) == "table" and player.hasSong == true and type(track) == "table"
                            if state.hasSong then
                                state.paused = player.isPaused == true
                                local title = tostring(track.title or "")
                                local artist = tostring(track.author or "")
                                local dur = tonumber(track.duration) or 0
                                if dur > 36000 then dur /= 1000 end
                                state.album = tostring(track.album or "")
                                state.shownTitle = cleanText(track.videoTitle)
                                state.shownArtist = cleanText(track.uploader)
                                state.duration = dur
                                --  the video id (the music helper sends it) counts too: two different videos with the same
                                --  title are two songs for the cover and the lyrics
                                --  the helper's video id is the identity (its title / artist may be refined a moment later)
                                local videoId = tostring(track.id or "")
                                local key = videoId ~= "" and ("id:" .. videoId) or (title .. "|" .. artist)
                                if key == state.key then state.title, state.artist = title, artist end
                                if key ~= state.key then
                                    state.title, state.artist, state.key = title, artist, key
                                    state.posMs, state.posAt, state.posSynced = 0, os.clock(), false
                                    fetchLyrics(key, title, artist, dur)
                                    fetchCover(key)
                                end
                                state.status = state.paused and "Paused" or "Playing"
                            else
                                state.status = "No song is playing"
                                state.key = ""
                                state.lyrics = nil
                                state.lyricsState = "none"
                            end
                        else
                            state.online = false
                            state.hasSong = false
                            state.status = "Now Playing service not found at " .. HOST .. (err and (" (" .. tostring(err) .. ")") or "")
                        end
                    end
                    if state.online and state.hasSong then
                        local sentAt = os.clock()
                        local p = getJson(HOST .. "/api/query/progress")
                        if p and tonumber(p.progress) then
                            local now = os.clock()
                            --  the helper read the position about half a round trip ago; and do not jump to every sample (the
                            --  request time varies, which made the lyrics of fast songs run fast and slow): follow it smoothly,
                            --  only a seek or a pause snaps
                            local sample = tonumber(p.progress) + (state.paused and 0 or (now - sentAt) * 500)
                            local current = state.posMs + (state.paused and 0 or (now - state.posAt) * 1000)
                            if state.posSynced and not state.paused and math.abs(sample - current) < 700 then
                                state.posMs = current + (sample - current) * 0.25
                            else
                                state.posMs = sample
                            end
                            state.posAt = now
                            state.posSynced = true
                        end
                    end
                    tick += 1
                    task.wait(state.online and 0.33 or 2)
                else
                    task.wait(1)
                end
            end
        end)

        --  current position in ms, run forward between polls ----------------------------------------------------------------
        local function positionMs(offset)
            local pos = state.posMs
            if not state.paused then pos += (os.clock() - state.posAt) * 1000 end
            if state.duration > 0 then pos = math.min(pos, state.duration * 1000) end
            return pos + (offset or 0)
        end
        local function currentLine(pos)
            local lines = state.lyrics
            if not lines then return nil, nil end
            --  the lyrics are over but the video goes on for minutes (a long loop / DJ mix of the song): show nothing
            --  instead of the last line hanging there
            local last = lines[#lines]
            if last ~= nil and pos > last.t + 20000 and state.duration * 1000 > last.t + 60000 then return nil, nil end
            local lo, hi, found = 1, #lines, nil
            while lo <= hi do
                local mid = (lo + hi) // 2
                if lines[mid].t <= pos then found = mid; lo = mid + 1 else hi = mid - 1 end
            end
            return found, found and lines[found] or nil
        end
        local function clockText(seconds)
            seconds = math.max(0, math.floor(seconds))
            return string.format("%d:%02d", seconds // 60, seconds % 60)
        end

        --  helpers ---------------------------------------------------------------------------------------------------
        local function create(className, props)
            local instance = Instance.new(className)
            --  Roblox translates a label whose text is a whole entry of the game's localization table ("R" became
            --  "右" in a Chinese client): the lyrics and the player texts must stay as they are
            if className == "TextLabel" or className == "TextButton" then
                pcall(function() instance.AutoLocalize = false end)
            end
            for k, v in props do
                if k ~= "Parent" then instance[k] = v end
            end
            instance.Parent = props.Parent
            return instance
        end
        local written = setmetatable({}, { __mode = "k" })
        local function put(instance, property, value)
            local row = written[instance]
            if row == nil then row = {}; written[instance] = row end
            if row[property] ~= value then
                row[property] = value
                instance[property] = value
            end
        end

        --  播放器面板：照選單和浮水印的樣式 ---------------------------------------------------------
        local UserInputService = game:GetService("UserInputService")
        local W, H = 300, 100
        local IW = W - 2 -- 內框寬
        local BLACK = Color3.new(0, 0, 0)
        local TEXT, DIM = Color3.fromRGB(221, 221, 221), Color3.fromRGB(150, 150, 150)
        local gui = create("ScreenGui", {
            Name = "PW_MUSIC", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 99998,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = K.hudParent(),
        })
        local root = create("TextButton", {
            Name = "MusicHud", Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.fromRGB(12, 12, 12),
            BorderColor3 = BLACK, BorderSizePixel = 1, Size = UDim2.fromOffset(W, H), Visible = false, Parent = gui,
        })
        local hudScale = create("UIScale", { Parent = root })
        local inner = create("Frame", {
            BackgroundColor3 = Color3.fromRGB(25, 25, 25), BorderSizePixel = 0,
            Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1, -2), Parent = root,
        })
        local topAccent = create("Frame", { BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 2), Parent = inner })
        local rainbow = create("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 40, 40)),
                ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 165, 0)),
                ColorSequenceKeypoint.new(0.33, Color3.fromRGB(240, 220, 60)),
                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(60, 220, 90)),
                ColorSequenceKeypoint.new(0.67, Color3.fromRGB(60, 170, 240)),
                ColorSequenceKeypoint.new(0.83, Color3.fromRGB(150, 90, 240)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 60, 200)),
            }),
            Parent = topAccent,
        })
        local function label(x, y, w, h, size, color, align)
            return create("TextLabel", {
                BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(x, y),
                Size = UDim2.fromOffset(w, h), Font = Enum.Font.Code, Text = "", TextSize = size, TextColor3 = color,
                TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = align or Enum.TextXAlignment.Left,
                ZIndex = 4, Parent = inner,
            })
        end
        local coverFrame = create("Frame", {
            BackgroundColor3 = Color3.fromRGB(40, 40, 40), BorderColor3 = BLACK, BorderSizePixel = 1,
            Position = UDim2.fromOffset(8, 9), Size = UDim2.fromOffset(48, 48), ZIndex = 3, Parent = inner,
        })
        local coverImage = create("ImageLabel", { BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, Image = "", ZIndex = 4, Parent = coverFrame })
        local hudTitle = label(64, 9, IW - 72, 16, 12, TEXT)
        local hudArtist = label(64, 26, IW - 72, 14, 11, DIM)
        local hudTime = label(64, 43, 100, 14, 11, DIM)

        --  進度條：跟選單的滑桿同一套畫法
        local BAR_Y, BAR_W = 64, IW - 16
        local filled = 0
        local glow, tintGlow, placeGlow
        if window.NewGlow then
            glow, tintGlow, placeGlow = window.NewGlow(inner, function(frame, spread)
                frame.Position = UDim2.fromOffset(9 - spread, BAR_Y + 1 - spread)
                frame.Size = UDim2.fromOffset(filled + spread * 2, 5 + spread * 2)
            end)
        end
        local barOutline = create("Frame", { BackgroundColor3 = Color3.fromRGB(12, 12, 12), BorderColor3 = BLACK, BorderSizePixel = 1, Position = UDim2.fromOffset(8, BAR_Y), Size = UDim2.fromOffset(BAR_W, 7), ZIndex = 3, Parent = inner })
        local barBack = create("Frame", { BackgroundColor3 = Color3.fromRGB(77, 77, 77), BorderSizePixel = 0, Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1, -2), ZIndex = 3, Parent = barOutline })
        create("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(140, 140, 140)), Rotation = 90, Parent = barBack })
        local barFill = create("Frame", { BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Position = UDim2.fromOffset(1, 1), ZIndex = 4, Parent = barOutline })
        create("UIGradient", { Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(175, 175, 175)), Rotation = 90, Parent = barFill })
        local hudLine = label(8, 77, IW - 16, 16, 12, TEXT, Enum.TextXAlignment.Center)

        local function control(cmd)
            if type(httpRequest) ~= "function" then return end
            if cmd == "toggle" then
                state.posMs, state.posAt = positionMs(0), os.clock()
                state.paused = not state.paused
            end
            task.spawn(function()
                pcall(httpRequest, { Url = HOST .. "/api/control?cmd=" .. cmd, Method = "GET", Headers = { ["X-NowPlaying"] = "1" } })
            end)
        end
        local function button(text, cmd, x)
            local b = create("TextButton", {
                BackgroundColor3 = Color3.fromRGB(35, 35, 35), BorderColor3 = BLACK, BorderSizePixel = 1,
                AutoButtonColor = false, Position = UDim2.fromOffset(x, 43), Size = UDim2.fromOffset(28, 14),
                Font = Enum.Font.Code, Text = text, TextSize = 11, TextColor3 = TEXT, ZIndex = 5, Parent = inner,
            })
            b.MouseEnter:Connect(function() b.BackgroundColor3 = Color3.fromRGB(55, 55, 55) end)
            b.MouseLeave:Connect(function() b.BackgroundColor3 = Color3.fromRGB(35, 35, 35) end)
            b.MouseButton1Click:Connect(function() control(cmd) end)
            return b
        end
        button("<<", "prev", IW - 8 - 92)
        local playButton = button("||", "toggle", IW - 8 - 60)
        button(">>", "next", IW - 8 - 28)

        --  拖進度條跳到那個時間
        local function seekTo(ms)
            ms = math.max(0, math.floor(ms))
            state.posMs, state.posAt, state.posSynced = ms, os.clock(), false
            if type(httpRequest) ~= "function" then return end
            task.spawn(function()
                pcall(httpRequest, { Url = HOST .. "/api/control?cmd=seek&ms=" .. ms, Method = "GET", Headers = { ["X-NowPlaying"] = "1" } })
            end)
        end
        local seeking = false
        local seekHit = create("TextButton", { BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", Position = UDim2.fromOffset(8, BAR_Y - 4), Size = UDim2.fromOffset(BAR_W, 15), ZIndex = 8, Parent = inner })
        local function seekMove(x)
            state.scrub = math.clamp((x - seekHit.AbsolutePosition.X) / math.max(seekHit.AbsoluteSize.X, 1), 0, 1)
        end
        seekHit.InputBegan:Connect(function(input)
            local t = input.UserInputType
            if (t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch) or state.duration <= 0 then return end
            seeking = true
            seekMove(input.Position.X)
        end)
        local function shownPos() -- the time shown: the held seek position while dragging
            if state.scrub ~= nil and state.duration > 0 then return state.scrub * state.duration * 1000 end
            return positionMs(0)
        end

        --  拖面板：只有選單開著時能拖（跟浮水印、快捷鍵一樣）
        local drag = { dragging = false }
        local dragStart, startPos
        root.MouseButton1Down:Connect(function()
            if not K.MenuOpen then return end
            drag.dragging, dragStart, startPos = true, UserInputService:GetMouseLocation(), root.Position
        end)
        K.track(UserInputService.InputChanged:Connect(function(input)
            local t = input.UserInputType
            if t ~= Enum.UserInputType.MouseMovement and t ~= Enum.UserInputType.Touch then return end
            if seeking then seekMove(input.Position.X) end
            if drag.dragging and K.MenuOpen then
                local moved = UserInputService:GetMouseLocation() - dragStart
                root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + moved.X, startPos.Y.Scale, startPos.Y.Offset + moved.Y)
            end
        end))
        K.track(UserInputService.InputEnded:Connect(function(input)
            local t = input.UserInputType
            if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end
            if seeking then
                seeking = false
                local ms = (state.scrub or 0) * state.duration * 1000
                state.scrub = nil
                seekTo(ms)
            end
            if drag.dragging then
                drag.dragging = false
                local screen = gui.AbsoluteSize
                local p = root.Position
                local px = (p.X.Scale * screen.X + p.X.Offset) / screen.X * 100
                local py = (p.Y.Scale * screen.Y + p.Y.Offset) / screen.Y * 100
                px = math.clamp(px, 0, math.max(0, 100 - root.AbsoluteSize.X / screen.X * 100))
                py = math.clamp(py, 0, math.max(0, 100 - root.AbsoluteSize.Y / screen.Y * 100))
                root.Position = UDim2.fromScale(px / 100, py / 100)
                config:Set({ KEY, "PosX" }, px)
                config:Set({ KEY, "PosY" }, py)
            end
        end))

        local function drawPanel(s, show)
            put(root, "Visible", show)
            if not show then return end
            local theme = window.Accent
            rainbow.Offset = Vector2.new((os.clock() * 0.3) % 1, 0)
            put(hudScale, "Scale", (s.Scale or 100) / 100)
            if not drag.dragging then
                put(root, "Position", UDim2.fromScale((s.PosX or 40) / 100, (s.PosY or 5) / 100))
            end
            local withCover = s.Cover ~= false
            put(coverFrame, "Visible", withCover)
            local tx = withCover and 64 or 8
            put(hudTitle, "Position", UDim2.fromOffset(tx, 9))
            put(hudTitle, "Size", UDim2.fromOffset(IW - 8 - tx, 16))
            put(hudArtist, "Position", UDim2.fromOffset(tx, 26))
            put(hudArtist, "Size", UDim2.fromOffset(IW - 8 - tx, 14))
            put(hudTime, "Position", UDim2.fromOffset(tx, 43))
            put(coverImage, "Image", (withCover and state.hasSong and state.cover ~= nil and state.coverKey == state.key) and state.cover or "")
            local fraction = 0
            if state.hasSong then
                local pos = shownPos()
                fraction = state.duration > 0 and math.clamp(pos / (state.duration * 1000), 0, 1) or 0
                put(hudTitle, "Text", state.shownTitle ~= "" and state.shownTitle or state.title)
                put(hudArtist, "Text", (state.shownArtist ~= "" and state.shownArtist or state.artist) .. (state.album ~= "" and (" - " .. state.album) or ""))
                put(hudTime, "Text", clockText(pos / 1000) .. " / " .. clockText(state.duration))
                local _, line = currentLine(positionMs(s.Offset or 0))
                local lyricText = line and line.text or ""
                if lyricText == "" then
                    lyricText = state.lyricsState == "loading" and "..." or (state.lyricsState == "missing" and "no lyrics found" or "")
                end
                put(hudLine, "Text", lyricText)
            else
                put(hudTitle, "Text", state.online and "目前沒有播放" or "音樂小幫手沒開")
                put(hudArtist, "Text", state.online and "" or "先開「開啟音樂小幫手.bat」")
                put(hudTime, "Text", "")
                put(hudLine, "Text", "")
            end
            put(barFill, "Size", UDim2.fromOffset(math.floor(fraction * (BAR_W - 2) + 0.5), 5))
            put(barFill, "BackgroundColor3", theme)
            if glow then
                filled = math.floor(fraction * (BAR_W - 2) + 0.5)
                placeGlow()
                put(glow, "Visible", filled > 0)
                tintGlow(theme)
            end
            put(hudLine, "TextColor3", theme)
            put(playButton, "Text", state.paused and ">" or "||")
            put(playButton, "TextColor3", theme)
        end

        --  3D lyrics -----------------------------------------------------------------------------------------------------
        --  Each line is a part that always faces the camera (transparent, with a SurfaceGui on it) holding one TextLabel
        --  per glyph. There are two of them: the new line and the one that is fading out, each at its own place.
        local CANVAS_W, CANVAS_H = 1000, 230
        local PART_W, PART_H = 20, 4.6
        local MAIN_SIZE, TR_SIZE = 64, 40
        local MAX_ROW_W = CANVAS_W - 60
        local MAIN_Y = CANVAS_H * 0.40 -- vertical centre of the sung line
        local TR_Y = CANVAS_H * 0.84   -- the translation

        local widthCache = {}
        local function charWidth(ch, size)
            local key = ch .. size
            local w = widthCache[key]
            if w == nil then
                w = TextService:GetTextSize(ch, size, FONT_BOLD, Vector2.new(100000, 1000)).X
                if ch == " " then w = math.max(w, size * 0.3) end
                widthCache[key] = w
            end
            return w
        end
        --  wraps at MAX_ROW_W: Latin breaks on the last space, CJK anywhere; returns rows of { ch, w } and the row widths
        local function layoutRows(chars, size)
            local rows, row, rowW, lastSpace = {}, {}, 0, nil
            local function flush()
                table.insert(rows, row)
                row, rowW, lastSpace = {}, 0, nil
            end
            for _, ch in chars do
                local w = charWidth(ch, size)
                if rowW + w > MAX_ROW_W and #row > 0 then
                    if lastSpace and ch ~= " " then
                        local tail = {}
                        for i = #row, lastSpace + 1, -1 do table.insert(tail, 1, table.remove(row, i)) end
                        table.remove(row, lastSpace)
                        flush()
                        for _, item in tail do
                            table.insert(row, item)
                            rowW += item.w
                            if item.ch == " " then lastSpace = #row end
                        end
                    else
                        flush()
                    end
                end
                if not (ch == " " and #row == 0) then
                    table.insert(row, { ch = ch, w = w })
                    rowW += w
                    if ch == " " then lastSpace = #row end
                end
            end
            if #row > 0 then flush() end
            return rows
        end

        local function newSlot()
            local part = create("Part", {
                Name = "PW_LYRIC",
                Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false,
                Transparency = 1, Size = Vector3.new(PART_W, PART_H, 0.05),
            })
            local sgui = create("SurfaceGui", {
                Name = "PW_LYRIC",
                Face = Enum.NormalId.Front,
                SizingMode = Enum.SurfaceGuiSizingMode.FixedSize,
                CanvasSize = Vector2.new(CANVAS_W, CANVAS_H),
                AlwaysOnTop = true, LightInfluence = 0, ResetOnSpawn = false, Enabled = false,
                Adornee = part, Parent = K.hudParent(),
            })
            local tr = create("TextLabel", {
                BackgroundTransparency = 1, BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(CANVAS_W / 2, TR_Y),
                Size = UDim2.fromOffset(10, TR_SIZE + 8), Font = FONT, Text = "", TextSize = TR_SIZE,
                TextColor3 = WHITE, TextStrokeColor3 = Color3.new(0, 0, 0), TextStrokeTransparency = 1,
                TextTransparency = 1, Parent = sgui,
            })
            return {
                part = part, sgui = sgui, tr = tr, glyphs = {},
                alpha = 0, target = 0, line = nil, lineStart = 0, span = 4000, total = 0,
                pos = nil, yaw = 0, pitch = 0,
            }
        end
        local slots = { newSlot(), newSlot() }
        local wallParams = RaycastParams.new() -- Stick To Walls: what the line is pasted on
        wallParams.RespectCanCollide = true
        local NEAR_DIST = 0.6 -- Neon Glow: how far in front of the camera a floating line is drawn (see the placement)
        local occParams = RaycastParams.new() -- Neon Glow: is something (the held weapon, a wall) between the camera and the line?
        local localPlayer = game:GetService("Players").LocalPlayer
        local bloom = nil -- Neon Glow: a bloom of its own while the lyrics are on screen, the game may have none
        local function syncBloom(s, want)
            if want then
                if bloom == nil then
                    pcall(function()
                        bloom = Instance.new("BloomEffect")
                        bloom.Name = "PW_LYRIC_BLOOM"
                        bloom.Size = 24
                        bloom.Parent = game:GetService("Lighting")
                    end)
                end
                -- the bloom only lifts what is brighter than the threshold: raise it and just the lyrics glow
                if bloom ~= nil then
                    put(bloom, "Intensity", math.clamp(s.BloomLevel or 0.7, 0.1, 3))
                    put(bloom, "Threshold", math.clamp(s.BloomThreshold or 0.95, 0.5, 3))
                end
            elseif bloom ~= nil then
                pcall(function() bloom:Destroy() end)
                bloom = nil
            end
        end
        local active = 1
        local shownIndex, shownLyrics = nil, nil

        local function clearGlyphs(slot)
            for _, g in slot.glyphs do
                g.label:Destroy()
                if g.mlabel ~= nil then g.mlabel:Destroy() end
            end
            slot.glyphs = {}
        end
        --  builds the glyph labels of one line (positions in canvas pixels) and the timing of every glyph
        local function setSlotLine(slot, line, nextLine, spread)
            clearGlyphs(slot)
            slot.line = line
            slot.yaw = (math.random() * 2 - 1) * spread
            slot.pitch = (math.random() * 2 - 1) * spread * 0.35
            slot.pos = nil
            slot.locked = nil
            slot.total = 0
            slot.tr.Text = ""
            if not line or line.text == "" then return end

            local chars = {}
            for _, cp in utf8.codes(line.text) do table.insert(chars, utf8.char(cp)) end
            local size = MAIN_SIZE
            local rows = layoutRows(chars, size)
            local guard = 0
            while #rows > 2 and size > 22 and guard < 6 do
                size = math.floor(size * 0.85)
                rows = layoutRows(chars, size)
                guard += 1
            end
            local count = 0
            for _, row in rows do
                for _, item in row do if item.ch ~= " " then count += 1 end end
            end
            slot.total = count

            --  word timing: glyph k (counting the glyphs, not the spaces) belongs to the word whose glyphs cover k.
            --  The words have to spell the same text as the line; if they do not, the line is timed as a whole.
            local wordOf
            if line.words then
                local map, k = {}, 0
                for wi, w in line.words do
                    local n = 0
                    for _, cp in utf8.codes(w.text) do
                        if not string.find(utf8.char(cp), "^%s$") then
                            n += 1
                            map[k] = { word = wi, within = n - 1 }
                            k += 1
                        end
                    end
                    w.n = math.max(n, 1)
                end
                if k == count then wordOf = map end
            end
            local duration = math.max(400, (nextLine and (nextLine.t - line.t) or 5000))
            slot.span = math.clamp(duration, 600, 9000) * 0.88
            local reveal = math.min(math.max(250, count * 55), duration * 0.6)
            local rowH = size * 1.2
            local top = MAIN_Y - (#rows * rowH) / 2 + rowH / 2
            local index = 0
            local wordStart, newWord = 0, true -- first glyph of the word a glyph belongs to
            for r, row in rows do
                newWord = true
                local rowW = 0
                for _, item in row do rowW += item.w end
                local x = (CANVAS_W - rowW) / 2
                local y = top + (r - 1) * rowH
                for _, item in row do
                    if item.ch == " " then newWord = true end
                    if item.ch ~= " " then
                        if newWord then wordStart = index; newWord = false end
                        local label = create("TextLabel", {
                            BackgroundTransparency = 1, BorderSizePixel = 0,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromOffset(x + item.w / 2, y),
                            Size = UDim2.fromOffset(item.w + 4, size + 8),
                            Font = FONT_BOLD, Text = item.ch, TextSize = size, TextColor3 = WHITE,
                            TextStrokeColor3 = Color3.new(0, 0, 0), TextStrokeTransparency = 1,
                            TextTransparency = 1, Parent = slot.sgui,
                        })
                        local scale = create("UIScale", { Parent = label })
                        local stroke = create("UIStroke", {
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                            Color = WHITE, Thickness = 0, Transparency = 1, Parent = label,
                        })
                        local info = wordOf and wordOf[index]
                        table.insert(slot.glyphs, {
                            label = label, scale = scale, stroke = stroke,
                            cx = x + item.w / 2, cy = y, index = index,
                            --  glow width: thin enough that the small holes of a letter (R, e, a) stay open
                            glow = math.clamp(size * 0.035, 1.5, 3),
                            --  a glyph with a word appears when the word starts; the others one after the other
                            word = info and info.word or nil,
                            within = info and info.within or 0,
                            appear = info and math.max(0, line.words[info.word].t - line.t)
                                or (count <= 1 and 0 or (wordStart / (count - 1)) * reveal),
                            --  a line without word times: with Word Pop on, the words appear as the line is sung (a whole word at
                            --  once, never letter by letter)
                            sungAppear = (wordStart / count) * slot.span,
                        })
                        index += 1
                    end
                    x += item.w
                end
            end
            if line.tr and line.tr ~= "" then
                local trSize = TR_SIZE
                local w = TextService:GetTextSize(line.tr, trSize, FONT, Vector2.new(100000, 1000)).X
                if w > MAX_ROW_W then
                    trSize = math.max(14, math.floor(trSize * MAX_ROW_W / w))
                    w = TextService:GetTextSize(line.tr, trSize, FONT, Vector2.new(100000, 1000)).X
                end
                slot.tr.Text = line.tr
                slot.tr.TextSize = trSize
                slot.tr.Size = UDim2.fromOffset(w + 6, trSize + 8)
            end
        end

        --  deterministic wiggle in [-1, 1] for one glyph on one wiggle frame
        local function hash(i, frame, salt)
            local h = (i * 73856093 + frame * 19349663 + salt * 83492791) % 2147483647
            h = (h * 1103515245 + 12345) % 2147483648
            return (h % 65536) / 32768 - 1
        end

        --  The look of one line (3D lyrics): the same settings, the same animation
        local WIGGLE_FPS = 8
        local function lyricStyle(s, accent)
            local ink = Color3.new(1, 1, 1)
            return {
                ink = ink, sungInk = accent:Lerp(ink, 0.25),
                lyricOp = math.clamp((s.Opacity or 100) / 100, 0.1, 1),
                rainbowPhase = (os.clock() * 0.15) % 1,
                wiggle = s.Wiggle ~= false,
                glow = s.Glow ~= false,
                --  Neon: a text cannot have a material, but a SurfaceGui can be emissive: Brightness above 1 makes the glyphs
                --  shine like a Neon part (Roblox adds the bloom around them when Bloom / Future lighting is on)
                neon = s.NeonGlow == true, -- off unless switched on; does not need the plain Glow
                wordPop = s.WordPop ~= false,
                showTr = s.Translation ~= false,
                rainbow = s.Rainbow == true,
                frame = math.floor(os.clock() * WIGGLE_FPS),
            }
        end
        --  the glyphs (and the translation) of one slot: appear, fill while sung, wiggle, neon / glow
        local function animateGlyphs(sl, pos, st)
            local wordPop, lyricOp, rainbow, rainbowPhase = st.wordPop, st.lyricOp, st.rainbow, st.rainbowPhase
            local ink, sungInk, wiggle, frame, glow, neon, showTr = st.ink, st.sungInk, st.wiggle, st.frame, st.glow, st.neon, st.showTr
            --  glyphs
            local line = sl.line
            local elapsed = pos - line.t
            local progress = math.clamp(elapsed / sl.span, 0, 1)
            local total = math.max(sl.total, 1)
            for _, g in sl.glyphs do
                --  word-timed glyphs appear when their word starts; the others when the singing reaches them
                --  (Word Pop on) or one after the other in about half a second (off)
                local t = elapsed - ((g.word or not wordPop) and g.appear or g.sungAppear)
                local label = g.label
                if t < 0 then
                    label.TextTransparency = 1
                    label.TextStrokeTransparency = 1
                    g.stroke.Transparency = 1
                else
                    local k = math.clamp(t / 160, 0, 1)
                    local appearK = k * k * (3 - 2 * k)
                    local pop = wordPop and (1 + 0.55 * (1 - k)) or 1
                    local a = appearK * sl.alpha * lyricOp
                    local sung
                    if g.word then
                        --  a timed word fills glyph by glyph over its own length
                        local w = line.words[g.word]
                        local wp = math.clamp((pos - w.t) / math.max(w.e - w.t, 120), 0, 1)
                        sung = math.clamp(wp * w.n - g.within, 0, 1)
                    else
                        sung = math.clamp(progress * total - g.index, 0, 1)
                    end
                    local jx, jy = 0, 0
                    if wiggle then
                        jx = hash(g.index, frame, 2) * 1.6
                        jy = hash(g.index, frame, 3) * 3.2
                    end
                    label.Position = UDim2.fromOffset(g.cx + jx, g.cy + jy + (1 - appearK) * 8)
                    g.scale.Scale = pop
                    local color, alpha
                    if rainbow then
                        color = Color3.fromHSV(((g.index / math.max(total - 1, 1)) * 0.6 + rainbowPhase) % 1, 0.55, 1)
                        alpha = a
                    else
                        color = ink:Lerp(sungInk, sung)
                        alpha = a * (0.34 + 0.66 * sung)
                    end
                    label.TextColor3 = color
                    label.TextTransparency = 1 - alpha
                    label.TextStrokeTransparency = 1 - a * 0.5
                    if neon then
                        -- a neon sign: a white-hot core (it is what blooms) inside a black outline, so the glyphs stay
                        -- readable on a bright floor and the outline is not washed out by the bloom
                        local stroke = g.stroke
                        -- the core: half white, so the cover colour still shows
                        label.TextColor3 = color:Lerp(ink, 0.5)
                        label.TextTransparency = 1 - a * (0.6 + 0.4 * sung)
                        label.TextStrokeColor3 = Color3.new(0, 0, 0)
                        label.TextStrokeTransparency = 1 - a * 0.9
                        stroke.Color = Color3.new(0, 0, 0)
                        stroke.Thickness = g.glow * 1.3
                        stroke.Transparency = 1 - a * 0.9
                    elseif glow then
                        local stroke = g.stroke
                        stroke.Color = color
                        stroke.Thickness = g.glow
                        stroke.Transparency = 1 - a * (0.12 + 0.28 * sung)
                    else
                        g.stroke.Transparency = 1
                    end
                end
            end
            sl.tr.TextTransparency = showTr and (1 - sl.alpha * lyricOp * 0.8) or 1
            sl.tr.TextStrokeTransparency = showTr and (1 - sl.alpha * lyricOp * 0.5) or 1
        end

        --  Floor Reflection: the line mirrored in the floor under it. The mirror image is a second, vertically flipped
        --  copy of the slot's plate (a SurfaceGui seen from behind is the flipped picture), built only while the setting is
        --  on, with the glyphs copied from the real ones every frame (so it is always the same animation), fainter the
        --  farther it is from the floor.
        local floorParams = RaycastParams.new()
        floorParams.RespectCanCollide = true
        local DOWN = Vector3.new(0, -300, 0)
        local function findFloor(from, camPos)
            local hit = workspace:Raycast(Vector3.new(from.X, math.max(from.Y, camPos.Y) + 0.5, from.Z), DOWN, floorParams)
            if hit == nil or hit.Normal.Y < 0.5 then hit = workspace:Raycast(camPos, DOWN, floorParams) end
            if hit ~= nil and hit.Normal.Y >= 0.5 then return hit.Position.Y end
            return nil
        end
        local function ensureMirror(sl)
            if sl.msgui ~= nil then return end
            sl.mpart = create("Part", {
                Name = "PW_LYRIC",
                Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false,
                Transparency = 1, Size = Vector3.new(PART_W, PART_H, 0.05),
            })
            sl.msgui = create("SurfaceGui", {
                Name = "PW_LYRIC",
                Face = Enum.NormalId.Front,
                SizingMode = Enum.SurfaceGuiSizingMode.FixedSize,
                CanvasSize = Vector2.new(CANVAS_W, CANVAS_H),
                AlwaysOnTop = true, LightInfluence = 0, ResetOnSpawn = false, Enabled = false,
                Adornee = sl.mpart, Parent = K.hudParent(),
            })
            sl.mtr = sl.tr:Clone()
            sl.mtr.Parent = sl.msgui
        end
        local function dropMirror(sl)
            if sl.msgui == nil then return end
            for _, g in sl.glyphs do
                if g.mlabel ~= nil then g.mlabel:Destroy(); g.mlabel = nil end
            end
            pcall(function() sl.msgui:Destroy(); sl.mpart:Destroy() end)
            sl.msgui, sl.mpart, sl.mtr = nil, nil, nil
        end
        local function hideMirror(sl, floorOn)
            if sl.msgui == nil then return end
            if floorOn then put(sl.msgui, "Enabled", false) else dropMirror(sl) end
        end
        --  the floor under a point (sl.floorY; nil = none found), asked about 8 times a second and eased
        local function updateFloor(sl, from, camera, camPos)
            local now = os.clock()
            if sl.floorAt ~= nil and now - sl.floorAt <= 0.12 then return end
            sl.floorAt = now
            local filter = { camera }
            if localPlayer ~= nil and localPlayer.Character ~= nil then table.insert(filter, localPlayer.Character) end
            floorParams.FilterDescendantsInstances = filter
            local y = findFloor(from, camPos)
            if y == nil then
                sl.floorY = nil
            elseif sl.floorY == nil or math.abs(sl.floorY - y) > 6 then
                sl.floorY = y
            else
                sl.floorY += (y - sl.floorY) * 0.5
            end
        end
        --  trueCF / trueSize: where the real plate is in the world (before the Neon Glow shrink towards the camera)
        local function reflectSlot(sl, s, camera, camPos, trueCF, trueSize, neon, wallPinned, brightness)
            local fy = sl.floorY
            if fy == nil then return false end
            local h = sl.pos.Y - fy
            if h < 0.15 then return false end -- the line is under the floor: nothing to mirror
            ensureMirror(sl)
            local strength = math.clamp((s.ReflectionStrength or 35) / 100, 0.05, 1) * math.clamp(1 - h / 14, 0.2, 1)

            --  the mirror plate: the real one flipped over the floor (the picture is seen from behind, so it comes out flipped)
            local R, U = trueCF.RightVector, trueCF.UpVector
            local mp = Vector3.new(sl.pos.X, 2 * fy - sl.pos.Y, sl.pos.Z)
            local mcf = CFrame.fromMatrix(mp, Vector3.new(R.X, -R.Y, R.Z), Vector3.new(U.X, -U.Y, U.Z))
            local size = trueSize
            if neon and not wallPinned then -- same trick as the line: drawn right in front of the camera, so the bloom reaches it
                local toward = mp - camPos
                local d = toward.Magnitude
                if d > NEAR_DIST * 1.5 then
                    local k = NEAR_DIST / d
                    size = trueSize * k
                    mcf = mcf.Rotation + (camPos + toward * k)
                end
            end
            local sg = sl.msgui
            put(sg, "Enabled", true)
            put(sg, "Brightness", brightness)
            put(sg, "AlwaysOnTop", (not neon) or wallPinned) -- a plate under the floor can only be seen on top of it
            sl.mpart.Size = size
            sl.mpart.CFrame = mcf
            if sl.mpart.Parent ~= camera then sl.mpart.Parent = camera end

            --  the glyphs: copied from the real ones, fainter the higher they are on the plate (= the farther from the floor)
            for _, g in sl.glyphs do
                local m, label = g.mlabel, g.label
                if m == nil then
                    m = label:Clone()
                    m.Parent = sg
                    g.mlabel = m
                    g.mscale = m:FindFirstChildOfClass("UIScale")
                    g.mstroke = m:FindFirstChildOfClass("UIStroke")
                end
                local stroke = g.stroke
                if not (label.TextTransparency >= 1 and stroke.Transparency >= 1 and m.TextTransparency >= 1) then
                    local f = strength * (0.3 + 0.7 * (g.cy / CANVAS_H))
                    put(m, "Position", label.Position)
                    put(m, "TextColor3", label.TextColor3)
                    put(m, "TextStrokeColor3", label.TextStrokeColor3)
                    put(m, "TextTransparency", 1 - (1 - label.TextTransparency) * f)
                    put(m, "TextStrokeTransparency", 1 - (1 - label.TextStrokeTransparency) * f)
                    put(g.mscale, "Scale", g.scale.Scale)
                    put(g.mstroke, "Color", stroke.Color)
                    put(g.mstroke, "Thickness", stroke.Thickness)
                    put(g.mstroke, "Transparency", 1 - (1 - stroke.Transparency) * f)
                end
            end
            local tr, mtr = sl.tr, sl.mtr
            put(mtr, "Text", tr.Text)
            put(mtr, "TextSize", tr.TextSize)
            put(mtr, "Size", tr.Size)
            put(mtr, "TextTransparency", 1 - (1 - tr.TextTransparency) * strength * 0.5)
            put(mtr, "TextStrokeTransparency", 1 - (1 - tr.TextStrokeTransparency) * strength * 0.5)
            return true
        end

        local update = LPH_NO_VIRTUALIZE(function(dt)
            local s = settings()
            local on = s ~= nil and s.Enabled == true
            local accent = accentColor(s, dt)

            drawPanel(s, on and s.Hud ~= false and (state.hasSong or not state.online or K.MenuOpen))

            --  3D lyrics
            local camera = workspace.CurrentCamera
            local show3d = on and s.Lyrics3D ~= false and state.hasSong and state.lyrics ~= nil and camera ~= nil
            if not show3d then
                for _, sl in slots do
                    put(sl.sgui, "Enabled", false)
                    hideMirror(sl, false)
                end
                shownIndex, shownLyrics = nil, nil
                syncBloom(s, false)
                return
            end

            local pos = positionMs(s.Offset or 0)
            local index, line = currentLine(pos)
            if index ~= shownIndex or state.lyrics ~= shownLyrics then
                --  a new line: the old one fades out where it is, the new one shows up at a random spread around the view
                slots[active].target = 0
                active = active == 1 and 2 or 1
                local new = slots[active]
                setSlotLine(new, line, index and state.lyrics[index + 1] or nil, s.Spread or 20)
                new.alpha = 0
                new.target = (line and line.text ~= "") and 1 or 0
                shownIndex, shownLyrics = index, state.lyrics
            end

            local sizeMul = (s.Size or 100) / 100
            local st = lyricStyle(s, accent)
            local neon = st.neon
            local follow = s.Follow ~= false
            local floorOn = s.FloorReflection == true
            syncBloom(s, neon and s.LyricsBloom ~= false)
            local fadeStep = math.min(1, dt / 0.4)
            local followStep = 1 - math.exp(-dt / 0.09)
            local cf = camera.CFrame
            local camPos = cf.Position

            --  Stick To Walls: ONE wall for both lines (the one straight ahead, level: a downward look would hit the floor
            --  first); a line's own spread then moves it along that wall, at the same angle it would have in the air
            local wallHit
            if s.WallMount == true then
                local filter = { camera }
                if localPlayer ~= nil and localPlayer.Character ~= nil then table.insert(filter, localPlayer.Character) end
                wallParams.FilterDescendantsInstances = filter
                local look = cf.LookVector
                local level = Vector3.new(look.X, 0, look.Z)
                if level.Magnitude > 0.05 then
                    local hit = workspace:Raycast(camPos, level.Unit * ((s.Distance or 14) * 4), wallParams)
                    if hit ~= nil and math.abs(hit.Normal.Y) < 0.6 then wallHit = hit end
                end
            end

            for _, sl in slots do
                --  fade (0.4 s, linear)
                if sl.alpha < sl.target then sl.alpha = math.min(sl.target, sl.alpha + fadeStep)
                elseif sl.alpha > sl.target then sl.alpha = math.max(sl.target, sl.alpha - fadeStep) end

                local visible = sl.alpha > 0.01 and sl.line ~= nil
                put(sl.sgui, "Enabled", visible)
                local brightness = neon and math.clamp(s.NeonLevel or 1.2, 1, 12) or 1
                put(sl.sgui, "Brightness", brightness)
                local reflected = false
                -- Roblox draws an AlwaysOnTop gui after the post effects, so Bloom (the game's or the hub's) never touches it:
                -- with Neon Glow on the lyrics are part of the scene instead, where something closer (the weapon, a wall)
                -- would cover them. A floating line is drawn right in front of the camera, so nothing covers it; a line pasted on
                -- a wall cannot be, so it is drawn on top only while it is covered, and in the scene (with the bloom) the
                -- rest of the time; a short hold keeps it from flickering at the edge of the weapon.
                local onTop = not neon
                if neon and sl.wallPinned == true and sl.alpha > 0.01 and sl.pos ~= nil then
                    local filter = { camera }
                    if localPlayer ~= nil and localPlayer.Character ~= nil then table.insert(filter, localPlayer.Character) end
                    occParams.FilterDescendantsInstances = filter
                    local toward = sl.pos - camera.CFrame.Position
                    local hit = workspace:Raycast(camera.CFrame.Position, toward, occParams)
                    local now = os.clock()
                    if hit ~= nil and hit.Distance < toward.Magnitude - 0.3 then sl.coveredAt = now end
                    onTop = sl.coveredAt ~= nil and now - sl.coveredAt < 0.3
                end
                put(sl.sgui, "AlwaysOnTop", onTop)
                if visible then
                    --  placement: in front of the camera, turned by the line's own spread, nudged by the offsets
                    local base = cf * CFrame.Angles(math.rad(sl.pitch), math.rad(sl.yaw), 0)
                    local distance = s.Distance or 14
                    local target = (base * CFrame.new(0, 0, -distance)).Position
                        + cf.RightVector * (s.OffsetX or 0) + cf.UpVector * (s.OffsetY or -2.5)
                    --  pasted on the wall: when a line appears it is put on the wall in front of you, facing out of it, at its
                    --  own size (it looks smaller the farther the wall is), and it stays THERE whichever way you turn; with no
                    --  wall at that moment the line floats in front of the camera as usual
                    --  Floor Reflection: the line floats at least ReflectionHeight above the floor (a pasted one stays where it is)
                    if floorOn and s.WallMount ~= true then
                        updateFloor(sl, target, camera, camPos)
                        if sl.floorY ~= nil then
                            target = Vector3.new(target.X, math.max(target.Y, sl.floorY + (s.ReflectionHeight or 1.5)), target.Z)
                        end
                    end
                    local wallNormal
                    local trueCF, trueSize -- the plate where it really is (the reflection mirrors this one)
                    if s.WallMount == true then
                        if sl.locked == nil then
                            if wallHit ~= nil then
                                local n = wallHit.Normal
                                local along = Vector3.yAxis:Cross(n)
                                local reach = wallHit.Distance
                                sl.locked = {
                                    pos = wallHit.Position + n * 0.08
                                        + along * ((s.OffsetX or 0) - math.tan(math.rad(sl.yaw)) * reach) -- a positive yaw turns left
                                        + Vector3.yAxis * ((s.OffsetY or -2.5) + math.tan(math.rad(sl.pitch)) * reach),
                                    normal = n,
                                }
                            else
                                sl.locked = false
                            end
                        end
                        if sl.locked then
                            target = sl.locked.pos
                            wallNormal = sl.locked.normal
                        end
                    else
                        sl.locked = nil
                    end
                    if wallNormal ~= nil then
                        sl.pos = target
                    elseif sl.pos == nil then
                        sl.pos = target
                    elseif follow then
                        sl.pos = sl.pos:Lerp(target, followStep)
                    end
                    sl.wallPinned = wallNormal ~= nil
                    if wallNormal ~= nil then
                        sl.part.Size = Vector3.new(PART_W * sizeMul, PART_H * sizeMul, 0.05)
                        sl.part.CFrame = CFrame.lookAt(sl.pos, sl.pos + wallNormal)
                        trueSize, trueCF = sl.part.Size, sl.part.CFrame
                    else
                        --  Neon Glow, a floating line: it is drawn right in front of the camera (closer than the weapon and
                        --  any wall) and scaled down by the same factor, so it looks exactly the same size and place on
                        --  screen but nothing can cover it, and it stays part of the scene, so the bloom reaches it
                        local toLine = sl.pos - camPos
                        local dist = toLine.Magnitude
                        local k = (neon and dist > NEAR_DIST * 1.5) and NEAR_DIST / dist or 1
                        sl.part.Size = Vector3.new(PART_W * sizeMul * k, PART_H * sizeMul * k, 0.05 * k)
                        sl.part.CFrame = CFrame.lookAt(camPos + toLine * k, camPos)
                        trueSize = Vector3.new(PART_W * sizeMul, PART_H * sizeMul, 0.05)
                        trueCF = CFrame.lookAt(sl.pos, camPos)
                    end
                    if sl.part.Parent ~= camera then sl.part.Parent = camera end

                    animateGlyphs(sl, pos, st)
                    if floorOn and trueCF ~= nil then
                        if s.WallMount == true then updateFloor(sl, sl.pos, camera, camPos) end
                        reflected = reflectSlot(sl, s, camera, camPos, trueCF, trueSize, neon, wallNormal ~= nil, brightness)
                    end
                end
                if not reflected then hideMirror(sl, floorOn) end
            end
        end)

        local conn = K.track(RunService.RenderStepped:Connect(function(dt)
            local ok, err = pcall(update, dt)
            if not ok and not K.__musWarned then
                K.__musWarned = true
                warn("[PW_MUSIC] " .. tostring(err))
            end
        end))
        K.onUnload(function()
            alive = false
            pcall(function() conn:Disconnect() end)
            if bloom ~= nil then pcall(function() bloom:Destroy() end) end
            for _, sl in slots do
                pcall(function() sl.part:Destroy() end)
                pcall(function() sl.sgui:Destroy() end)
                pcall(dropMirror, sl)
            end
            pcall(function() gui:Destroy() end)
            local delfile_ = K.fn("delfile")
            if delfile_ then
                for _, path in coverFiles do pcall(delfile_, path) end
            end
        end)
    end

    ---- 選單 ----
    local ICON = "rbxassetid://8547310764"
    local page = window:CreatePage({Icon = ICON})
    -- 這張圖載不出來，改畫一個音符；顏色跟著分頁圖示的選取狀態走
    for _, icon in ipairs(window.ScreenGui:GetDescendants()) do
        if icon:IsA("ImageLabel") and icon.Image == ICON then
            local note = Instance.new("TextLabel")
            note.BackgroundTransparency = 1
            note.Size = UDim2.fromScale(1, 1)
            note.Font = Enum.Font.SourceSansBold
            note.TextSize = 46
            note.Text = "♫"
            note.TextColor3 = icon.ImageColor3
            note.ZIndex = icon.ZIndex
            note.Parent = icon
            icon.Image = ""
            K.track(icon:GetPropertyChangedSignal("ImageColor3"):Connect(function()
                note.TextColor3 = icon.ImageColor3
            end))
        end
    end

    local function setter(key) return function(v) data[key] = v end end
    local function toggle(section, name, key)
        controls[key] = section:CreateToggle({Name = name, State = data[key], Callback = setter(key)})
    end
    -- step：滑桿一格多少
    local function slider(section, name, key, min, max, step)
        controls[key] = section:CreateSlider({Name = name, Min = min, Max = max, State = data[key], Decimals = step or 1, Callback = setter(key)})
    end

    local player = page:CreateSection({Name = "音樂播放器", Size = 370, Side = "Left"})
    toggle(player, "音樂歌詞", "Enabled")
    controls.Color = player:CreateColorpicker({Name = "歌詞顏色", State = data.Color, Callback = setter("Color")})
    toggle(player, "播放器介面", "Hud")
    toggle(player, "封面", "Cover")
    toggle(player, "封面取色", "CoverColor")
    slider(player, "播放器大小 (%)", "Scale", 50, 200)
    slider(player, "播放器位置 X (%)", "PosX", 0, 100, 0.1)
    slider(player, "播放器位置 Y (%)", "PosY", 0, 100, 0.1)
    local send = K.fn("request") or K.fn("http_request")
    local function command(cmd)
        if send then task.spawn(pcall, send, { Url = HOST .. "/api/control?cmd=" .. cmd, Method = "GET", Headers = { ["X-NowPlaying"] = "1" } }) end
    end
    player:CreateButton({Name = "上一首", Callback = function() command("prev") end})
    player:CreateButton({Name = "播放 / 暫停", Callback = function() command("toggle") end})
    player:CreateButton({Name = "下一首", Callback = function() command("next") end})

    local source = page:CreateSection({Name = "歌詞來源", Size = 112, Side = "Left"})
    toggle(source, "線上歌詞來源", "Fallback")
    slider(source, "歌詞時間偏移 (ms)", "Offset", -3000, 3000)

    local lyrics = page:CreateSection({Name = "3D 歌詞", Size = 500, Side = "Right"})
    toggle(lyrics, "3D 歌詞", "Lyrics3D")
    slider(lyrics, "歌詞大小 (%)", "Size", 30, 300)
    slider(lyrics, "距離", "Distance", 4, 40)
    slider(lyrics, "X 偏移", "OffsetX", -10, 10, 0.1)
    slider(lyrics, "Y 偏移", "OffsetY", -10, 10, 0.1)
    slider(lyrics, "散布角度 (度)", "Spread", 0, 60)
    slider(lyrics, "歌詞不透明度 (%)", "Opacity", 10, 100, 5)
    toggle(lyrics, "跟隨視角", "Follow")
    toggle(lyrics, "逐字彈出", "WordPop")
    toggle(lyrics, "手繪抖動", "Wiggle")
    toggle(lyrics, "歌詞發光", "Glow")
    toggle(lyrics, "彩虹色", "Rainbow")
    toggle(lyrics, "中文翻譯", "Translation")
    toggle(lyrics, "貼在牆上", "WallMount")
    toggle(lyrics, "地板反光", "FloorReflection")
    slider(lyrics, "反光強度 (%)", "ReflectionStrength", 5, 100, 5)
    slider(lyrics, "反光離地高度", "ReflectionHeight", 0, 8, 0.25)
    toggle(lyrics, "霓虹發光", "NeonGlow")
    slider(lyrics, "霓虹強度", "NeonLevel", 1, 12, 0.5)
    toggle(lyrics, "歌詞泛光", "LyricsBloom")
    slider(lyrics, "泛光強度", "BloomLevel", 0.1, 3, 0.1)
    slider(lyrics, "泛光門檻", "BloomThreshold", 0.5, 3, 0.05)

    startMusic("Music", nil, HOST, true)

    return function()
        for _, f in ipairs(cleanups) do pcall(f) end
        for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
    end
end
end)()
local unloadMusic = music(window)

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
		-- 「天使光環」開關改名成「光環」，舊設定檔照樣讀得到
		local renamed = data.values["視覺/Toggle/天使光環"]
		if renamed ~= nil and data.values["視覺/Toggle/光環"] == nil then data.values["視覺/Toggle/光環"] = renamed end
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
	---- 開著選單時解開滑鼠鎖定（第一人稱、強制鎖游標的遊戲），關掉就還給遊戲 ----
	local unlockOn, held = true, false
	-- 開選單那一刻的狀態，以及開著的期間遊戲有沒有又鎖回去／又藏起游標
	local openBehavior, openIcon, relocked, rehidden
	-- Modal 按鈕：Roblox 看到它顯示中就會放開滑鼠
	local modal = Instance.new("TextButton")
	modal.Name = "Modal"
	modal.Text = ""
	modal.BackgroundTransparency = 1
	modal.Size = UDim2.fromOffset(0, 0)
	modal.Modal = true
	modal.Parent = window.ScreenGui

	local function releaseMouse()
		if not held then return end
		held = false
		-- 每幀都鎖的遊戲（含第一人稱）自己會鎖回去，這裡一律放開；
		-- 只有「鎖一次就不再管」的遊戲才需要幫它鎖回去。右鍵轉視角那種暫時鎖定絕不套回去
		local once = openBehavior == Enum.MouseBehavior.LockCenter and not relocked
		UIS.MouseBehavior = once and Enum.MouseBehavior.LockCenter or Enum.MouseBehavior.Default
		UIS.MouseIconEnabled = openIcon or rehidden
	end
	local function holdMouse()
		modal.Visible = unlockOn
		if not (unlockOn and menuOpen()) then
			releaseMouse()
			return
		end
		if not held then
			held, relocked, rehidden = true, false, false
			openBehavior, openIcon = UIS.MouseBehavior, UIS.MouseIconEnabled
		else
			if UIS.MouseBehavior == Enum.MouseBehavior.LockCenter then relocked = true end
			if not UIS.MouseIconEnabled then rehidden = true end
		end
		local behavior = UIS.MouseBehavior
		-- 按著右鍵轉視角是玩家自己的操作，不要打斷
		local dragging = behavior == Enum.MouseBehavior.LockCurrentPosition and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
		if behavior ~= Enum.MouseBehavior.Default and not dragging then
			UIS.MouseBehavior = Enum.MouseBehavior.Default
		end
		UIS.MouseIconEnabled = true
	end
	-- 排在鏡頭腳本後面，遊戲每幀鎖住也蓋得掉
	RunService:BindToRenderStep("PW_MouseUnlock", Enum.RenderPriority.Last.Value + 100, holdMouse)
	connections[#connections + 1] = RunService.Heartbeat:Connect(holdMouse)
	menu:CreateToggle({Name = "開選單解鎖滑鼠", State = true, Callback = function(v) unlockOn = v end})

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
		RunService:UnbindFromRenderStep("PW_MouseUnlock")
		releaseMouse()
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
	["光環"] = "Aura",
	["光環款式"] = "Aura Style",
	["天使（原本）"] = "Angel (Original)",
	["使用款式原色"] = "Original Colors",
	["粒子量 (%)"] = "Particle Amount (%)",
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
	["直線粗細"] = "Line Width",
	["準星樣式"] = "Crosshair Style",
	["菱形"] = "Diamond",
	["直線"] = "Straight Line",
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
	["開選單解鎖滑鼠"] = "Unlock Mouse in Menu",
	["閃電"] = "Lightning",
	["上一首"] = "Previous",
	["播放 / 暫停"] = "Play / Pause",
	["下一首"] = "Next",
	["音樂播放器"] = "Music Player",
	["音樂歌詞"] = "Music Lyrics",
	["歌詞顏色"] = "Lyrics Color",
	["播放器介面"] = "Player HUD",
	["封面"] = "Cover Art",
	["封面取色"] = "Cover Color",
	["歌詞來源"] = "Lyrics Source",
	["線上歌詞來源"] = "Online Lyric Sources",
	["歌詞時間偏移 (ms)"] = "Lyric Offset (ms)",
	["3D 歌詞"] = "3D Lyrics",
	["歌詞大小 (%)"] = "Lyric Size (%)",
	["X 偏移"] = "Offset X",
	["Y 偏移"] = "Offset Y",
	["散布角度 (度)"] = "Spread Angle (deg)",
	["歌詞不透明度 (%)"] = "Lyrics Opacity (%)",
	["跟隨視角"] = "Follow View",
	["逐字彈出"] = "Word Pop",
	["手繪抖動"] = "Wiggle",
	["歌詞發光"] = "Lyrics Glow",
	["彩虹色"] = "Rainbow Lyrics",
	["中文翻譯"] = "Translation",
	["貼在牆上"] = "Stick To Walls",
	["地板反光"] = "Floor Reflection",
	["反光強度 (%)"] = "Reflection Strength (%)",
	["反光離地高度"] = "Reflection Height",
	["霓虹發光"] = "Neon Glow",
	["霓虹強度"] = "Neon Intensity",
	["歌詞泛光"] = "Lyrics Bloom",
	["播放器大小 (%)"] = "Player Size (%)",
	["播放器位置 X (%)"] = "Player Position X (%)",
	["播放器位置 Y (%)"] = "Player Position Y (%)",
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
	unloadMusic()
	for _, c in pairs(library.Connections) do c:Disconnect() end
	window.ScreenGui:Destroy()
end

print("[UI demo] loaded")
