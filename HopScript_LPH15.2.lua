-- ============================================================================
-- TzuanLogEnv (.lph) Luraph Deobfuscator — Luraph v15.2 (devirt + luaclean)
-- Discord https://discord.com/invite/usv255Pw4t
-- Time: 364886.25 ms | Strings: 464 | URLs: 6 | Webhooks: 0
-- ============================================================================

local function __geniter_packed(f, s, var)
	local c = coroutine.wrap(function(a, b, v)
		coroutine.yield()

		for k, v2, v3, v4, v5, v6, v7, v8, v9, v10 in a, b, v do
			coroutine.yield(true, { k, v2, v3, v4, v5, v6, v7, v8, v9, v10 })
		end
	end)

	c(f, s, var)
	return c
end

local n = 931610372
local n2 = 1391026043

local function fn(arg)
	local v2 = typeof

	if v2(game) ~= "Instance" then
		return 316762602, false
	end

	if typeof(workspace) ~= "Instance" then
		return 316762602, false
	end

	if typeof(Vector3.new()) ~= "Vector3" then
		return 316762602, false
	end

	if typeof(CFrame.new()) ~= "CFrame" then
		return 316762602, false
	end
	local v4 = type
	local jobId = game.JobId

	if v4(jobId) ~= "string" then
		return 316762602, false
	end

	if type(game.PlaceId) ~= "number" then
		return 316762602, false
	end

	if type(task) ~= "table" then
		return 316762602, false
	end
	local v6 = type
	local spawn = task.spawn

	if v6(spawn) ~= "function" then
		return 316762602, false
	end
	local flag = false
	local spawn2 = task.spawn

	local function fn2()
		flag = true
	end

	spawn2(fn2)
	if not flag then
		return 316762602, false
	end
	return 316762602, true
end

local v2, v3 = fn(n2 + 2909753908)

if v3 then
	repeat
		wait()
	until game:IsLoaded()


	-- ============================================================================
	-- SECTION 1: KEY AUTHENTICATION SYSTEM & KEY UI (SHA-256 / HMAC / RSA-2048)
	-- ============================================================================
	local function runAuthSystem(arg)
		if not game:IsLoaded() then
			game.Loaded:Wait()
		end

		local function createKeyInterface(arg2)
			local TweenService = game:GetService("TweenService")

			local AuthUI = {
				interfaceName = "Night Hub",
				titleText = "Night Hub",
				hintText = "Enter your key to continue",
				keyInputLabelText = "License key",
				submitButtonText = "Submit Key",
				getKeyButtonText = "GET KEY",
			}

			AuthUI.getKeyUrl = "https://103.69.96.168/key?ver=NightHub"

			AuthUI.loadingStageMessages = {
				"Authorising session",
				"Fetching components",
				"Building interface",
				"Restoring settings",
				"Finishing up",
			}

			AuthUI.maximumKeyLength = 44
			AuthUI.savedKeyFilePath = "NightHub/tester-key.txt"
			local str = "NightHub/tester-key.txt"
			AuthUI.savedKeyCheckMessage = "Checking saved key"
			AuthUI.savedKeyCheckTimeoutSeconds = 15
			AuthUI.validateLicenseKey = nil
			AuthUI.onLicenseKeyAccepted = nil

			local function fn4(arg3, arg4, arg5)
				return Color3.fromRGB(arg3, arg4, arg5)
			end

			local v7 = fn4(24, 24, 26)

			local v9 = fn4(18, 18, 20)
			local v10 = fn4(237, 237, 235)
			local v11 = fn4(150, 150, 146)
			local v12 = fn4(143, 143, 139)
			local v13 = fn4(111, 140, 208)
			local v14 = fn4(214, 90, 74)
			local v15 = fn4(122, 190, 128)
			local v16 = v13
			local v17 = fn4(128, 156, 220)

			local v18 = fn4(92, 117, 175)
			local v19 = fn4(58, 122, 68)

			local v21 = fn4(255, 255, 255)
			local v22 = fn4(240, 246, 240)
			local n11 = 444
			local n12 = 354
			local n13 = 320
			local n14 = 88

			local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			local regular = Enum.FontWeight.Regular
			local bold = Enum.FontWeight.Bold

			local function fn5(arg3)
				local font = Font.new
				local str2

				if arg3 then
					str2 = "rbxasset://fonts/families/RobotoMono.json"
				else
					arg3 = regular
					str2 = "rbxasset://fonts/families/RobotoMono.json"
				end

				return font(str2, arg3)
			end

			local function fn6(arg3, arg4, parent)
				local instance = Instance.new(arg3)
				local v23, v24, v25 = pairs(arg4)
				local v26 = __geniter_packed(v23, v24, v25)
				local v27 = table.pack(v26())

				if v27[1] then
					local v28 = (v27[2])[1]
					local v29 = (v27[2])[2]

					while true do
						instance[v28] = v29
						local v30 = table.pack(v26())

						if not v30[1] then
							break
						end

						v28 = (v30[2])[1]
						v29 = (v30[2])[2]
					end
				end

				instance.Parent = parent
				return instance
			end

			local function fn7(arg3, arg4, arg5)
				local v23 = table.pack(fn6("UICorner", { Name = arg4, CornerRadius = UDim.new(0, arg3) }, arg5))
				return table.unpack(v23, 1, v23.n)
			end

			local function fn8(arg3, arg4)
				local v23 = fn6
				local tbl2 = { Name = arg3, Color = fn4(255, 255, 255), Transparency = 0.65, Thickness = 1 }
				local applyStrokeMode = Enum.ApplyStrokeMode

				tbl2.ApplyStrokeMode = applyStrokeMode.Border
				tbl2.LineJoinMode = Enum.LineJoinMode.Round
				return v23("UIStroke", tbl2, arg4)
			end

			local function fn9(arg3, text, textSize, textColor3, arg4, arg5, arg6)
				local v24 = table.pack()
				local v25 = arg3
				local str2 = arg5
				local v26 = arg4
				local n21 = 0
				local flag = true

				while flag do
					local v27 = fn6
					local tbl2 =
						{ Name = v25, Size = UDim2.new(0, str2, 0, math.floor(textSize * 1.2 + 0.5)), Position = v26 }
					v25 = v27
					str2 = "TextLabel"
					v26 = tbl2
					n21 = 1
					flag = false
				end

				if n21 <= 1 then
					v26.BackgroundTransparency = 1
					v26.Text = text
					v26.TextColor3 = textColor3
					v26.TextSize = textSize
					v26.FontFace = fn5()
					v26.TextXAlignment = Enum.TextXAlignment.Left
					return v25(str2, v26, arg6)
				end

				v24.n = 1 + v24.n - 1
				table.move(v24, 1, v24.n, 1, v24)
				return table.unpack(v24, 1, v24.n)
			end

			local function fn10()
				local hui = gethui and gethui()
				hui = hui or game:GetService("CoreGui")

				if syn and syn.protect_gui then
					return hui, syn.protect_gui
				end

				return hui, protect_gui
			end

			local function fn11(arg3)
				local n22 = 2

				while not (n22 <= 1) do
					arg3 = arg3:gsub("^%s+", ""):gsub("%s+$", "")
					n22 = 1
				end

				return arg3
			end

			local function fn12(arg3)
				local v24 = setclipboard or toclipboard
				if type(v24) ~= "function" then
					return false
				end
				return pcall(v24, arg3)
			end

			local function fn13(arg3)
				local match = AuthUI.savedKeyFilePath:match("^(.*)[/]")

				if match then
					local v24 = match

					if isfolder and makefolder and not isfolder(v24) then
						pcall(makefolder, v24)
					end
				end

				pcall(writefile, AuthUI.savedKeyFilePath, arg3)
			end

			local function deleteSavedLicenseKey()
				local v24 = isfile

				if v24 and isfile(AuthUI.savedKeyFilePath) then
					pcall(delfile, AuthUI.savedKeyFilePath)
				end

				if isfile and isfile(str) then
					pcall(delfile, str)
				end
			end

			AuthUI.deleteSavedLicenseKey = deleteSavedLicenseKey

			local function fn14()
				local v26 = nil
				local v27 = isfile

				if v27 then
					local savedKeyFilePath = v27

					if not readfile then
						return
					end

					local v28, v29, v30

					if type(savedKeyFilePath) ~= "nil" then
						local ok, result

						if isfile(AuthUI.savedKeyFilePath) then
							savedKeyFilePath = AuthUI.savedKeyFilePath

							if savedKeyFilePath then
								ok, result = pcall(readfile, savedKeyFilePath)

								if not ok then
									return
								end

								v26 = result
								if type(v26) ~= "string" then
									return
								end

								if savedKeyFilePath == str then
									fn13(v26)
								end

								v28 = fn11(v26)

								if v28 ~= "" then
									v29 = v28
									v30 = utf8.len(v29)

									if v30 then
										if v30 > AuthUI.maximumKeyLength then
											return
										end
										return v29
									end
								end

								return
							end

							if isfile(str) then
								savedKeyFilePath = str

								if savedKeyFilePath then
									ok, result = pcall(readfile, savedKeyFilePath)

									if not ok then
										return
									end

									v26 = result
									if type(v26) ~= "string" then
										return
									end

									if savedKeyFilePath == str then
										fn13(v26)
									end

									v28 = fn11(v26)

									if v28 ~= "" then
										v29 = v28
										v30 = utf8.len(v29)

										if v30 then
											if v30 > AuthUI.maximumKeyLength then
												return
											end
											return v29
										end
									end

									return
								end
							end

							return
						end

						if isfile(str) then
							savedKeyFilePath = str

							if savedKeyFilePath then
								ok, result = pcall(readfile, savedKeyFilePath)

								if not ok then
									return
								end

								v26 = result
								if type(v26) ~= "string" then
									return
								end

								if savedKeyFilePath == str then
									fn13(v26)
								end

								v28 = fn11(v26)

								if v28 ~= "" then
									v29 = v28
									v30 = utf8.len(v29)

									if v30 then
										if v30 > AuthUI.maximumKeyLength then
											return
										end
										return v29
									end
								end

								return
							end
						end

						return
					end

					if type(v26) ~= "string" then
						return
					end

					if savedKeyFilePath == str then
						fn13(v26)
					end

					v28 = fn11(v26)

					if v28 ~= "" then
						v29 = v28
						v30 = utf8.len(v29)

						if v30 then
							if v30 > AuthUI.maximumKeyLength then
								return
							end
							return v29
						end
					end

					return
				end
			end

			AuthUI.destroyInterface = function()
				local v27 = nil
				local n25 = 0
				local flag = true

				while true do
					if flag then
						local v28 = fn10():FindFirstChild(AuthUI.interfaceName)

						if v28 then
							v27 = v28
							n25 = 1
							flag = false
						else
							n25 = 2
							flag = false
						end

						continue
					end

					if n25 <= 1 then
						v27:Destroy()
						n25 = 2
						flag = false
						continue
					end

					break
				end
			end

			AuthUI.showInterface = function(arg3, arg4)
				local n25, v27, v28, n26, v29, v30, v31, v32, ScreenGui, Frame
				local n27, v33, CanvasGroup, v34, v35, CanvasGroup2

				do
					v27 = arg4
					local v36 = arg3
					v28 = nil

					AuthUI.destroyInterface()

					local v37 = fn14()
					local flag = v36 ~= nil

					if flag then
						v30 = v37
						local v38 = type

						local flag2 = v38(v36) ~= "string"

						v31 = flag2
					else
						v31 = flag
						v30 = v37
					end

					local flag2 = type(v36) == "string" and fn11(v36) or nil

					if flag2 == "" then
						v32 = nil
					else
						v32 = flag2
					end

					local flag3 = not v31

					if v31 then
						v30 = flag3
					else
						v30 = v32 or v30
					end

					v30 = v30 or nil
					local v38, v39 = fn10()

					local v40 = v39

					ScreenGui = fn6("ScreenGui", {
						Name = AuthUI.interfaceName,
						DisplayOrder = 10,
						IgnoreGuiInset = true,
						ResetOnSpawn = false,
						ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
					}, v38)

					if v40 then
						pcall(v40, ScreenGui)
					end

					Frame = fn6("Frame", {
						Name = "Scrim",
						Size = UDim2.new(1, 0, 1, 0),
						BackgroundColor3 = fn4(0, 0, 0),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Active = true,
						ZIndex = 1,
					}, ScreenGui)

					local v41 = fn6
					local tbl2 = { Name = "Root" }
					local udim2 = UDim2.fromOffset
					local v42 = n11

					tbl2.Size = udim2(v42 + 16, n12 + 16)
					tbl2.Position = UDim2.new(0.5, 0, 0.5, 0)
					tbl2.AnchorPoint = Vector2.new(0.5, 0.5)

					tbl2.BackgroundTransparency = 1
					tbl2.GroupTransparency = 1
					tbl2.ZIndex = 2
					CanvasGroup = v41("CanvasGroup", tbl2, ScreenGui)

					local tbl3 = { 1, -1, nil, 5, v28 }
					local n32 = tbl3[4] + -1
					tbl3[4] = n32

					while true do
						local n33 = n32 * 2
						local v45 = fn6
						local tbl4 = {}
						local name = ("Aura%*"):format(n32)

						tbl4.Name = name
						local udim22 = UDim2.new

						tbl4.Size = udim22(1, n33 * 2 - 16 - 4, 1, n33 * 2 - 16 - 4)
						tbl4.Position = UDim2.new(0.5, 0, 0.5, 0)
						tbl4.AnchorPoint = Vector2.new(0.5, 0.5)
						tbl4.BackgroundColor3 = v13
						tbl4.BackgroundTransparency = 0.83
						tbl4.BorderSizePixel = 0
						local Frame2 = v45("Frame", tbl4, CanvasGroup)
						fn7(12 + n33, "AuraCorner", Frame2)

						n32 = tbl3[4] + -1
						local flag4 = false
						flag4 = n32 >= 1 or flag4
						tbl3[4] = n32
						if flag4 then
							continue
						end
						break
					end

					local v45 = fn6
					local tbl4 = { Name = "Panel" }
					local udim22 = UDim2.new

					tbl4.Size = udim22(1, -20, 1, -20)
					tbl4.Position = UDim2.new(0.5, 0, 0.5, 0)
					tbl4.AnchorPoint = Vector2.new(0.5, 0.5)
					tbl4.BackgroundColor3 = v7
					tbl4.BorderSizePixel = 0
					local Frame2 = v45("Frame", tbl4, CanvasGroup)
					fn7(12, "PanelCorner", Frame2)
					fn8("PanelStroke", Frame2)
					local v47 = fn6

					v35 = Frame2
					CanvasGroup2 = v47(
						"CanvasGroup",
						{ Name = "Body", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 },
						v35
					)
				end

				fn9("Title", AuthUI.titleText, 20, v10, UDim2.new(0, 22, 0, 22), 340, CanvasGroup2).FontFace = fn5(bold)
				local tbl2, v36

				do
					local v37 = fn9
					local hintText = AuthUI.hintText
					local v38 = v11

					v37("Hint", hintText, 13, v38, UDim2.new(0, 22, 0, 52), 340, CanvasGroup2)

					local TextButton = fn6("TextButton", {
						Name = "Close",
						Size = UDim2.new(0, 32, 0, 32),
						Position = UDim2.new(1, -12, 0, 18),
						AnchorPoint = Vector2.new(1, 0),
						BackgroundTransparency = 1,
						Text = "",
						FontFace = fn5(),
						AutoButtonColor = false,
					}, CanvasGroup2)

					tbl2 = {}
					local v40, v41, v42 = ipairs({ 45, -45 })
					local v43 = TextButton
					local v44 = __geniter_packed(v40, v41, v42)
					local v45 = table.pack(v44())

					if v45[1] then
						local v46 = (v45[2])[1]
						local v47 = (v45[2])[2]

						while true do
							local v48 = fn6

							tbl2[v46] = v48("Frame", {
								Name = ("Bar%*"):format(v46),
								Size = UDim2.new(0, 13, 0, 1),
								Position = UDim2.new(0.5, 0, 0.5, 0),
								AnchorPoint = Vector2.new(0.5, 0.5),
								BackgroundColor3 = v12,
								Rotation = v47,
								BorderSizePixel = 0,
							}, v43)

							local v50 = table.pack(v44())

							if not v50[1] then
								break
							end

							v46 = (v50[2])[1]
							v47 = (v50[2])[2]
						end
					end

					local v46 = fn6
					local tbl3 = { Name = "Divider", Size = UDim2.new(1, -44, 0, 1) }
					v36 = v43
					tbl3.Position = UDim2.new(0, 22, 0, 88)
					tbl3.BackgroundColor3 = fn4(255, 255, 255)
					tbl3.BackgroundTransparency = 0.86
					tbl3.BorderSizePixel = 0
					v46("Frame", tbl3, CanvasGroup2)
				end

				fn9("Label", AuthUI.keyInputLabelText, 13, v11, UDim2.new(0, 22, 0, 108), 220, CanvasGroup2)
				local FieldStroke, TextBox

				local Frame2 = fn6("Frame", {
					Name = "Field",
					Size = UDim2.new(1, -44, 0, 50),
					Position = UDim2.new(0, 22, 0, 130),
					BackgroundColor3 = v9,
					BorderSizePixel = 0,
				}, CanvasGroup2)

				fn7(8, "FieldCorner", Frame2)
				FieldStroke = fn8("FieldStroke", Frame2)

				TextBox = fn6("TextBox", {
					Name = "Box",
					Size = UDim2.new(1, -32, 1, 0),
					Position = UDim2.new(0, 16, 0, 0),
					BackgroundTransparency = 1,
					Text = "",
					PlaceholderText = "Paste your key here",
					PlaceholderColor3 = v12,
					TextColor3 = v10,
					TextSize = 16,
					FontFace = fn5(),
					TextXAlignment = Enum.TextXAlignment.Left,
					ClearTextOnFocus = false,
					MultiLine = false,
				}, Frame2)

				local Err
				Err = fn9("Err", "", 13, v14, UDim2.new(0, 22, 0, 192), 400, CanvasGroup2)
				local TextButton, v37, v38, TextLabel, v39, TextButton2

				do
					TextButton = fn6("TextButton", {
						Name = "Submit",
						Size = UDim2.new(1, -44, 0, 50),
						Position = UDim2.new(0, 22, 0, 218),
						BackgroundColor3 = v16,
						Text = "",
						FontFace = fn5(),
						AutoButtonColor = false,
						BorderSizePixel = 0,
					}, CanvasGroup2)

					fn7(8, "SubmitCorner", TextButton)
					local v40 = fn6

					local tbl3 = { Name = "SubmitTitle", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }

					local submitButtonText = AuthUI.submitButtonText

					tbl3.Text = submitButtonText
					tbl3.TextColor3 = v21
					tbl3.TextSize = 18
					tbl3.FontFace = fn5()
					TextLabel = v40("TextLabel", tbl3, TextButton)
					local v47 = fn6
					local tbl4 = { Name = "GetKey" }

					tbl4.Size = UDim2.new(1, -44, 0, 50)
					tbl4.Position = UDim2.new(0, 22, 0, 278)
					tbl4.BackgroundColor3 = v16
					tbl4.Text = ""
					tbl4.FontFace = fn5()
					tbl4.AutoButtonColor = false
					tbl4.BorderSizePixel = 0
					TextButton2 = v47("TextButton", tbl4, CanvasGroup2)
				end

				fn7(8, "GetKeyCorner", TextButton2)

				do
					local v41 = fn6
					local tbl3 = { Name = "GetKeyTitle", Size = UDim2.new(1, 0, 1, 0) }

					tbl3.BackgroundTransparency = 1
					tbl3.Text = AuthUI.getKeyButtonText
					tbl3.TextColor3 = v21
					tbl3.TextSize = 18
					tbl3.FontFace = fn5()
					v41("TextLabel", tbl3, TextButton2)
				end

				local CanvasGroup3

				do
					local tbl3 = {}
					local v41 = fn6
					tbl3.Name = "Load"
					tbl3.Size = UDim2.new(1, 0, 1, 0)
					tbl3.BackgroundTransparency = 1
					tbl3.GroupTransparency = 1
					tbl3.Visible = false
					CanvasGroup3 = v41("CanvasGroup", tbl3, v35)
				end

				local Step
				Step = fn9("Step", "", 14, v10, UDim2.new(0, 22, 0, 28), 190, CanvasGroup3)
				local Pct
				Pct = fn9("Pct", "0%", 13, v11, UDim2.new(1, -22, 0, 29), 60, CanvasGroup3)
				Pct.AnchorPoint = Vector2.new(1, 0)
				local v41, n28, tweenInfo2, v42, fn15, flag, flag2, text, fn16, fn17
				local fn18, v43, v44

				do
					Pct.TextXAlignment = Enum.TextXAlignment.Right
					local v46 = fn6
					local tbl3 = { Name = "Track", Size = UDim2.new(1, -44, 0, 2), Position = UDim2.new(0, 22, 0, 60) }
					local v47 = fn4

					tbl3.BackgroundColor3 = v47(255, 255, 255)
					tbl3.BackgroundTransparency = 0.88
					tbl3.BorderSizePixel = 0
					local Frame3 = v46("Frame", tbl3, CanvasGroup3)

					local Frame4 = fn6(
						"Frame",
						{ Name = "Fill", Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = v13, BorderSizePixel = 0 },
						Frame3
					)

					tweenInfo2 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					local tweenInfo3 = TweenInfo.new
					local quad = Enum.EasingStyle.Quad
					local in_ = Enum.EasingDirection.In

					local v49 = tweenInfo3(0.12, quad, in_)
					local tweenInfo4 = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

					if v30 then
						CanvasGroup.Size = UDim2.fromOffset(n13 + 16, n14 + 16)
						CanvasGroup2.Visible = false

						CanvasGroup2.GroupTransparency = 1
						CanvasGroup3.Visible = true
						CanvasGroup3.GroupTransparency = 0
					end

					TweenService:Create(Frame, tweenInfo, { BackgroundTransparency = 0.45 }):Play()
					TweenService:Create(CanvasGroup, tweenInfo2, { GroupTransparency = 0 }):Play()

					fn15 = function(arg5, arg6)
						local flag3 = false

						while not flag3 do
							TweenService:Create(arg5, tweenInfo, arg6):Play()
							flag3 = true
						end
					end

					flag = nil
					flag2 = nil
					text = nil

					local function fn19()
						local flag3 = not flag2
						local flag4

						if flag2 then
							flag4 = flag3
						else
							flag4 = ScreenGui.Parent ~= nil
						end

						return flag4
					end

					fn16 = function()
						if fn19() then
							flag2 = true

							if not AuthUI.accepted and type(AuthUI.onInterfaceClosed) == "function" then
								task.spawn(AuthUI.onInterfaceClosed)
							end

							TweenService:Create(Frame, v49, { BackgroundTransparency = 1 }):Play()
							TweenService:Create(CanvasGroup, v49, { GroupTransparency = 1 }):Play()
							task.delay(0.05, ScreenGui.Destroy, ScreenGui)
							return
						end
					end

					fn17 = function(arg5, arg6)
						local v50 = fn15
						local v51 = FieldStroke
						local tbl4 = { Color = arg5, Transparency = arg6 }
						local v52, v53, v54

						if arg6 < 0.3 then
							v52 = v50
							v53 = v51
							v54 = tbl4
							v54.Thickness = 2
						else
							v53 = v51
							v54 = tbl4
							v52 = v50
							v54.Thickness = 1
						end

						v52(v53, v54)
					end

					fn18 = function(text2)
						if fn19() then
							local v50 = Err
							local v51 = v14
							local text3 = TextBox.Text
							Err.Text = text2
							v50.TextColor3 = v51
							text = text3
							fn17(v14, 0)
							return
						end
					end

					local function fn20()
						if Err.Text == "" then
							return
						end

						if TextBox.Text == text then
							return
						end
						Err.Text = ""
						if TextBox:IsFocused() then
							return fn17(v13, 0)
						end
						local v50 = fn17
						local v51 = fn4

						v50(v51(255, 255, 255), 0.65)
					end

					local function fn21(text2)
						Step.TextTransparency = 1
						Step.Text = text2
						TweenService:Create(Step, tweenInfo2, { TextTransparency = 0 }):Play()
					end

					local function fn22(arg5, arg6, arg7)
						local now = os.clock()

						local v51 = now

						while fn19() do
							local n30 = math.min((os.clock() - v51) / arg7, 1)
							local n31 = arg5 + (arg6 - arg5) * (1 - (1 - n30) ^ 2)
							Frame4.Size = UDim2.fromScale(n31, 1)
							Pct.Text = math.floor(n31 * 100) .. "%"
							if n30 >= 1 then
								return
							end
							task.wait(0.05)
						end
					end

					local function fn23(arg5)
						local n31 = #AuthUI.loadingStageMessages
						local n32 = 1 - arg5
						local v51 = ipairs
						local v52 = AuthUI

						for k, loadingStageMessage in v51(v52.loadingStageMessages) do
							if not fn19() then
								return
							end

							fn21(loadingStageMessage)
							fn22(arg5 + n32 * (k - 1) / n31, arg5 + n32 * k / n31, 0.55)
							continue
						end
					end

					local function fn24(arg5, arg6)
						local v51 = AuthUI
						v51.accepted = true
						task.wait(0.05)

						if fn19() then
							local v52 = v51
							fn16()

							task.wait(0.05)

							while true do
								if AuthUI.onLicenseKeyAccepted then
									task.spawn(AuthUI.onLicenseKeyAccepted, arg5, arg6)
								end

								if not v52 then
									continue
								end
								break
							end

							return
						end
					end

					local function fn25()
						CanvasGroup3.Visible = true
						TweenService:Create(CanvasGroup2, v49, { GroupTransparency = 1 }):Play()
						TweenService:Create(CanvasGroup, tweenInfo4, { Size = UDim2.fromOffset(n13 + 16, n14 + 16) })
							:Play()
						task.wait(0.05)

						if fn19() then
							CanvasGroup2.Visible = false
							task.wait(0.05)
							if not fn19() then
								return
							end

							TweenService:Create(CanvasGroup3, tweenInfo2, { GroupTransparency = 0 }):Play()
							return
						end
					end

					local function fn26(arg5, arg6, arg7)
						local v51 = arg5
						local v52 = arg7
						local v53 = arg6

						if fn19() then
							local kind = type(v53)

							if kind == "table" and v53.shouldForgetSavedKey == true and fn14() == v52 then
								local v55 = AuthUI

								v55.deleteSavedLicenseKey()
							end

							CanvasGroup2.Visible = true
							TweenService:Create(CanvasGroup3, v49, { GroupTransparency = 1 }):Play()
							TweenService
								:Create(CanvasGroup, tweenInfo4, { Size = UDim2.fromOffset(n11 + 16, n12 + 16) })
								:Play()
							task.wait(0.05)

							if not fn19() then
								return
							end

							CanvasGroup3.Visible = false
							TweenService:Create(CanvasGroup2, tweenInfo2, { GroupTransparency = 0 }):Play()

							fn18(v51)
							return
						end
					end

					local function fn27(arg5, arg6)
						if type(arg5) == "table" and type(arg5.message) == "string" and arg5.message ~= "" then
							return arg5.message
						end

						return arg6
					end

					local function fn28(arg5)
						local flag3 = false
						local v51 = nil
						local v52 = nil
						local v53 = nil

						local thread = task.spawn(function()
							local flag4 = false

							while not flag4 do
								local ok, result, result2 = pcall(AuthUI.validateLicenseKey, arg5)
								v51 = ok
								v52 = result
								v53 = result2
								flag3 = true
								flag4 = true
							end
						end)

						local now = os.clock()
						local num = tonumber(AuthUI.savedKeyCheckTimeoutSeconds)
						local v54, v55, clamp, n31

						if num then
							v54 = thread
							v55 = now
							local v56 = num
							clamp = math.clamp
							n31 = v56
						else
							v54 = thread
							v55 = now
							clamp = math.clamp
							n31 = 15
						end

						local v56 = clamp(n31, 1, 60)
						local exitTo2 = nil
						local exitTo

						while true do
							local flag4 = not flag3
							local flag5

							if flag4 then
								exitTo = nil

								while true do
									flag5 = fn19() and os.clock() - v55 < v56

									if flag5 then
										exitTo = 1
										break
									elseif not flag3 then
										pcall(task.cancel, v54)

										if not v55 then
											continue
										end

										exitTo = 2
										break
									end

									break
								end

								if exitTo == 1 then
									task.wait(0.05)
								else
									exitTo2 = 3
									break
								end
							else
								flag5 = flag4 and os.clock() - v55 < v56

								if flag5 then
									task.wait(0.05)
									continue
								elseif not flag3 then
									pcall(task.cancel, v54)

									if v55 then
										exitTo2 = 2
										break
									else
										exitTo = nil

										while true do
											flag5 = fn19() and os.clock() - v55 < v56

											if flag5 then
												exitTo = 1
												break
											elseif not flag3 then
												pcall(task.cancel, v54)

												if not v55 then
													continue
												end

												exitTo = 2
												break
											end

											break
										end

										if exitTo == 1 then
											task.wait(0.05)
											continue
										end
									end
								else
									exitTo2 = 1
									break
								end

								break
							end
						end

						if exitTo2 == 1 then
							return v51, v52 == true, v53
						end

						if exitTo2 ~= 2 then
							if exitTo2 == 3 then
								if exitTo ~= 2 then
									return v51, v52 == true, v53
								end
							elseif exitTo ~= 2 then
								return v51, v52 == true, v53
							end
						end

						return false,
							false,
							{ message = "Key check timed out, try again", shouldForgetSavedKey = false }
					end

					local function fn29()
						if flag then
							return
						end

						if fn19() then
							local v51 = fn11(TextBox.Text)
							if v51 == "" then
								return fn18("Enter your key first")
							end
							local v52 = v51

							if type(AuthUI.validateLicenseKey) ~= "function" then
								return fn18("No verifier attached")
							end
							local v53 = TextLabel
							flag = true
							v53.Text = "Checking..."
							fn15(TextButton, { BackgroundColor3 = v18 })
							local v54, v55, v56 = fn28(v52)

							if not fn19() then
								return
							end

							local v57 = v55
							local v58 = v56
							flag = false

							if v54 then
								if v57 then
									local v59 = v58
									local v60 = TextLabel
									flag = true
									v60.Text = "Verified"
									TextBox:ReleaseFocus()
									fn15(TextButton, { BackgroundColor3 = v19 })
									local v61 = v59
									fn15(TextLabel, { TextColor3 = v22 })
									fn17(v15, 0)
									fn13(v52)
									task.wait(0.05)

									if not fn19() then
										return
									end

									fn25()
									fn23(0)
									fn24(v52, v61)
									return
								end

								TextLabel.Text = AuthUI.submitButtonText
								fn15(TextButton, { BackgroundColor3 = v16 })

								if type(v58) == "table" and v58.shouldForgetSavedKey == true and fn14() == v52 then
									AuthUI.deleteSavedLicenseKey()
								end

								return fn18(fn27(v58, "Key not valid, check it and retry"))
							end

							TextLabel.Text = AuthUI.submitButtonText
							fn15(TextButton, { BackgroundColor3 = v16 })
							local v59 = table.pack(fn18(fn27(v58, "Check failed, try again")))

							return table.unpack(v59, 1, v59.n)
						end
					end

					local function fn30(arg5)
						local v51 = arg5
						if type(AuthUI.validateLicenseKey) ~= "function" then
							return fn26("No verifier attached")
						end
						local n33 = #AuthUI.loadingStageMessages + 1
						local v52 = fn21
						local v53, n34, v54, v55, v56

						if v32 then
							v53 = n33
							v52("Checking configured key")

							fn22(0, 1 / v53, 0.5)
							if not fn19() then
								return
							end
							v54, v55, v56 = fn28(v51)
							if not fn19() then
								return
							end
						else
							v53 = n33
							v52(AuthUI.savedKeyCheckMessage)

							fn22(0, 1 / v53, 0.5)
							if not fn19() then
								return
							end
							v54, v55, v56 = fn28(v51)
							if not fn19() then
								return
							end
						end

						local v57 = v55
						local v58 = v56

						if v54 then
							if v57 then
								if v32 then
									if type(v58) ~= "table" then
										return fn26("Configured key is not valid")
									end
									local flag3 = v58.valid ~= true

									if flag3 then
										return fn26("Configured key is not valid")
									end
									fn13(v51)
								end

								fn23(1 / v53)
								fn24(v51, v58)
								return
							end

							local v59 = v58
							local v60 = fn26
							local v61 = fn27
							local v62, configuredKeyNotValid, v63, v64

							if v32 then
								local v65 = v59
								local v66 = v61
								v62 = v60
								configuredKeyNotValid = v66(v65, "Configured key not valid")
								v63 = v65
								v64 = v51
							else
								v62 = v60
								configuredKeyNotValid = v61(v59, "Saved key no longer valid")
								v63 = v59
								v64 = v51
							end

							local v65 = table.pack(v62(configuredKeyNotValid, v63, v64))
							return table.unpack(v65, 1, v65.n)
						end

						local v59 = v58
						local v60 = fn26
						local v61 = fn27
						if v32 then
							return v60(v61(v59, "Configured key check failed"))
						end
						return v60(v61(v59, "Saved key check failed"))
					end

					TextBox:GetPropertyChangedSignal("Text"):Connect(function()
						local v51 = utf8.len(TextBox.Text)

						if v51 and v51 > AuthUI.maximumKeyLength then
							TextBox.Text =
								TextBox.Text:sub(1, utf8.offset(TextBox.Text, AuthUI.maximumKeyLength + 1) - 1)
							return
						end

						fn20()
					end)

					TextBox.Focused:Connect(function()
						local n31 = 1
						local flag3 = false

						while true do
							if flag3 then
								fn17(v13, 0)
								n31 = 2
								flag3 = false
								continue
							end

							if n31 <= 1 then
								if Err.Text == "" then
									n31 = 0
									flag3 = true
								else
									n31 = 2
									flag3 = false
									continue
								end

								continue
							end

							break
						end
					end)

					v44 = fn30

					TextBox.FocusLost:Connect(function(enterPressed)
						if Err.Text == "" then
							fn17(fn4(255, 255, 255), 0.65)
						end

						if enterPressed then
							fn29()
						end
					end)

					TextButton.MouseEnter:Connect(function()
						local n32 = 0
						local flag3 = true

						while true do
							if flag3 then
								if flag then
									n32 = 2
									flag3 = false
								else
									n32 = 1
									flag3 = false
								end

								continue
							end

							if n32 <= 1 then
								fn15(TextButton, { BackgroundColor3 = v17 })
								n32 = 2
								flag3 = false
								continue
							end

							break
						end
					end)

					TextButton.MouseLeave:Connect(function()
						local n32 = 1
						local flag3 = false

						while not flag3 do
							if n32 <= 1 then
								if flag then
									n32 = 0
									flag3 = true
								else
									n32 = 2
									flag3 = false
								end

								continue
							else
								fn15(TextButton, { BackgroundColor3 = v16 })
								n32 = 0
							end

							flag3 = true
						end
					end)

					local mouseButton1Down = TextButton.MouseButton1Down
					local v51 = mouseButton1Down
					local connect = mouseButton1Down.Connect

					local function fn31()
						local v52 = flag

						if not v52 then
							fn15(TextButton, { BackgroundColor3 = v18 })
						end
					end

					connect(v51, fn31)
					TextButton.MouseButton1Click:Connect(fn29)
					local mouseEnter = TextButton2.MouseEnter
					local v52 = mouseEnter
					local connect2 = mouseEnter.Connect

					local function fn32()
						local v54 = nil
						local v55 = nil
						local tbl4 = nil
						local n33 = 3

						while not (n33 <= 2) do
							v54 = fn15
							v55 = TextButton2
							tbl4 = {}

							n33 = 2
						end

						tbl4.BackgroundColor3 = v17
						v54(v55, tbl4)
					end

					connect2(v52, fn32)
				end

				TextButton2.MouseLeave:Connect(function()
					local flag3 = true

					while flag3 do
						fn15(TextButton2, { BackgroundColor3 = v16 })
						flag3 = false
					end
				end)

				do
					local mouseButton1Down = TextButton2.MouseButton1Down

					mouseButton1Down:Connect(function()
						fn15(TextButton2, { BackgroundColor3 = v18 })
					end)

					TextButton2.MouseButton1Click:Connect(function()
						local v46 = fn12(AuthUI.getKeyUrl)
						local v47 = Err
						local v48, v49, str2, str3

						if v46 then
							v48 = v46
							v49 = v47
							str2 = "Text"
							str3 = "Get Key link copied"
						else
							v48 = v46
							v49 = v47
							str2 = "Text"
							str3 = v48
						end

						v49[str2] = str3 or AuthUI.getKeyUrl
						local v50 = Err
						local str4, v51

						if v48 then
							v48 = v15
							str4 = "TextColor3"
							v51 = v50
						else
							v51 = v50
							str4 = "TextColor3"
						end

						v48 = v48 or v11

						while true do
							v51[str4] = v48
							text = TextBox.Text
							fn15(TextButton2, { BackgroundColor3 = v17 })

							if type(fn15) ~= "boolean" then
								break
							else
								v48 = v11
							end
						end
					end)

					local n30 = 10
					local text2 = "Click the cross again to close"
					local flag3 = false
					local flag4 = false

					local function fn19()
						local v47 = flag4 and v14

						if not v47 then
							v47 = flag3 and v10
						end

						v47 = v47 or v12
						local v48 = ipairs
						local v49 = tbl2

						for _, v50 in v48(v49) do
							fn15(v50, { BackgroundColor3 = v47 })
						end
					end

					local mouseEnter = v36.MouseEnter

					local connect = mouseEnter.Connect

					local function fn20()
						local n31 = 1

						while n31 <= 1 do
							flag3 = true
							fn19()
							n31 = 2
						end
					end

					connect(mouseEnter, fn20)

					v36.MouseLeave:Connect(function()
						local flag5 = false

						while not flag5 do
							flag3 = false
							fn19()
							flag5 = true
						end
					end)

					local mouseButton1Click = v36.MouseButton1Click
					local v50 = mouseButton1Click
					local connect2 = mouseButton1Click.Connect

					local function fn21()
						if flag4 then
							return fn16()
						end

						flag4 = true
						local v51 = Err
						local v52 = v11
						local text3 = TextBox.Text
						Err.Text = text2
						v51.TextColor3 = v52
						text = text3
						fn19()

						task.delay(n30, function()
							if flag2 then
								return
							end
							flag4 = false

							if Err.Text == text2 then
								Err.Text = ""
							end

							fn19()
						end)
					end

					connect2(v50, fn21)
				end

				if v31 then
					fn18("Configured key must be a string")
				else
					if v30 then
						task.spawn(v44, v30)
					else
						local kind = type(v27)

						if kind == "string" and v27 ~= "" then
							fn18(v27)
						end
					end
				end

				return ScreenGui, TextBox
			end

			return AuthUI
		end

		local HttpService = game:GetService("HttpService")

		local flag = type(getgenv) == "function"
		local v4, genv

		if flag then
			v4 = createKeyInterface
			genv = getgenv()
		else
			v4 = createKeyInterface
			genv = flag
		end

		local v5 = genv or _G
		local request_ = request or http_request

		if not request_ then
			request_ = syn and syn.request
		end

		local nightHubBossAuth

		nightHubBossAuth = {
			ticket = nil,
			sk = nil,
			Set = function(ticket, sk)
				if type(ticket) == "string" and type(sk) == "string" and #ticket > 0 and #sk > 0 then
					local v6 = nightHubBossAuth
					nightHubBossAuth.ticket = ticket
					v6.sk = sk
				end
			end,
		}

		local function ready()
			local flag2 = type(nightHubBossAuth.ticket) == "string"
			return flag2 and type(nightHubBossAuth.sk) == "string"
		end

		nightHubBossAuth.Ready = ready

		local function headers(arg2, arg3)
			local v7 = arg2
			local v8 = arg3
			local hmac_ = crypt and crypt.hmac or hmac
			local v9 = nightHubBossAuth

			if not v9.Ready() then
				return {}
			end

			if type(hmac_) ~= "function" then
				return {}
			end
			local str = tostring(os.time())

			local str2 = game:GetService("HttpService"):GenerateGUID(false):gsub("%-", ""):lower()

			local ok, result = pcall(hmac_, nightHubBossAuth.sk, table.concat({ str, str2, v7, v8 }, "|"), "sha256")

			if not ok then
				return {}
			end

			local v18 = str2
			local v19 = result
			if type(v19) ~= "string" then
				return {}
			end
			local tbl = { ["X-Ticket"] = nightHubBossAuth.ticket, ["X-Ts"] = str, ["X-Nonce"] = v18 }

			tbl["X-Sig"] = v19
			return tbl
		end

		nightHubBossAuth.Headers = headers
		v5.NightHubBossAuth = nightHubBossAuth

		local function fn4(arg2)
			local fn5 = nil
			local n12 = 2
			local flag2 = false

			while true do
				if not flag2 then
					if n12 <= 2 then
						if type(arg2) ~= "function" then
							n12 = 3
							flag2 = false
						else
							n12 = 0
							flag2 = true
						end

						continue
					end

					break
				end

				if not (n12 <= 0) then
					return fn5
				end

				fn5 = function(arg3)
					local state = 1
					local v7, flag3, v8, str, v9, v10, v11

					while true do
						if state == 1 then
							v7 = arg3
							state = 2
						elseif state == 2 then
							local flag4 = type(v7) == "table"

							if flag4 then
								state = 3
							else
								flag3 = flag4
								state = 4
							end
						elseif state == 3 then
							flag3 = type(v7.Url) == "string"
							state = 4
						elseif state == 4 then
							state = 5
						elseif state == 5 then
							if flag3 then
								state = 6
							else
								state = 7
							end
						elseif state == 6 then
							flag3 = v7.Url:find("/boss")
							state = 7
						elseif state == 7 then
							state = 8
						elseif state == 8 then
							if flag3 then
								state = 9
							else
								state = 10
							end
						elseif state == 9 then
							flag3 = nightHubBossAuth.Ready()
							state = 10
						elseif state == 10 then
							state = 11
						elseif state == 11 then
							if flag3 then
								state = 12
							else
								state = 25
							end
						elseif state == 12 then
							local match = v7.Url:match("^https?://[^/]+(/[^?]*)")

							if match then
								flag3 = match
								state = 13
							else
								state = 24
							end
						elseif state == 13 then
							state = 14
						elseif state == 14 then
							local headers2 = nightHubBossAuth.Headers
							local method = v7.Method

							if method then
								v8 = headers2
								str = method
								state = 15
							else
								v8 = headers2
								state = 22
							end
						elseif state == 15 then
							state = 16
						elseif state == 16 then
							local v12 = v8(str, flag3)
							local kind = type(v7.Headers)

							if kind ~= "table" then
								flag3 = v12
								v8 = kind
								state = 17
							else
								flag3 = v12
								v8 = kind
								state = 18
							end
						elseif state == 17 then
							v7.Headers = {}
							state = 18
						elseif state == 18 then
							state = 19
						elseif state == 19 then
							local v12, v13, v14 = pairs(flag3)
							v9 = __geniter_packed(v12, v13, v14)
							local v15 = table.pack(v9())

							if v15[1] then
								v10 = (v15[2])[1]
								v11 = (v15[2])[2]
								state = 20
							else
								state = 21
							end
						elseif state == 20 then
							v7.Headers[v10] = v11
							local v12 = table.pack(v9())

							if v12[1] then
								v10 = (v12[2])[1]
								v11 = (v12[2])[2]
								state = 20
							else
								state = 21
							end
						elseif state == 21 then
							local flag4 = not not v8

							if not v8 then
								if not flag4 then
									state = 22
									continue
								end

								if flag4 <= 7 then
									if flag4 <= 3 then
										if flag4 <= 1 then
											if flag4 <= 0 then
												return arg2(v7)
											else
												state = 6
												continue
											end
										elseif flag4 <= 2 then
											state = 16
											continue
										else
											state = 5
											continue
										end
									elseif flag4 <= 5 then
										if not (flag4 <= 4) then
											state = 24
											continue
										end

										state = 8
										continue
									elseif flag4 <= 6 then
										state = 3
										continue
									else
										state = 2
										continue
									end
								elseif flag4 <= 11 then
									if flag4 <= 9 then
										if not (flag4 <= 8) then
											state = 11
											continue
										end

										state = 17
										continue
									elseif flag4 <= 10 then
										state = 12
										continue
									else
										state = 23
										continue
									end
								elseif flag4 <= 13 then
									if not (flag4 <= 12) then
										state = 19
										continue
									end

									state = 9
									continue
								elseif not (flag4 <= 14) then
									state = 14
									continue
								end
							end

							state = 25
						elseif state == 22 then
							state = 23
						elseif state == 23 then
							str = "GET"
							state = 15
						elseif state == 24 then
							flag3 = "/boss"
							state = 13
						elseif state == 25 then
							return arg2(v7)
						end
					end
				end

				n12 = 1
				flag2 = true
				continue
			end

			return arg2
		end

		local function fn5()
			local v7 = rawget
			local v8 = v5

			local v9 = v7(v8, "request")
			local v10

			if type(v9) == "function" then
				v10 = v9
			else
				v10 = request
			end

			if type(v10) == "function" then
				v5.request = fn4(v10)
			end

			local value = rawget(v5, "http_request")
			local v11

			if type(value) == "function" then
				v11 = value
			else
				v11 = http_request
			end

			if type(v11) == "function" then
				v5.http_request = fn4(v11)
			end

			if type(syn) == "table" and type(syn.request) == "function" then
				syn.request = fn4(syn.request)
			end
		end

		pcall(fn5)

		local v7 = fn4(request_)
		local v8 = crypt
		local hash

		if v8 then
			hash = crypt.hash
		else
			hash = v8
		end

		local hmac_ = crypt and crypt.hmac
		local str = "https://103.69.96.168"
		local AuthInterface = v4(222711456)

		local nightHubAuthRewrite = { Valid = false, Details = nil, Finished = false }

		local function fn6(arg2, arg3, arg4)
			return false, { valid = false, code = arg2, message = arg3, shouldForgetSavedKey = arg4 == true }
		end

		local function fn7(arg2, arg3)
			local flag2 = type(arg2) == "string" and #arg2 == arg3
			return flag2 and not arg2:find("[^a-f0-9]")
		end

		local function fn8(arg2)
			local v11 = type

			local flag3 = v11(arg2) == "number" and arg2 == arg2
			flag3 = flag3 and arg2 > 0
			flag3 = flag3 and arg2 < math.huge
			return flag3 and arg2 % 1 == 0
		end

		local function fn9(arg2, arg3)
			if type(arg2) ~= "table" then
				return nil
			end
			local str2 = arg3:lower()
			local v11, v12, v13 = pairs(arg2)
			local v14 = __geniter_packed(v11, v12, v13)
			local v15 = table.pack(v14())

			if v15[1] then
				local v16 = (v15[2])[1]
				local v17 = (v15[2])[2]

				while true do
					if type(v16) == "string" and v16:lower() == str2 and type(v17) == "string" then
						return v17
					end

					local v18 = table.pack(v14())

					if v18[1] then
						v16 = (v18[2])[1]
						v17 = (v18[2])[2]
						continue
					end

					break
				end
			end
		end

		local function postAuthRequest(arg2, arg3)
			local v12 = pcall
			local v13 = v7

			local v14, v15 = v12(v13, {
				Url = str .. "/auth",
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json", Accept = "application/json, text/plain" },
				Body = HttpService:JSONEncode(arg2),
				Timeout = 15,
			})

			if not v14 then
				return nil, "Cannot reach the license server"
			end

			local v16 = v15
			if type(v16) ~= "table" then
				return nil, "Cannot reach the license server"
			end

			if type(v16.Body) ~= "string" then
				return nil, "Invalid response from the license server"
			end

			if #v16.Body < 1 then
				return nil, "Invalid response from the license server"
			end
			local n16 = #v16.Body
			local v17

			if arg3 then
				v17 = n16
			else
				v17 = n16
				arg3 = 8192
			end

			if v17 > arg3 then
				return nil, "Invalid response from the license server"
			end
			return v16
		end

		local function validateLicenseKey(arg2)
			local v13 = arg2

			if type(v13) ~= "string" then
				return fn6("INVALID_KEY_FORMAT", "Enter a valid Night Hub key")
			end
			local flag2 = #v13 == 32

			local match = flag2 and v13:match("^[A-Za-z0-9]+$")

			if not match then
				match = #v13 == 44 and v13:match("^NightHubPro%-[A-Za-z0-9]+$")
			end

			if not match then
				match = #v13 == 21 and v13:match("^NightHub_[A-Za-z0-9]+$")
			end

			if not match then
				return fn6("INVALID_KEY_FORMAT", "Enter a valid Night Hub key")
			end

			local kind = type(v7)

			if kind ~= "function" then
				local v16 = fn6

				return v16("HTTP_UNAVAILABLE", "HTTP request is unavailable")
			end

			if type(gethwid) ~= "function" then
				return fn6("HWID_UNAVAILABLE", "Cannot read this device's hardware identifier")
			end

			if type(hash) ~= "function" then
				return fn6("CRYPTO_UNAVAILABLE", "SHA-256 or HMAC is unavailable")
			end

			if type(hmac_) ~= "function" then
				return fn6("CRYPTO_UNAVAILABLE", "SHA-256 or HMAC is unavailable")
			end
			local ok, result = pcall(gethwid)

			local flag3 = not ok
			local v16, flag4

			if ok then
				v16 = result
				flag4 = type(v16) ~= "string"
			else
				flag4 = flag3
				v16 = result
			end

			if flag4 or #v16 < 1 or #v16 > 256 then
				return fn6("HWID_UNAVAILABLE", "Cannot read this device's hardware identifier")
			end

			if v16:find("%c") then
				return fn6("HWID_UNAVAILABLE", "Cannot read this device's hardware identifier")
			end
			local str2 = HttpService:GenerateGUID(false):gsub("%-", ""):lower()

			local v17, v18 =
				postAuthRequest({ step = "init", licenseKey = v13, hardwareIdentifier = v16, clientNonce = str2 }, 8192)

			if not v17 then
				return fn6("VALIDATION_UNAVAILABLE", v18)
			end

			local v19 = str2
			local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, v17.Body)

			if ok2 then
				local v20 = result2
				if type(v20) ~= "table" then
					return fn6("INVALID_SERVER_RESPONSE", "Invalid response from the license server")
				end

				if v20.valid == false then
					local flag5 = type(v20.message) == "string"

					local message = flag5 and v20.message or "Key rejected"
					local v22 = fn6
					local flag6 = type(v20.code) == "string"
					local v23, str3

					if flag6 then
						v23 = v22
						local code = v20.code

						str3 = code
					else
						str3 = flag6
						v23 = v22
					end

					str3 = str3 or "KEY_REJECTED"
					local v24 = table.pack(v23(str3, message, v20.shouldForgetSavedKey))
					return table.unpack(v24, 1, v24.n)
				end

				local flag5 = v20.valid ~= true or not fn7(v20.sessionIdentifier, 32)

				if not flag5 then
					flag5 = not fn7(v20.accessToken, 64)
				end

				flag5 = flag5 or not fn7(v20.challenge, 64)

				if not flag5 then
					local clientNonce = v20.clientNonce

					flag5 = clientNonce ~= v19
				end

				flag5 = flag5
					or not fn8(v20.sessionExpiresAt)
					or not fn8(v20.serverTime)
					or v20.sessionExpiresAt <= v20.serverTime

				if not flag5 then
					flag5 = v20.sessionExpiresAt - v20.serverTime > 120
				end

				if flag5 then
					return fn6("INVALID_SERVER_RESPONSE", "Invalid response from the license server")
				end

				if v20.version ~= "Free" and v20.version ~= "NightHub" and v20.version ~= "Noctelis" then
					local v23 = fn6

					return v23("INVALID_SERVER_RESPONSE", "Invalid response from the license server")
				end

				if
					v20.subscriptionTier ~= "Free"
					and v20.subscriptionTier ~= "Pro"
					and v20.subscriptionTier ~= "Tester"
				then
					return fn6("INVALID_SERVER_RESPONSE", "Invalid response from the license server")
				end

				local expiresAt = v20.expiresAt

				local flag6 = expiresAt ~= nil
				local v24, flag7

				if flag6 then
					local v25 = fn8(v20.expiresAt)
					local flag8 = not v25

					if v25 then
						local expiresAt2 = v20.expiresAt

						local serverTime = v20.serverTime

						flag7 = expiresAt2 <= serverTime
					else
						flag7 = flag8
					end
				else
					flag7 = flag6
				end

				if flag7 then
					return fn6("KEY_EXPIRED", "This key has expired", true)
				end

				local v26, v27 = postAuthRequest({
					step = "start",
					sessionIdentifier = v20.sessionIdentifier,
					accessToken = v20.accessToken,
					challenge = v20.challenge,
					clientNonce = v19,
					hardwareIdentifier = v16,
				}, 8388608)

				if not v26 then
					return fn6("VALIDATION_UNAVAILABLE", v27)
				end

				local v28 = v26

				if v28.StatusCode == 200 then
					local v29 = pcall
					local v30 = hash
					local body = v28.Body

					local v32, v33 = v29(v30, body, "sha256")
					local flag8 = not v32
					local v34, flag9

					if v32 then
						v34 = v33
						flag9 = not fn7(v34, 64)
					else
						flag9 = flag8
						v34 = v33
					end

					if flag9 then
						return fn6("CRYPTO_UNAVAILABLE", "Payload integrity check failed")
					end
					local v35 = fn9

					local v37 = v35(v28.Headers, "x-night-hub-session")

					local v43 = v37
					local v44 = fn9(v28.Headers, "x-night-hub-digest")
					local v45 = fn9(v28.Headers, "x-night-hub-watermark")
					local v46 = fn9(v28.Headers, "x-night-hub-proof")
					local v47 = fn7(v43, 32)
					local flag10 = not v47
					local v48, v49, v50, flag11

					if v47 then
						v48 = v46
						v49 = v45
						v50 = v44
						local flag12 = not fn7(v49, 32)

						flag11 = flag12
					else
						flag11 = flag10
						v48 = v46
						v49 = v45
						v50 = v44
					end

					if not flag11 then
						flag11 = v50 ~= v34
					end

					if flag11 or type(v48) ~= "string" then
						return fn6("INVALID_SERVER_RESPONSE", "Protected authorization signature is invalid")
					end
					local ok3, result3 = pcall(hmac_, v20.challenge, table.concat({ v43, v34, v49 }, ":"), "sha256")
					local flag12 = not ok3
					local flag13

					if ok3 then
						flag13 = v48 ~= result3
					else
						flag13 = flag12
					end

					if flag13 then
						local v51 = fn6

						return v51("INVALID_SERVER_RESPONSE", "Protected authorization signature is invalid")
					end

					nightHubBossAuth.Set(v20.bossTicket, v20.bossSigningKey)
					local tbl = { valid = true }

					local flag14 = v20.version == "Noctelis"
					local str3, v52, flag15, str4

					if flag14 then
						str3 = "version"
						v52 = tbl
						flag15 = true
						str4 = "NightHub"
					else
						str4 = flag14
						str3 = "version"
						v52 = tbl
						flag15 = true
					end

					v52[str3] = str4 or v20.version
					v52.subscriptionTier = v20.subscriptionTier
					v52.expiresAt = v20.expiresAt

					v52.serverTime = v20.serverTime
					return flag15, v52
				end

				local v29 = table.pack(fn6("AUTH_START_FAILED", "Protected authorization failed"))

				return table.unpack(v29, 1, v29.n)
			end

			return fn6("INVALID_SERVER_RESPONSE", "Invalid response from the license server")
		end

		nightHubAuthRewrite.Stop = function()
			local flag2 = false

			while not flag2 do
				AuthInterface.destroyInterface()
				flag2 = true
			end
		end

		AuthInterface.validateLicenseKey = validateLicenseKey

		AuthInterface.onLicenseKeyAccepted = function(arg2, details)
			if nightHubAuthRewrite.Valid then
				return
			end
			nightHubAuthRewrite.Valid = true
			nightHubAuthRewrite.Details = details
			nightHubAuthRewrite.Finished = true
		end

		AuthInterface.onInterfaceClosed = function()
			local flag2 = false

			while not flag2 do
				nightHubAuthRewrite.Finished = true
				flag2 = true
			end
		end

		v5.NightHubAuthRewrite = nightHubAuthRewrite
		local value = rawget(v5, "Key")
		local showInterface = AuthInterface.showInterface
		local flag2 = type(value) == "string"
		local v13, v14

		if flag2 then
			v13 = value
			v14 = showInterface
		else
			v13 = flag2
			v14 = showInterface
		end

		v14(v13 or nil)

		return 261764609, nightHubAuthRewrite
	end

	local v4, v5 = runAuthSystem(n + 3382471732)
	if type(v5) ~= "table" then
		return
	end

	while not v5.Finished do
		task.wait(0.05)
	end

	if not v5.Valid then
		return
	end

	print("Auth Success! Waiting load script...")
	print("[Authenticate]", "Whitelisted!")

	pcall(function()
		local flag = false

		while not flag do
			game:GetService("StarterGui"):SetCore(
				"SendNotification",
				{ Title = "Night Hub", Text = "Auth Success! Waiting load script...", Duration = 5 }
			)
			flag = true
		end
	end)

	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Workspace = game:GetService("Workspace")
	local HttpService = game:GetService("HttpService")
	game:GetService("TweenService")
	local RunService = game:GetService("RunService")
	local Lighting = game:GetService("Lighting")
	local TeleportService = game:GetService("TeleportService")

	local tbl = {
		Running = true,
		Version = "v1.3",
		ReportEvery = 30,
		ProofTime = 35,
		JoinedTime = 7200,
		Castle = Vector3.new(-5541, 314, -2961),
		FullMoon = "9709149431",
		NearMoon = "9709149052",
		Base = "https://nighthub.site",
		UiUrl = "https://nighthub.site/windui.lua",
		KeyFile = "NightHub/tester-key.txt",
		ConfigFolder = "Night Hub Hop Rewrite",
		BlacklistFile = "BlacklistJobId.json",
		BlacklistLimit = 200,
		NotifyIcon = "rbxassetid://81832031961382",
		AttackRange = 120,
		TweenSpeed = 300,
		BoatSpeed = 350,
		BoatRange = 2000,
		InstantRange = 50,
		SnapRange = 50,
		EntranceRange = 3000,
		MasteryNeeded = 350,
		SeaIndex = { Sea1 = 1, Sea2 = 2, Sea3 = 3 },
		Bosses = {
			"Cake Prince",
			"rip_indra",
			"rip_indra True Form",
			"Dough King",
			"Cursed Captain",
			"Soul Reaper",
			"Darkbeard",
			"Tyrant of the Skies",
			"Deandre",
			"Urban",
			"Diablo",
		},
		SelectableBosses = {
			"rip_indra",
			"Dough King",
			"Tyrant of the Skies",
			"Darkbeard",
			"Cursed Captain",
			"Soul Reaper",
			"Cake Prince",
			"Elite",
		},
	}

	tbl.BossGroups = {
		rip_indra = { "rip_indra", "rip_indra True Form" },
		Elite = { "Urban", "Deandre", "Diablo" },
	}

	tbl.BossApi = {
		rip_indra = "rip_indra",
		["Cursed Captain"] = "Cursed Captain",
		["Tyrant of the Skies"] = "Tyrant",
		["Dough King"] = "Dough King",
		["Soul Reaper"] = "Soul Reaper",
		["Cake Prince"] = "Cake Prince",
		Darkbeard = "Darkbeard",
		Elite = "Elite Hunter",
		Sword = "Legendary Sword",
	}

	tbl.IslandApi = {
		MysticIsland = "Mirage Island",
		KitsuneIsland = "Kitsune Island",
		PrehistoricIsland = "Prehistoric",
	}

	tbl.FinderQuery = {
		Fruit = { "Fruit" },
		Berry = { "Berr" },
		["Legendary Sword"] = { "Legendary Sword", "Shizu", "Saishi", "Oroshi" },
	}

	local realNames = { Shizu = "Shisui", Saishi = "Saddi", Oroshi = "Wando" }
	realNames.Berries = "Berry"
	tbl.RealNames = realNames
	tbl.LegendaryItems = { "God's Chalice", "Fist Of Darkness", "Hellfire Torch" }
	tbl.TripleKatana = { "Shizu", "Oroshi", "Saishi" }
	tbl.ToolTypes = { "Melee", "Sword", "Blox Fruit", "Gun" }
	local tbl2 = { Title = "Teleport To Travel Dressrosa", Desc = "Teleport to sea 2" }
	local v6 = bit32.bor(0, v4)
	local travels = {}
	tbl2.Remote = "TravelDressrosa"
	travels[1] = { Title = "Teleport To Travel Main", Desc = "Teleport to sea 1", Remote = "TravelMain" }
	travels[2] = tbl2
	travels[3] = { Title = "Teleport To Travel Zou", Desc = "Teleport to sea 3", Remote = "TravelZou" }
	tbl.Travels = travels
	local tbl3 = {}
	local v7 = bit32.bxor(7, v6)
	tbl3.Title = "Dough King"
	tbl3.Api = "Dough King"
	tbl3.Icon = "crown"
	local tbl4 = { Title = "Cake Prince" }
	local v8 = bit32.bor(v6, 2141604047)
	tbl4.Api = "Cake Prince"
	tbl4.Icon = "cake"
	local tbl5 = {}
	local v9 = tbl4
	local v10 = bit32.bxor(v2, v7)
	tbl5.Title = "Tyrant of the Skies"
	tbl5.Api = "Tyrant"
	tbl5.Icon = "cloud-lightning"
	local tbl6 = { Title = "Cursed Captain" }
	local v11 = bit32.band(v8, 262774338)
	tbl6.Api = "Cursed Captain"
	tbl6.Icon = "anchor"

	local tbl7 = { Title = "Prehistoric Island", Api = "Prehistoric" }
	local v13 = table.pack(bit32.band(v10 // 3, 4294967295))
	local v14 = table.pack(bit32.band(v11, 4294967295))
	local v15 = table.pack(bit32.band(v13[1], 65535))
	local v16 = table.pack(bit32.rshift(v13[1], 16))
	local v17 = table.pack(bit32.band(v14[1], 65535))
	local v18 = bit32.band(
		v15[1] * v17[1] + bit32.lshift(bit32.band(v15[1] * bit32.rshift(v14[1], 16) + v16[1] * v17[1], 65535), 16),
		4294967295
	)
	tbl7.Icon = "mountain"
	local tbl8 = { Title = "Fruit", Api = "Fruit" }
	local v19 = bit32.band(v11, v4)
	tbl8.Icon = "apple"

	tbl.HopTabs = {
		tbl3,
		{ Title = "Rip Indra", Api = "rip_indra", Icon = "zap" },
		v9,
		{ Title = "Soul Reaper", Api = "Soul Reaper", Icon = "skull" },
		tbl5,
		{ Title = "Elite", Api = "Elite Hunter", Icon = "target" },
		{ Title = "Darkbeard", Api = "Darkbeard", Icon = "ghost" },
		tbl6,
		{ Title = "Sword Legend", Api = "Legendary Sword", Icon = "sword" },
		{ Title = "Haki Legendary", Api = "Legendary Haki", Icon = "sparkles" },
		{ Title = "Castle Raid (Pirate Raid)", Api = "Pirate Raid", Icon = "castle" },
		{ Title = "Full Moon", Api = "Full Moon", Icon = "moon" },
		{ Title = "Near Moon", Api = "Near Full Moon", Icon = "moon-star" },
		{ Title = "Mirage Island", Api = "Mirage Island", Icon = "eye" },
		{ Title = "Kitsune Island", Api = "Kitsune Island", Icon = "flame" },
		tbl7,
		tbl8,
		{ Title = "Berry", Api = "Berry", Icon = "cherry" },
	}

	local n4 = v19 + v4

	tbl.Entrances = {
		{
			["Sky Arena 1"] = Vector3.new(-4654, 872, -1759),
			["Sky Arena 2"] = Vector3.new(-7894, 5547, -380),
			["UnderWater City 1"] = Vector3.new(3876, 35, -1939),
			["UnderWater City 2"] = Vector3.new(61163, 11, 1819),
		},
		{
			Mansion = Vector3.new(-288, 305, 613),
			["Swan Room"] = Vector3.new(2284, 15, 897),
			["Out Ship"] = Vector3.new(-6518, 83, -145),
			["In Ship"] = Vector3.new(923, 125, 32883),
		},
		{
			Mansion = Vector3.new(-12550, 337, -7476),
			["Castle On The Sea"] = Vector3.new(-5073, 314, -3152),
			["Hydra Island"] = Vector3.new(5681, 1013, -313),
			["Great Tree"] = Vector3.new(3028, 2280, -7324),
			["Temple Of Time"] = Vector3.new(28294, 14896, 103),
		},
	}

	tbl.TempleCenter = Vector3.new(28609, 14896, 106)
	tbl.TempleEntrance = Vector3.new(28294, 14896, 103)
	local cframe = CFrame.new

	tbl.TempleExit = cframe(28610, 14897, 105)
	tbl.GhoulShop = CFrame.new(919, 125, 33457)
	tbl.TushitaGate = CFrame.new(5717.06592, 18.8161335, 252.124573)
	local cframe2 = CFrame.new(0, 30, 0)
	local v23 = bit32.bxor(v18 // 11, n4)
	tbl.FarAbove = cframe2
	tbl.FruitOffset = CFrame.new(0, 5, 4)
	local tbl9 = {}
	local tbl10 = {}
	local tbl11 = {}
	local tbl12 = { Items = {}, Updated = 0 }
	local tbl13 = {}
	local tbl14 = { LastMove = 0 }
	local tbl15 = {}
	local tbl16 = { Buttons = {} }
	local tbl17 = {}
	local tbl18 = {}
	local Crypto = {}
	local tbl20 = { Offset = 0, Seq = 0, Tried = {}, SaidAt = {} }

	local reasons = {
		http = "Executor không hỗ trợ http request",
		offline = "Không kết nối được server finder, thử lại sau",
		key = "Key sai / hết hạn, finder đang dùng bản Free",
		banned = "Acc bị finder chặn 24h (báo server ảo)",
		ip = "Mạng có quá nhiều người dùng finder, đợi vài phút",
		slow = "Thao tác quá nhanh, đợi 30s",
		cool = "Thao tác quá nhanh, đợi 30s",
		poison = "Finder chưa nhận báo cáo server này, đợi 1 phút",
		job = "Finder mất phiên server này, đợi 1 phút",
		gone = "Server đã hết hạn, bấm Refresh lại",
		same = "Bạn đang ở server này rồi",
		joined = "Server này đã vào trước đó",
		token = "Mạng lag, thử lại",
		seq = "Mạng lag, thử lại",
		hash = "Mạng lag, thử lại",
	}

	local v24 = bit32.lshift(v23, 16)
	reasons.clock = "Đang đồng bộ giờ, thử lại"
	reasons.sig = "Script cũ, tải lại bản mới"
	reasons.premium = "Server mới, bản Free đợi 10s (Premium vào ngay)"
	reasons.full = "Server đã đầy"
	tbl20.Reasons = reasons

	tbl20.Why = function(arg)
		local reasons2 = tbl20.Reasons
		local v = tostring
		local v25, v26, str

		if arg then
			v25 = reasons2
			v26 = v
			str = arg
		else
			v25 = reasons2
			v26 = v
			str = ""
		end

		return v25[v26(str)] or "Finder lỗi: " .. tostring(arg)
	end

	local function appKey()
		local tbl21 = {
			99,
			57,
			107,
			60,
			109,
			59,
			105,
			63,
			111,
			62,
			104,
			56,
			98,
			106,
			110,
			108,
			60,
			59,
			106,
			57,
			99,
			107,
			63,
			109,
			62,
			110,
			56,
			108,
			105,
			98,
			111,
			104,
			107,
			109,
			98,
			63,
			59,
			104,
			57,
			60,
			108,
			56,
			99,
			111,
			62,
			105,
			106,
			107,
			63,
			110,
			60,
			98,
			104,
			59,
			109,
			57,
			105,
			56,
			107,
			62,
			108,
			63,
			110,
			99,
		}

		local tbl22 = { nil, 0, #tbl21 + 0, nil, 1 }
		local v = tbl22[3]
		local n7 = tbl22[2] + 1
		local v25 = tbl21
		local v26 = table.create(#tbl21)
		local v27 = n7
		tbl22[2] = v27
		local v28, concat

		if n7 <= v then
			local v29 = v27
			local char = string.char
			local bxor = bit32.bxor

			while true do
				v26[v29] = char(bxor(v25[v29], 90))
				local v30 = tbl22[3]
				local n8 = tbl22[2] + 1
				local v31 = n8
				tbl22[2] = v31

				if not (n8 <= v30) then
					break
				end

				v29 = v31
				char = string.char
				bxor = bit32.bxor
			end

			v28 = v26
			concat = table.concat
		else
			v28 = v26
			concat = table.concat
		end

		return concat(v28)
	end

	local n5 = v24 // 130
	tbl20.AppKey = appKey
	local n6 = bit32.bxor(469989937, v4) + 4158840089
	local v25 = table.pack(bit32.band(v4, 4294967295))
	local v26 = table.pack(bit32.band(v25[1], 65535))
	local v27 = bit32.band(
		56601 * v26[1] + bit32.lshift(bit32.band(56601 * bit32.rshift(v25[1], 16) + 63458 * v26[1], 65535), 16),
		4294967295
	)
	local v28 = table.pack(bit32.band(bit32.bnot(v4), 4294967295))
	local v29 = table.pack(bit32.band(v28[1], 65535))
	local n7 = n6
		+ v27
		+ bit32.band(
			56601 * v29[1] + bit32.lshift(bit32.band(56601 * bit32.rshift(v28[1], 16) + 63458 * v29[1], 65535), 16),
			4294967295
		)

	Crypto.K = {
		1116352408,
		1899447441,
		3049323471,
		3921009573,
		961987163,
		1508970993,
		2453635748,
		2870763221,
		3624381080,
		310598401,
		607225278,
		1426881987,
		1925078388,
		2162078206,
		2614888103,
		3248222580,
		3835390401,
		4022224774,
		264347078,
		604807628,
		770255983,
		1249150122,
		1555081692,
		1996064986,
		2554220882,
		2821834349,
		2952996808,
		3210313671,
		3336571891,
		3584528711,
		113926993,
		338241895,
		666307205,
		773529912,
		1294757372,
		1396182291,
		1695183700,
		1986661051,
		2177026350,
		2456956037,
		2730485921,
		2820302411,
		3259730800,
		3345764771,
		3516065817,
		3600352804,
		4094571909,
		275423344,
		430227734,
		506948616,
		659060556,
		883997877,
		958139571,
		1322822218,
		1537002063,
		1747873779,
		1955562222,
		2024104815,
		2227730452,
		2361852424,
		2428436474,
		2756734187,
		3204031479,
		3329325298,
	}

	Crypto.Since = 0

	Crypto.Breathe = function()
		local since = Crypto.Since
		if os.clock() - since < 0.004 then
			return
		end
		task.wait()
		Crypto.Since = os.clock()
	end

	Crypto.Sha = function(arg)
		local n9 = #arg * 8
		local tbl21 = { 1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225 }

		local pack = string.pack
		local str = arg
			.. "\128"
			.. string.rep("\0", (55 - #arg) % 64)
			.. pack(">I4I4", math.floor(n9 / 4294967296), n9 % 4294967296)
		local tbl22 = {}
		local v = str
		local tbl23 = { nil, -63, 64, #str + 0, nil }
		local v30 = tbl23[3]
		local v31 = tbl23[4]
		local n11 = tbl23[2] + v30
		local v32 = v30

		while true do
			local flag = v32 <= 0
			local flag2 = not flag
			local flag3 = n11 >= v31
			local flag4 = n11 <= v31
			local v33, v34, v35

			if flag then
				v33 = flag2
				v34 = flag3
				v35 = flag4
			else
				v33 = flag2
				v34 = flag
				v35 = flag4
			end

			v33 = v33 and v35
			v33 = v34 or v33
			tbl23[2] = n11

			if v33 then
				local v36 = n11
				local v37 = Crypto

				v37.Breathe()
				local tbl24 = { nil, 1, -1, 15, tbl23 }
				local v39 = tbl24[2]
				local v40 = tbl24[4]
				local n12 = tbl24[3] + v39

				while true do
					tbl24[3] = n12

					if not (n12 <= v40) then
						break
					end

					tbl22[n12] = string.unpack(">I4", v, v36 + n12 * 4)
					local v41 = tbl24[2]
					v40 = tbl24[4]
					n12 = tbl24[3] + v41
				end

				local tbl25 = { tbl24[5], 1, 15, 63, nil }

				while true do
					local v41 = tbl25[2]
					local v42 = tbl25[4]
					local n13 = tbl25[3] + v41
					tbl25[3] = n13

					if not (n13 <= v42) then
						break
					end

					local v43 = tbl22[n13 - 15]
					local rshift = bit32.rshift
					local bxor = bit32.bxor
					local v44 = tbl22[n13 - 2]
					local rshift2 = bit32.rshift
					tbl22[n13] = (
						tbl22[n13 - 16]
						+ bit32.bxor(bit32.rrotate(v43, 7), bit32.rrotate(v43, 18), rshift(v43, 3))
						+ tbl22[n13 - 7]
						+ bxor(bit32.rrotate(v44, 17), bit32.rrotate(v44, 19), rshift2(v44, 10))
					) % 4294967296
				end

				local v41 = tbl25[1]
				local value, v42, v43, v44, v45, v46, v47, v48 = table.unpack(tbl21)
				local tbl26 = { v41, 1, -1, nil, 63 }

				while true do
					local v49 = tbl26[2]
					local v50 = tbl26[5]
					local n13 = tbl26[3] + v49
					tbl26[3] = n13

					if not (n13 <= v50) then
						break
					end

					local rrotate = bit32.rrotate
					local v51 = bit32.bxor(bit32.rrotate(v45, 6), bit32.rrotate(v45, 11), rrotate(v45, 25))
					local band = bit32.band
					local bnot = bit32.bnot
					local v52 = Crypto.K[n13 + 1]
					local n14 = (v48 + v51 + bit32.bxor(bit32.band(v45, v46), band(bnot(v45), v47)) + v52 + tbl22[n13])
						% 4294967296
					local rrotate2 = bit32.rrotate
					local v53 = bit32.bxor(bit32.rrotate(value, 2), bit32.rrotate(value, 13), rrotate2(value, 22))
					local band2 = bit32.band
					local v54 = bit32.bxor(bit32.band(value, v42), bit32.band(value, v43), band2(v42, v43))
					local n15 = (v44 + n14) % 4294967296
					v44 = v43
					v43 = v42
					v42 = value
					value = (n14 + v53 + v54) % 4294967296
					v48 = v47
					v47 = v46
					v46 = v45
					v45 = n15
				end

				tbl23 = tbl26[1]
				local v49 = __geniter_packed({ value, v42, v43, v44, v45, v46, v47, v48 }, nil, nil)
				local v50 = table.pack(v49())

				if v50[1] then
					local v51 = (v50[2])[1]
					local v52 = (v50[2])[2]

					while true do
						tbl21[v51] = (tbl21[v51] + v52) % 4294967296
						local v53 = table.pack(v49())

						if not v53[1] then
							break
						end

						v51 = (v53[2])[1]
						v52 = (v53[2])[2]
					end
				end

				local v51 = tbl23[3]
				v31 = tbl23[4]
				n11 = tbl23[2] + v51
				v32 = v51
				continue
			end

			break
		end

		return string.pack(">I4I4I4I4I4I4I4I4", table.unpack(tbl21))
	end

	Crypto.Hex = function(arg)
		return (string.gsub(arg, ".", function(arg2)
			return string.format("%02x", string.byte(arg2))
		end))
	end

	Crypto.Xor = function(arg, arg2)
		local tbl21 = { nil, nil, 1, 0, #arg + 0 }
		local v = table.create(#arg)
		local v30 = tbl21[4]

		while true do
			local v31 = tbl21[5]
			local n8 = v30 + 1
			local v32 = n8
			tbl21[4] = v32

			if not (n8 <= v31) then
				break
			end

			local v33 = v32

			if v33 % 4096 == 0 then
				Crypto.Breathe()
			end

			local byte = string.byte
			v[v33] = string.char(bit32.bxor(string.byte(arg, v33), byte(arg2, v33)))
			v30 = tbl21[4]
		end

		return table.concat(v)
	end

	Crypto.Hmac = function(arg, arg2)
		local v = nil
		local n8 = 1

		while n8 <= 1 do
			local str = arg .. string.rep("\0", 64 - #arg)
			local sha = Crypto.Sha
			local str2 = Crypto.Xor(str, string.rep("6", 64)) .. arg2
			arg = str
			arg2 = sha
			v = str2
			n8 = 2
		end

		local v30 = arg2(v)
		return Crypto.Hex(Crypto.Sha(Crypto.Xor(arg, string.rep("\\", 64)) .. v30))
	end

	Crypto.Stream = function(arg, arg2, arg3)
		local tbl21 = { math.ceil(arg3 / 32) - 1 + 0, nil, nil, 1, -1 }
		local tbl22 = {}

		while true do
			local v = tbl21[1]
			local n8 = tbl21[5] + 1
			local v30 = n8
			tbl21[5] = v30

			if n8 <= v then
				table.insert(tbl22, Crypto.Sha(arg .. arg2 .. v30))
			else
				break
			end
		end

		return string.sub(table.concat(tbl22), 1, arg3)
	end

	Crypto.Random = function(arg)
		local v = nil
		local str = nil
		local n8 = 1

		while n8 <= 1 do
			v = HttpService:GenerateGUID(false)
			str = Players.LocalPlayer.UserId .. game.JobId .. os.clock()
			n8 = 2
		end

		return string.sub(Crypto.Hex(Crypto.Sha(v .. str)), 1, arg * 2)
	end

	local function seal(arg, arg2)
		local flag = true

		while flag do
			local v = Crypto.Random(12)
			local v30 = Crypto.Hex(Crypto.Xor(arg2, Crypto.Stream(arg, v, #arg2)))
			arg2 = v .. string.sub(Crypto.Hmac(arg, v .. v30), 1, 32) .. v30
			flag = false
		end

		return arg2
	end

	local v30 = bit32.bxor(n7, 16655230)
	Crypto.Seal = seal

	Crypto.Open = function(arg, arg2)
		if type(arg2) ~= "string" then
			return
		end
		local n8 = #arg2

		if not (n8 < 56) then
			local v = n8

			while true do
				if v >= 56 then
					local str = string.sub(arg2, 1, 24)
					local str2 = string.sub(arg2, 57)

					if string.sub(Crypto.Hmac(arg, str .. str2), 1, 32) ~= string.sub(arg2, 25, 56) then
						return
					end

					local v31 = string.gsub(str2, "%x%x", function(arg3)
						return string.char(tonumber(arg3, 16))
					end)

					local ok, result =
						pcall(HttpService.JSONDecode, HttpService, Crypto.Xor(v31, Crypto.Stream(arg, str, #v31)))
					if ok then
						return result
					end
					return
				else
					local n9 = #arg2
					if n9 < 56 then
						break
					end
					v = n9
				end
			end
		end
	end

	tbl20.Sender = function()
		local v = nil
		local v31 = request
		local request_

		if v31 then
			request_ = v31
		else
			request_ = http_request

			if not request_ then
				request_ = type(syn) == "table" and syn.request
			end
		end

		local v32 = type

		if v32(request_) == "function" then
			local v33 = v32
			local flag = type(isfunctionhooked) == "function"

			if flag then
				local v34 = flag
				local ok, result = pcall(isfunctionhooked, request_)

				if ok then
					v = result

					if v ~= true then
						repeat
							if v33(v34) ~= "table" then
								return request_
							end
						until v == true
					end
				else
					while true do
						if v33(v34) ~= "table" then
							return request_
						elseif v == true then
							break
						end
					end
				end

				while true do
					if type(restorefunction) == "function" then
						pcall(restorefunction, request_)
					end

					if type(clonefunction) == "function" then
						return clonefunction(request_)
					end

					while true do
						if v33(v34) ~= "table" then
							return request_
						elseif v == true then
							break
						end
					end
				end
			end

			return request_
		end
	end

	tbl20.License = function()
		local kind = type(getgenv().NightHubKey)

		if kind == "string" and getgenv().NightHubKey ~= "" then
			return getgenv().NightHubKey
		end

		if kind and not isfile(tbl.KeyFile) then
			return ""
		end

		return (string.gsub(readfile(tbl.KeyFile), "%s", ""))
	end

	tbl20.Send = function(arg, arg2, arg3)
		local v = arg2
		local v31 = arg
		local v32 = arg3
		local v33 = tbl20.Sender()

		if not v33 then
			return nil, "http"
		end

		v["X-NH-Client"] = "BF1"

		v["Content-Type"] = "text/plain"
		local ok, result = pcall(v33, { Url = v31, Method = "POST", Headers = v, Body = v32 })

		if not ok then
			return nil, "offline"
		end

		local v34 = result

		if type(v34) ~= "table" then
			return nil, "offline"
		end
		local v35 = pcall
		local jsonDecode = HttpService.JSONDecode
		local v36 = HttpService
		local body = v34.Body
		local v37

		if body then
			local v38, v39 = v35(jsonDecode, v36, body)
			if not v38 then
				return nil, "offline"
			end
			v37 = v39

			if type(v37) == "table" then
				if v37.code == "clock" and tonumber(v37.t) then
					tbl20.Offset = tonumber(v37.t) - DateTime.now().UnixTimestamp
				end

				return v37
			end
		else
			local v38, v39 = v35(jsonDecode, v36, "")
			if not v38 then
				return nil, "offline"
			end
			v37 = v39

			if type(v37) == "table" then
				if v37.code == "clock" and tonumber(v37.t) then
					tbl20.Offset = tonumber(v37.t) - DateTime.now().UnixTimestamp
				end

				return v37
			end
		end

		return nil, "offline"
	end

	local function start()
		local v = nil
		local str, v32, n11

		if gethwid then
			local v33 = select
			local v34 = pcall

			str = v33(2, v34(gethwid)) or ""
			v32 = tbl20.License()
		else
			str = ""
			v32 = tbl20.License()
		end

		local v33 = tbl20
		local v34, badKey

		if v32 == v33.BadKey then
			v34 = v33
			badKey = ""
		else
			v34 = v33
			badKey = tbl20.License()
		end

		local v35 = nil
		local v36 = nil
		local tbl21 = { nil, 1, v, 2, 0 }
		local v37 = tbl21[5]
		local exitTo = nil
		local n14, v38, v39

		while true do
			local n15 = v37 + 1
			local v40 = n15
			tbl21[5] = v40

			if not (n15 <= 2) then
				break
			end

			local v41 = v40
			local v42 = tbl20.AppKey()

			local offset = tbl20.Offset
			local seal2 = Crypto.Seal
			local str2 = tostring(DateTime.now().UnixTimestamp + offset)
			local v43 = v42

			local v44 = seal2(
				v43,
				HttpService:JSONEncode({
					u = tostring(Players.LocalPlayer.UserId),
					p = tostring(game.PlaceId),
					j = game.JobId,
					n = Crypto.Random(16),
					k = badKey,
					h = tostring(str),
				})
			)

			v38, v39 = tbl20.Send(
				tbl.Base .. "/BF/Servers/Session",
				{ ["X-NH-Ts"] = str2, ["X-NH-Sig"] = Crypto.Hmac(v43, "S|" .. str2 .. "|" .. v44) },
				v44
			)

			if not v38 then
				exitTo = 1
				break
			end

			v35 = v39
			v36 = v38

			if v36.code ~= "clock" then
				exitTo = 2
				break
			else
				if v41 == 1 then
					task.wait()
				end

				v37 = tbl21[5]
			end
		end

		if exitTo == 1 then
			v35 = v39
			v36 = v38
			if not v36 then
				return nil, v35
			end
		elseif exitTo == 2 then
			if not v36 then
				return nil, v35
			end
		elseif not v36 then
			return nil, v35
		end

		local code = v36.code

		if code == "key" and badKey ~= "" then
			tbl20.BadKey = badKey
			tbl20.KeyError = true
			return tbl20.Start()
		end

		if v36.ok then
			local open = Crypto.Open
			local v41 = tbl20

			local d = v36.d
			local v43 = open(v41.AppKey(), d)

			if not v43 then
				return nil, "offline"
			end

			local v44 = v43

			while v44.token do
				if v34 then
					tbl20.Token = v44.token
					local v45 = tbl20

					v45.SessionKey = v44.key
					tbl20.Seq = 0
					tbl20.PostedAt = nil
					tbl20.Premium = badKey ~= ""
					return true
				end
			end

			return nil, "offline"
		end

		local code2 = v36.code
		local str2, v41

		if code2 then
			str2 = code2
			v41 = nil
		else
			v41 = nil
			str2 = "offline"
		end

		return v41, str2
	end

	tbl20.Start = start

	tbl20.Call = function(arg, arg2, arg3, arg4)
		local v = arg
		local v33 = arg4
		local v34 = arg3
		local v35 = arg2

		while tbl20.Starting do
			task.wait(0.1)
		end

		if not tbl20.Token then
			tbl20.Starting = true
			local ok, result, result2 = pcall(tbl20.Start)
			tbl20.Starting = false
			if not ok then
				tbl20.Error = "offline"
				return nil, "offline"
			end
			local str = result2

			if not result then
				local v36 = tbl20
				local str2, v37

				if str then
					str2 = "Error"
					v37 = v36
				else
					str2 = "Error"
					v37 = v36
					str = "offline"
				end

				v37[str2] = str
				return nil, tbl20.Error
			end
		end

		local v36 = tbl20

		v36.Seq = v36.Seq + 1
		local token = tbl20.Token
		local sessionKey = tbl20.SessionKey
		local v38 = tbl20

		local seq = v38.Seq
		local v39, v40, v41, str

		if v35 then
			v39 = seq
			v40 = sessionKey
			v41 = token
			str = Crypto.Seal(v40, HttpService:JSONEncode(v35))
		else
			v39 = seq
			v40 = sessionKey
			v41 = token

			str = ""
		end

		local offset = tbl20.Offset
		local str2 = tostring(DateTime.now().UnixTimestamp + offset)

		local hmac_ = Crypto.Hmac
		local concat = table.concat
		local tbl21 = {}
		local str3, str4, v43, v44, v45, v46

		if v34 then
			str3 = v34
			str4 = "POST"
			v43 = tbl21
			v44 = concat
			v45 = hmac_
			v46 = str2
		else
			str4 = "POST"
			v43 = tbl21
			v44 = concat
			v45 = hmac_
			v46 = str2
			str3 = ""
		end

		local v47 = table.pack(Crypto.Hex(Crypto.Sha(str)))
		v43[1] = str4
		v43[2] = v
		v43[3] = v46
		v43[4] = v39
		v43[5] = str3

		do
			local values = table.pack(table.unpack(v47, 1, v47.n))
			table.move(values, 1, values.n, 6, v43)
		end

		local v48 = v45(v40, v44(v43, "|"))
		local base = tbl.Base
		local str5, str6, v49, v50, str7

		if v34 then
			str5 = "&hash="
			str6 = "?token="
			v49 = base
			v50 = v48

			str7 = "&server=" .. v34
		else
			str5 = "&hash="
			str6 = "?token="
			v49 = base
			v50 = v48
			str7 = ""
		end

		local v51, v52 = tbl20.Send(
			v49 .. v .. str6 .. v41 .. str5 .. v50 .. str7,
			{ ["X-NH-Ts"] = v46, ["X-NH-Seq"] = tostring(v39) },
			str
		)

		if v51 then
			local v53 = v51
			local flag = v53.code == "token" or v53.code == "seq"

			if not flag then
				flag = v53.code == "hash"
			end

			if flag and tbl20.Token == v41 then
				tbl20.Token = nil
			end

			local ok = v53.ok
			local flag2 = not ok
			local flag3

			if ok then
				flag3 = flag2
			else
				flag3 = not v33
			end

			if flag3 then
				if flag then
					flag3 = flag
				else
					flag3 = v53.code == "clock"
				end
			end

			if flag3 then
				return tbl20.Call(v, v35, v34, true)
			end

			if v53.ok then
				tbl20.Error = nil
				return Crypto.Open(v40, v53.d) or {}
			end

			if v53.code ~= "gone" then
				local code = v53.code

				if code ~= "premium" then
					tbl20.Error = v53.code
				end
			end

			return nil, v53.code
		end

		tbl20.Error = v52
		return nil, v52
	end

	local v33 = bit32.bxor(n5 + 894276452, v30)

	tbl20.Sea = function()
		local n8 = nil
		local n9 = 2
		local flag = false

		while true do
			if flag then
				n8 = 0
				n9 = 1
				flag = false
				continue
			end

			if not (n9 <= 1) then
				local num = tonumber(string.match(tostring(Workspace:GetAttribute("MAP")), "%d"))

				if num then
					n8 = num
					n9 = 1
					flag = false
					continue
				else
					n9 = 0
					flag = true
				end

				continue
			end

			break
		end

		return n8
	end

	tbl20.IsFruit = function(arg)
		if not string.match(arg.Name, "Fruit%s*$") then
			return false
		end

		if not arg:IsA("Tool") then
			if not arg:IsA("Model") then
				return false
			end

			if arg:FindFirstChildOfClass("Humanoid") then
				return false
			end
		end

		local handle = arg:FindFirstChild("Handle")
		return handle ~= nil and handle:IsA("BasePart")
	end

	tbl20.FruitNames = function()
		local tbl21 = {}
		local v, v34, v35 = ipairs(Workspace:GetChildren())
		local v36 = __geniter_packed(v, v34, v35)

		local v39

		while true do
			local exitTo = nil

			while true do
				local v40 = table.pack(v36())

				if not v40[1] then
					break
				end

				v39 = (v40[2])[2]
				if tbl20.IsFruit(v39) then
					exitTo = 1
					break
				end
			end

			if exitTo == 1 then
				local attribute = v39:GetAttribute("OriginalName")
				local v40 = string.match(v39.Name, "^(.-)%s*Fruit%s*$")
				local str, v41, v42, v43

				if v40 then
					local v44 = v36

					str = v40
					v41 = v44
				else
					local v44 = v36
					str = ""
					local v45 = v44

					v41 = v45
				end

				if type(attribute) == "string" and attribute ~= "" then
					local v44 = v41

					local str2 = string.sub(attribute, 1, math.floor(#attribute / 2))
					local v47 = string.match(attribute, ":%s*(.+)$")

					if v47 then
						local v48 = v44

						str = v47
						v41 = v48
					else
						local v48 = v44

						str = str2
						v41 = v48

						str = attribute == str .. "-" .. str and str
					end

					str = str or string.match(attribute, "^(.-)%-") or attribute
				end

				local insert = table.insert
				local flag = str ~= ""
				local v44, v45, v46, v47

				if flag then
					local v48 = v41

					v44 = insert
					v45 = v48
				else
					local v48 = v41

					str = flag
					v44 = insert
					v45 = v48
				end

				str = str or "Fruit"
				v44(tbl21, str)
				v36 = v45

				continue
			end

			break
		end

		return tbl21
	end

	tbl20.Moon = function(arg, arg2)
		local sky = Lighting:FindFirstChildOfClass("Sky")

		if not sky then
			return false
		end

		if not string.find(sky.MoonTextureId, arg, 1, true) then
			return false
		end

		if arg2 and not (Lighting.ClockTime >= 18) and not (Lighting.ClockTime < 5) then
			return false
		end

		return true
	end

	tbl20.Raid = function()
		for _, v35 in ipairs({ Workspace:FindFirstChild("Enemies"), ReplicatedStorage }) do
			local v36 = ipairs
			local v37, children, v38, v39, n10, n11

			if v35 then
				v37 = v36
				children = v35:GetChildren()
			else
				v37 = v36
				children = v35
			end

			if not children then
				children = {}
			end

			local v40, v41, v42 = v37(children)

			for _, v45 in v40, v41, v42 do
				local isModel = v45:IsA("Model")
				local humanoidRootPart, v46, v47, n14, n15, v48, v49, v50, v51

				if isModel then
					humanoidRootPart = v45:FindFirstChild("HumanoidRootPart")
				else
					humanoidRootPart = isModel
				end

				if humanoidRootPart then
					if humanoidRootPart:IsA("BasePart") then
						if tbl13.IsAlive(v45) then
							if (humanoidRootPart.Position - tbl.Castle).Magnitude < 1000 then
								return true
							end

							continue
						end

						continue
					end

					continue
				end
			end
		end

		return false
	end

	tbl20.Scan = function()
		local n8 = 4219263961
		local n9 = 2757597030
		local n10 = 1526762706
		local tbl21 = {}
		local v = tbl20.Sea()
		local map = Workspace:FindFirstChild("Map")

		local function fn3(n11, arg, arg2)
			local insert = table.insert
			local v35 = tbl21
			local tbl22 = {}

			tbl22.n = n11
			local str

			if arg2 then
				str = "s"
			else
				arg2 = "Alive"
				str = "s"
			end

			tbl22[str] = arg2
			tbl22.z = v

			insert(v35, tbl22)
		end

		local v35 = pairs
		local v36 = tbl

		local v39 = fn3
		local v40 = v35
		local v41 = v36

		local v42, v43, v44 = v40(v41.BossApi)
		local v45 = __geniter_packed(v42, v43, v44)
		local v46 = table.pack(v45())

		if v46[1] then
			local v47 = (v46[2])[1]
			local v48 = (v46[2])[2]

			while true do
				if v47 ~= "Sword" and tbl13.Find(v47) then
					local v49 = bit32.bxor(n8, 4194811086)
					v39(v48, v49)
					n10 = n10 // 111 - 2781959208
				end

				local v49 = table.pack(v45())

				if v49[1] then
					v47 = (v49[2])[1]
					v48 = (v49[2])[2]
					continue
				end

				break
			end
		end

		local v47, v48, v49 = pairs(tbl.IslandApi)
		local v50 = map
		local v51 = v39
		local v52 = v50
		local v53 = __geniter_packed(v47, v48, v49)
		local v54 = table.pack(v53())

		if v54[1] then
			local v55 = (v54[2])[1]
			local v56 = (v54[2])[2]

			while true do
				if v52 and v52:FindFirstChild(v55) then
					local v57 = bit32.bxor(n10, 1518070725)
					v51(v56, v57)
				end

				local v57 = table.pack(v53())

				if v57[1] then
					v55 = (v57[2])[1]
					v56 = (v57[2])[2]
					continue
				end

				break
			end
		end

		local v55 = tbl20
		local v56 = table.pack(bit32.band(n8, 4294967295))
		local v57 = table.pack(bit32.band(n10, 4294967295))
		local v58 = table.pack(bit32.band(v56[1], 65535))
		local v59 = table.pack(bit32.rshift(v56[1], 16))
		local v60 = table.pack(bit32.band(v57[1], 65535))
		local v61 = bit32.band(
			v58[1] * v60[1] + bit32.lshift(bit32.band(v58[1] * bit32.rshift(v57[1], 16) + v59[1] * v60[1], 65535), 16),
			4294967295
		)
		local v62

		if v55.Moon(tbl.FullMoon, true) then
			v62 = v51
			v62("Full Moon", n9 + 1562234801)
		else
			v62 = v51
		end

		if tbl20.Moon(tbl.NearMoon, false) then
			v62("Near Full Moon", v61 + 1238655765)
		end

		if v == 3 and tbl20.Raid() then
			v62("Pirate Raid", 24864535)
		end

		local v63, v64, v65, str, flag, str2, str3

		if v == 2 then
			local v66 = v62
			local now = tick()
			local swordAt = tbl20.SwordAt
			local v67, ok, result, v68, v69, v70, v71, str4, v72, v73, flag2, v74, v75, v76

			if swordAt then
				local v77 = v66
				local v78 = now
				v62 = v77

				if v78 - swordAt > 60 then
					v67 = v62
					tbl20.SwordAt = tick()
					ok, result = pcall(tbl11.Remote, "LegendarySwordDealer", "1")
					v68 = tbl20

					if ok then
						v69 = v67
						v70 = result
						v62 = v69
						v71 = v68
						str4 = "SwordOffer"
						v72 = type

						flag2 = v72(v70) == "string"
					else
						v74 = v67
						v75 = ok
						v70 = result
						v62 = v74
						v71 = v68
						str4 = "SwordOffer"
						flag2 = v75
					end

					flag2 = flag2 and v70 ~= ""
					v70 = flag2 and v70 or nil
					v71[str4] = v70

					if v == 2 and tbl20.SwordOffer then
						v62("Legendary Sword", 24864535, tbl20.SwordOffer)
					end

					v63 = tbl20.FruitNames()

					if #v63 > 0 then
						v64 = v63
						v76 = v62
						v65 = v76
						str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
						flag = str ~= ""

						if flag then
							str2 = str
							str3 = "Fruit"
						else
							str2 = flag
							str3 = "Fruit"
						end

						str2 = str2 or "Alive"
						v65(str3, 24864535, str2)
					end
				else
					if v == 2 and tbl20.SwordOffer then
						v62("Legendary Sword", 24864535, tbl20.SwordOffer)
					end

					v63 = tbl20.FruitNames()

					if #v63 > 0 then
						v64 = v63
						v76 = v62
						v65 = v76
						str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
						flag = str ~= ""

						if flag then
							str2 = str
							str3 = "Fruit"
						else
							str2 = flag
							str3 = "Fruit"
						end

						str2 = str2 or "Alive"
						v65(str3, 24864535, str2)
					end
				end
			else
				local v77 = v66
				local v78 = now
				v62 = v77

				if v78 - 0 > 60 then
					v67 = v62
					tbl20.SwordAt = tick()
					ok, result = pcall(tbl11.Remote, "LegendarySwordDealer", "1")
					v68 = tbl20

					if ok then
						v69 = v67
						v70 = result
						v62 = v69
						v71 = v68
						str4 = "SwordOffer"
						v72 = type

						flag2 = v72(v70) == "string"
					else
						v74 = v67
						v75 = ok
						v70 = result
						v62 = v74
						v71 = v68
						str4 = "SwordOffer"
						flag2 = v75
					end

					v71[str4] = flag2 and v70 ~= "" and v70 or nil

					if v == 2 and tbl20.SwordOffer then
						v62("Legendary Sword", 24864535, tbl20.SwordOffer)
					end

					v63 = tbl20.FruitNames()

					if #v63 > 0 then
						v64 = v63
						v76 = v62
						v65 = v76
						str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
						flag = str ~= ""

						if flag then
							str2 = str
							str3 = "Fruit"
						else
							str2 = flag
							str3 = "Fruit"
						end

						str2 = str2 or "Alive"
						v65(str3, 24864535, str2)
					end

					return tbl21
				else
					if tbl20.SwordOffer then
						v62("Legendary Sword", 24864535, tbl20.SwordOffer)
					end

					local v79 = tbl20.FruitNames()

					if #v79 > 0 then
						v64 = v79
						v76 = v62
						v65 = v76
						str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
						flag = str ~= ""

						if flag then
							str2 = str
							str3 = "Fruit"
						else
							str2 = flag
							str3 = "Fruit"
						end

						str2 = str2 or "Alive"
						v65(str3, 24864535, str2)
						return tbl21
					end
				end
			end
		else
			if v == 2 and tbl20.SwordOffer then
				v62("Legendary Sword", 24864535, tbl20.SwordOffer)
			end

			v63 = tbl20.FruitNames()

			if #v63 > 0 then
				v64 = v63
				v65 = v62
				str = string.sub(string.gsub(table.concat(v64, ", "), "[^%w ',&%.%-]", ""), 1, 60)
				flag = str ~= ""

				if flag then
					str2 = str
					str3 = "Fruit"
				else
					str2 = flag
					str3 = "Fruit"
				end

				v65(str3, 24864535, str2 or "Alive")
			end

			return tbl21
		end

		return tbl21
	end

	tbl20.Sign = function(arg)
		local tbl21 = {}
		local v, v34, v35 = ipairs(arg)
		local v36 = __geniter_packed(v, v34, v35)

		while true do
			local v37 = table.pack(v36())

			if not v37[1] then
				break
			end

			local v38 = (v37[2])[2]
			table.insert(tbl21, v38.n .. "=" .. v38.s)
		end

		table.sort(tbl21)
		return table.concat(tbl21, ",")
	end

	local function post(reported)
		if game.JobId == "" then
			return
		end
		reported = reported or tbl20.Scan()

		if
			tbl20.Call(
				"/BF/Servers",
				{ j = game.JobId, pl = #Players:GetPlayers(), mx = Players.MaxPlayers, b = reported }
			)
		then
			tbl20.PostedAt = os.clock()
			tbl20.Signed = tbl20.Sign(reported)
			tbl20.Reported = reported
			return true
		end
	end

	tbl20.Post = post

	tbl20.Report = function()
		local v = tbl20.Scan()
		local signed = tbl20.Signed
		local v36

		if tbl20.Sign(v) == signed then
			v36 = v
			local now = os.clock()
			local postedAt = tbl20.PostedAt
			local v37

			if postedAt then
				v37 = now

				if v37 - postedAt < tbl.ReportEvery then
					return
				end

				if v37 then
					tbl20.Post(v36)
				else
					repeat
						if v37 - -1000 < tbl.ReportEvery then
							return
						end
					until v37

					tbl20.Post(v36)
				end

				return
			else
				v37 = now

				if v37 - -1000 < tbl.ReportEvery then
					return
				end

				if v37 then
					tbl20.Post(v36)
					return
				end

				repeat
					if v37 - -1000 < tbl.ReportEvery then
						return
					end
				until v37

				tbl20.Post(v36)
				return
			end
		else
			v36 = v
		end

		tbl20.Post(v36)
	end

	tbl20.ReportText = function()
		local tbl21 = {}
		local v = ipairs
		local reported = tbl20.Reported

		local v36, v37, tbl22

		if reported then
			v36 = tbl21
			v37 = v
			tbl22 = reported
		else
			v36 = tbl21
			v37 = v
			tbl22 = {}
		end

		local v38, v39, v40 = v37(tbl22)

		for _, v43 in v38, v39, v40 do
			local insert = table.insert
			local flag = v43.s ~= "Alive"
			local v44, str, v45, v46

			if flag then
				v44 = insert
				str = v43.n .. " (" .. v43.s .. ")"
			else
				v44 = insert
				str = flag
			end

			str = str or v43.n
			v44(v36, str)
		end

		local v43 = tbl20

		local str = v43.KeyError and "Free (key sai)"

		if not str then
			str = tbl20.Premium and "Premium"
		end

		str = str or "Free"
		local v45 = tbl20

		local str2 = v45.Error and "<font color='rgb(255,80,80)'>" .. tbl20.Why(tbl20.Error) .. "</font>"

		if not str2 then
			str2 = tbl20.Token and "<font color='rgb(3,252,23)'>Hoạt động</font>"
		end

		str2 = str2 or "Đang kết nối..."
		local postedAt = tbl20.PostedAt
		local str3

		if postedAt then
			local postedAt2 = tbl20.PostedAt
			str3 = math.floor(os.clock() - postedAt2) .. "s trước"
		else
			str3 = postedAt
		end

		str3 = str3 or "chưa báo"
		local flag = #v36 > 0
		local str4, str5, str6, str7, str8

		if flag then
			str4 = "\nServer này đang có: "
			str5 = "\nĐã báo server này: "
			str6 = "\nGói finder: "
			str7 = "Finder: "
			str8 = table.concat(v36, ", ")
		else
			str8 = flag
			str4 = "\nServer này đang có: "
			str5 = "\nĐã báo server này: "
			str6 = "\nGói finder: "
			str7 = "Finder: "
		end

		return str7 .. str2 .. str6 .. str .. str5 .. str3 .. str4 .. (str8 or "không có boss / sự kiện")
	end

	local function readServer(arg, arg2, arg3, arg4)
		local v = arg4
		local v36 = arg
		local v37 = arg2
		local v38 = arg3
		if type(v36) ~= "table" then
			return
		end

		if type(v36.s) ~= "string" then
			return
		end

		if type(v36.b) ~= "string" then
			return
		end
		local v39 = string.lower(v36.b)
		local flag = v39 == string.lower(v37)
		local v40 = ipairs
		local v41 = tbl.FinderQuery[v37]
		local v42, v43, v44, tbl21

		if v41 then
			v42 = v39
			v43 = flag
			v44 = v40
			tbl21 = v41
		else
			v42 = v39
			v43 = flag
			v44 = v40
			tbl21 = {}
		end

		local v45, v46, v47 = v44(tbl21)
		local v48 = v43
		local v49 = __geniter_packed(v45, v46, v47)

		while true do
			local v50 = table.pack(v49())

			if not v50[1] then
				break
			end

			local v51 = (v50[2])[2]
			local exitTo = nil

			while v48 do
				local v52 = table.pack(v49())

				if v52[1] then
					v51 = (v52[2])[2]
				else
					exitTo = 1
					break
				end
			end

			if exitTo == 1 then
				break
			end
			local v52 = v42
			local v53 = v43
			local v54 = v44
			local v55 = tbl21
			local v56 = v52
			local flag2 = string.find(v56, string.lower(v51), 1, true) ~= nil
			local v57 = v53
			local v58 = v54
			local v59 = v55
			v42 = v56
			v43 = v57
			v44 = v58
			tbl21 = v59
			v48 = flag2
		end

		if v48 then
			local num = tonumber(v36.z)
			local n13, n14, v50, v51, str

			if num then
				n13 = num

				if v38 ~= 0 and n13 ~= 0 and n13 ~= v38 then
					return
				end
			else
				n13 = 0

				if v38 == 0 then
					local num2 = tonumber(v36.age)

					if num2 then
						n14 = num2
					else
						n14 = 0
					end

					local st = type(v36.st) == "string" and v36.st ~= "Alive" and v36.st

					if not st then
						st = v42 ~= string.lower(v37) and v36.b
					end

					local v52 = st or nil
					local tbl22 = { Ref = v36.s, Api = v37, Age = n14 }
					local seen = tonumber(v36.ls)

					if seen then
						v50 = tbl22
						v51 = v52
						v50.Seen = seen
					else
						v50 = tbl22
						v51 = v52
						v50.Seen = 0
					end

					local players = tonumber(v36.pl)

					if players then
						v50.Players = players
					else
						v50.Players = 0
					end

					local max = math.max
					local num3 = tonumber(v36.mx)
					local str2, v53, n15

					if num3 then
						str2 = "Max"
						v53 = max
						n15 = num3
					else
						str2 = "Max"
						v53 = max
						n15 = 12
					end

					v50[str2] = v53(1, n15)
					v50.Sea = 0

					if v51 then
						str = "Detail"
						local v54 = tbl.RealNames[v51]
						v51 = v54 or v51
					else
						str = "Detail"
					end

					v50[str] = v51
					v50.First = v - n14
					v50.ListedAt = tick()
					return v50
				end
			end

			local num2 = tonumber(v36.age)

			if num2 then
				n14 = num2
			else
				n14 = 0
			end

			local st = type(v36.st) == "string" and v36.st ~= "Alive" and v36.st

			if not st then
				st = v42 ~= string.lower(v37) and v36.b
			end

			st = st or nil
			local v52 = n13
			local v53 = st
			local tbl22 = { Ref = v36.s, Api = v37, Age = n14 }
			local num3 = tonumber(v36.ls)
			local v54

			if num3 then
				local v55 = v52
				local v56 = v53
				local v57 = num3
				local v58 = v55
				local v59 = v57
				v50 = tbl22
				v54 = v58
				v51 = v56
				v50.Seen = v59
			else
				local v55 = v53
				v50 = tbl22
				v54 = v52
				v51 = v55
				v50.Seen = 0
			end

			local players = tonumber(v36.pl)

			if players then
				v50.Players = players
			else
				v50.Players = 0
			end

			local max = math.max
			local num4 = tonumber(v36.mx)
			local str2, v55, n15

			if num4 then
				local v56 = v50
				local v57 = v54
				local v58 = max
				local v59 = v56
				local v60 = v57
				str2 = "Max"
				v50 = v59
				v55 = v58
				v54 = v60
				n15 = num4
			else
				str2 = "Max"
				v55 = max
				n15 = 12
			end

			v50[str2] = v55(1, n15)
			v50.Sea = v54

			if v51 then
				str = "Detail"
				v51 = tbl.RealNames[v51] or v51
			else
				str = "Detail"
			end

			v50[str] = v51
			v50.First = v - n14
			v50.ListedAt = tick()
			return v50
		end
	end

	tbl20.ReadServer = readServer

	tbl20.Poisoned = function(arg)
		local v, v37, v38 = ipairs(arg and arg.list or {})
		local v39 = __geniter_packed(v, v37, v38)
		local v40 = table.pack(v39())

		if v40[1] then
			local v41 = (v40[2])[2]

			while true do
				if type(v41) == "table" and v41.st == nil then
					return true
				end

				local v42 = table.pack(v39())
				if v42[1] then
					v41 = (v42[2])[2]
					continue
				end
				break
			end
		end

		return false
	end

	tbl20.GetServers = function(arg)
		local v = arg

		if tbl20.Token then
			local now = os.clock()
			local postedAt = tbl20.PostedAt

			if postedAt then
				if now - postedAt > tbl.ProofTime then
					tbl20.Post()
				end
			elseif now - -1000 > tbl.ProofTime then
				tbl20.Post()
			end
		else
			local v37 = tbl20

			v37.Post()
		end

		local tbl21 = {}
		local v37 = tbl.FinderQuery[v]
		local v38, v39, List, v40, v41, v42, v43, v44, tbl22, tbl23, v45, num, v46, v47, v48, v49, n11, v50, list, v51, v52, v53, v54, v55, v56, v57, v58, str, readServer2, v59, v60, v61, n12, v62, v63, v64, v65, v66, v67, v68, v69, sort, n13, v70, v71, v72, n14, fn3, v73, v74, v75, list2, tbl24, v76, v77, v78, v79, sort2, n15, fn4, v80, v81, v82, v83

		if v37 then
			v38 = tbl21
			v38.q = v37
			local List2, v84 = tbl20.Call("/BF/Servers/List", v38)

			if tbl20.Poisoned(List2) then
				tbl20.Post()
				List, v40 = tbl20.Call("/BF/Servers/List", v38)

				v41 = v40
				v42 = List
				if tbl20.Poisoned(v42) then
					v43 = nil
					return v43, "poison"
				end

				if not v42 then
					return nil, v41
				end

				v44 = v42
				tbl22 = {}
				tbl23 = {}
				v45 = tbl20.Sea()
				num = tonumber(v44.at)

				if num then
					v46 = v44
					v47 = tbl22
					v48 = tbl23
					v49 = v45
					n11 = num
					v50 = ipairs
					list = v46.list

					if list then
						v51, v52, v53 = v50(list)
						v54 = __geniter_packed(v51, v52, v53)

						local t148_3009_d1_1 = table.pack(v54())

						if t148_3009_d1_1[1] then
							v57 = (t148_3009_d1_1[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v85 = table.pack(v54())

								if v85[1] then
									v57 = (v85[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end

							sort = table.sort
						else
							sort = table.sort
						end
					else
						v70, v71, v72 = v50({})
						v54 = __geniter_packed(v70, v71, v72)

						local v85 = table.pack(v54())

						if v85[1] then
							v57 = (v85[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v86 = table.pack(v54())

								if v86[1] then
									v57 = (v86[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					end

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
				else
					v47 = tbl22
					v74 = v44
					v48 = tbl23
					v49 = v45

					v75 = ipairs
					list2 = v74.list

					if list2 then
						tbl24 = list2
						v76 = v75
						n11 = 0
					else
						v76 = v75
						n11 = 0
						tbl24 = {}
					end

					v77, v78, v79 = v76(tbl24)
					v54 = __geniter_packed(v77, v78, v79)

					local v85 = table.pack(v54())

					if v85[1] then
						readServer2 = tbl20.ReadServer
						v59 = (v85[2])[2]
						v60 = v
						v61 = v49
						n12 = 0
						v62 = readServer2(v59, v60, v61, n12)

						if v62 then
							v63 = v54

							v66 = v62
							v67 = v63

							if v48[v66.Ref] then
								v54 = v67
							else
								v48[v66.Ref] = true
								table.insert(v47, v66)
								v54 = v67
							end
						end

						local v86 = table.pack(v54())

						if v86[1] then
							v57 = (v86[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v87 = table.pack(v54())

								if v87[1] then
									v57 = (v87[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					else
						sort2 = table.sort

						fn4 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort2(v47, fn4)
					end
				end

				return v47
			else
				local v85 = List2
				v81 = v84
				v82 = v85
				v41 = v81
				v83 = v82
				if tbl20.Poisoned(v83) then
					v43 = nil
					return v43, "poison"
				end

				if not v83 then
					return nil, v41
				end

				v44 = v83
				tbl22 = {}
				tbl23 = {}
				v45 = tbl20.Sea()
				num = tonumber(v44.at)

				if num then
					v46 = v44
					v47 = tbl22
					v48 = tbl23
					v49 = v45
					n11 = num
					v50 = ipairs
					list = v46.list

					if list then
						v51, v52, v53 = v50(list)
						v54 = __geniter_packed(v51, v52, v53)

						local t148_3009_d1_1 = table.pack(v54())

						if t148_3009_d1_1[1] then
							v57 = (t148_3009_d1_1[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v86 = table.pack(v54())

								if v86[1] then
									v57 = (v86[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end

							sort = table.sort

							fn3 = function(arg2, arg3)
								local players = arg2.Players

								local flag2 = arg3.Players >= arg3.Max
								if players >= arg2.Max == flag2 then
									return arg2.Age < arg3.Age
								end
								return flag2
							end

							sort(v47, fn3)
							return v47
						else
							sort = table.sort
						end
					else
						v70, v71, v72 = v50({})
						v54 = __geniter_packed(v70, v71, v72)

						local v86 = table.pack(v54())

						if v86[1] then
							v57 = (v86[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v87 = table.pack(v54())

								if v87[1] then
									v57 = (v87[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					end

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
					return v47
				else
					v47 = tbl22
					v74 = v44
					v48 = tbl23
					v49 = v45

					v75 = ipairs
					list2 = v74.list

					if list2 then
						tbl24 = list2
						v76 = v75
						n11 = 0
					else
						v76 = v75
						n11 = 0
						tbl24 = {}
					end

					v77, v78, v79 = v76(tbl24)
					v54 = __geniter_packed(v77, v78, v79)

					local v86 = table.pack(v54())

					if v86[1] then
						readServer2 = tbl20.ReadServer
						v59 = (v86[2])[2]
						v60 = v
						v61 = v49
						n12 = 0
						v62 = readServer2(v59, v60, v61, n12)

						if v62 then
							v63 = v54

							v66 = v62
							v67 = v63

							if v48[v66.Ref] then
								v54 = v67
							else
								v48[v66.Ref] = true
								table.insert(v47, v66)
								v54 = v67
							end
						end

						local v87 = table.pack(v54())

						if v87[1] then
							v57 = (v87[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v88 = table.pack(v54())

								if v88[1] then
									v57 = (v88[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					else
						sort2 = table.sort

						fn4 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort2(v47, fn4)
					end
				end

				return v47
			end
		else
			v38 = tbl21
			v38.q = { v }
			local List2, v84 = tbl20.Call("/BF/Servers/List", v38)

			if tbl20.Poisoned(List2) then
				tbl20.Post()
				List, v40 = tbl20.Call("/BF/Servers/List", v38)

				v41 = v40
				v42 = List
				if tbl20.Poisoned(v42) then
					v43 = nil
					return v43, "poison"
				end

				if not v42 then
					return nil, v41
				end

				v44 = v42
				tbl22 = {}
				tbl23 = {}
				v45 = tbl20.Sea()
				num = tonumber(v44.at)

				if num then
					v46 = v44
					v47 = tbl22
					v48 = tbl23
					v49 = v45
					n11 = num
					v50 = ipairs
					list = v46.list

					if list then
						v51, v52, v53 = v50(list)
						v54 = __geniter_packed(v51, v52, v53)

						local t148_3009_d1_1 = table.pack(v54())

						if t148_3009_d1_1[1] then
							v57 = (t148_3009_d1_1[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v85 = table.pack(v54())

								if v85[1] then
									v57 = (v85[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end

							sort = table.sort

							fn3 = function(arg2, arg3)
								local players = arg2.Players

								local flag2 = arg3.Players >= arg3.Max
								if players >= arg2.Max == flag2 then
									return arg2.Age < arg3.Age
								end
								return flag2
							end

							sort(v47, fn3)
							return v47
						else
							sort = table.sort
						end
					else
						v70, v71, v72 = v50({})
						v54 = __geniter_packed(v70, v71, v72)

						local v85 = table.pack(v54())

						if v85[1] then
							v57 = (v85[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v86 = table.pack(v54())

								if v86[1] then
									v57 = (v86[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					end

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
					return v47
				else
					v47 = tbl22
					v74 = v44
					v48 = tbl23
					v49 = v45

					v75 = ipairs
					list2 = v74.list

					if list2 then
						tbl24 = list2
						v76 = v75
						n11 = 0
					else
						v76 = v75
						n11 = 0
						tbl24 = {}
					end

					v77, v78, v79 = v76(tbl24)
					v54 = __geniter_packed(v77, v78, v79)

					local v85 = table.pack(v54())

					if v85[1] then
						readServer2 = tbl20.ReadServer
						v59 = (v85[2])[2]
						v60 = v
						v61 = v49
						n12 = 0
						v62 = readServer2(v59, v60, v61, n12)

						if v62 then
							v63 = v54

							v66 = v62
							v67 = v63

							if v48[v66.Ref] then
								v54 = v67
							else
								v48[v66.Ref] = true
								table.insert(v47, v66)
								v54 = v67
							end
						end

						local v86 = table.pack(v54())

						if v86[1] then
							v57 = (v86[2])[2]
							v58 = tbl20
							str = "ReadServer"

							while true do
								readServer2 = v58[str]
								v59 = v57
								v60 = v
								v61 = v49
								n12 = n11
								v62 = readServer2(v59, v60, v61, n12)

								if v62 then
									v63 = v54

									v66 = v62
									v67 = v63

									if v48[v66.Ref] then
										v54 = v67
									else
										v48[v66.Ref] = true
										table.insert(v47, v66)
										v54 = v67
									end
								end

								local v87 = table.pack(v54())

								if v87[1] then
									v57 = (v87[2])[2]
									v58 = tbl20
									str = "ReadServer"
									continue
								end

								break
							end
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					else
						sort2 = table.sort

						fn4 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort2(v47, fn4)
					end
				end

				return v47
			end

			local v85 = List2
			v81 = v84
			v82 = v85
			v41 = v81
			v83 = v82
			if tbl20.Poisoned(v83) then
				return nil, "poison"
			end

			if not v83 then
				return nil, v41
			end

			v44 = v83
			tbl22 = {}
			tbl23 = {}
			v45 = tbl20.Sea()
			num = tonumber(v44.at)

			if num then
				v46 = v44
				v47 = tbl22
				v48 = tbl23
				v49 = v45
				n11 = num
				v50 = ipairs
				list = v46.list

				if list then
					v51, v52, v53 = v50(list)
					v54 = __geniter_packed(v51, v52, v53)

					local t148_3009_d1_1 = table.pack(v54())

					if t148_3009_d1_1[1] then
						v57 = (t148_3009_d1_1[2])[2]
						v58 = tbl20
						str = "ReadServer"

						while true do
							readServer2 = v58[str]
							v59 = v57
							v60 = v
							v61 = v49
							n12 = n11
							v62 = readServer2(v59, v60, v61, n12)

							if v62 then
								v63 = v54

								v66 = v62
								v67 = v63

								if v48[v66.Ref] then
									v54 = v67
								else
									v48[v66.Ref] = true
									table.insert(v47, v66)
									v54 = v67
								end
							end

							local v86 = table.pack(v54())

							if v86[1] then
								v57 = (v86[2])[2]
								v58 = tbl20
								str = "ReadServer"
								continue
							end

							break
						end

						sort = table.sort

						fn3 = function(arg2, arg3)
							local players = arg2.Players

							local flag2 = arg3.Players >= arg3.Max
							if players >= arg2.Max == flag2 then
								return arg2.Age < arg3.Age
							end
							return flag2
						end

						sort(v47, fn3)
						return v47
					else
						sort = table.sort
					end
				else
					v70, v71, v72 = v50({})
					v54 = __geniter_packed(v70, v71, v72)

					local v86 = table.pack(v54())

					if v86[1] then
						v57 = (v86[2])[2]
						v58 = tbl20
						str = "ReadServer"

						while true do
							readServer2 = v58[str]
							v59 = v57
							v60 = v
							v61 = v49
							n12 = n11
							v62 = readServer2(v59, v60, v61, n12)

							if v62 then
								v63 = v54

								v66 = v62
								v67 = v63

								if v48[v66.Ref] then
									v54 = v67
								else
									v48[v66.Ref] = true
									table.insert(v47, v66)
									v54 = v67
								end
							end

							local v87 = table.pack(v54())

							if v87[1] then
								v57 = (v87[2])[2]
								v58 = tbl20
								str = "ReadServer"
								continue
							end

							break
						end
					end

					sort = table.sort

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
					return v47
				end

				fn3 = function(arg2, arg3)
					local players = arg2.Players

					local flag2 = arg3.Players >= arg3.Max
					if players >= arg2.Max == flag2 then
						return arg2.Age < arg3.Age
					end
					return flag2
				end

				sort(v47, fn3)
				return v47
			else
				v47 = tbl22
				v74 = v44
				v48 = tbl23
				v49 = v45

				v75 = ipairs
				list2 = v74.list

				if list2 then
					tbl24 = list2
					v76 = v75
					n11 = 0
				else
					v76 = v75
					n11 = 0
					tbl24 = {}
				end

				v77, v78, v79 = v76(tbl24)
				v54 = __geniter_packed(v77, v78, v79)

				local v86 = table.pack(v54())

				if v86[1] then
					readServer2 = tbl20.ReadServer
					v59 = (v86[2])[2]
					v60 = v
					v61 = v49
					n12 = 0
					v62 = readServer2(v59, v60, v61, n12)

					if v62 then
						v63 = v54

						v66 = v62
						v67 = v63

						if v48[v66.Ref] then
							v54 = v67
						else
							v48[v66.Ref] = true
							table.insert(v47, v66)
							v54 = v67
						end
					end

					local v87 = table.pack(v54())

					if v87[1] then
						v57 = (v87[2])[2]
						v58 = tbl20
						str = "ReadServer"

						while true do
							v62 = v58[str](v57, v, v49, n11)

							if v62 then
								v63 = v54

								v66 = v62
								v67 = v63

								if v48[v66.Ref] then
									v54 = v67
								else
									v48[v66.Ref] = true
									table.insert(v47, v66)
									v54 = v67
								end
							end

							local v88 = table.pack(v54())

							if v88[1] then
								v57 = (v88[2])[2]
								v58 = tbl20
								str = "ReadServer"
								continue
							end

							break
						end
					end

					sort = table.sort

					fn3 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort(v47, fn3)
					return v47
				else
					sort2 = table.sort

					fn4 = function(arg2, arg3)
						local players = arg2.Players

						local flag2 = arg3.Players >= arg3.Max
						if players >= arg2.Max == flag2 then
							return arg2.Age < arg3.Age
						end
						return flag2
					end

					sort2(v47, fn4)
				end
			end

			return v47
		end
	end

	tbl20.Refind = function(arg)
		local v = nil
		local tbl21 = nil
		local n8 = 3

		while true do
			local n9

			if n8 <= 2 then
				local v37, v38, v39 = v(tbl21)
				local v40 = __geniter_packed(v37, v38, v39)
				local v41 = table.pack(v40())

				if v41[1] then
					local v42 = (v41[2])[2]

					while true do
						if math.abs(v42.First - arg.First) <= 3 then
							return v42
						else
							local v43 = table.pack(v40())
							if v43[1] then
								v42 = (v43[2])[2]
								continue
							end
							break
						end
					end
				end

				n9 = 0
				if n9 <= 0 then
					return
				end
				tbl21 = {}
				n8 = 2
			else
				local v37 = ipairs
				local v38 = tbl20.GetServers(arg.Api)

				if v38 then
					v = v37
					tbl21 = v38
					n8 = 2
				else
					v = v37
					n9 = 1
					if n9 <= 0 then
						break
					end
					tbl21 = {}
					n8 = 2
				end
			end
		end
	end

	tbl20.Resolve = function(arg)
		local ref = arg.Ref
		local listedAt = arg.ListedAt
		local ref2, tbl21, Join, v, j, v37

		if tick() - listedAt > 100 then
			local v38 = tbl20.Refind(arg)
			if not v38 then
				return nil, "gone"
			end
			ref2 = v38.Ref
			tbl21 = { s = ref2, u = tostring(Players.LocalPlayer.UserId), pn = Players.LocalPlayer.DisplayName }
			local Join2, v39 = tbl20.Call("/BF/Servers/Join", tbl21, ref2)

			if v39 == "premium" then
				tbl11.Notify("Server Joining", tbl20.Why("premium"), 5)
				task.wait(math.clamp(11 - arg.Age, 1, 11))
				Join, v = tbl20.Call("/BF/Servers/Join", tbl21, ref2)
				j = Join
				v37 = v
				j = j and j.j
			else
				j = Join2
				v37 = v39
				j = j and j.j
			end
		else
			ref2 = ref
			tbl21 = { s = ref2, u = tostring(Players.LocalPlayer.UserId), pn = Players.LocalPlayer.DisplayName }
			local Join2, v38 = tbl20.Call("/BF/Servers/Join", tbl21, ref2)

			if v38 == "premium" then
				tbl11.Notify("Server Joining", tbl20.Why("premium"), 5)
				task.wait(math.clamp(11 - arg.Age, 1, 11))
				Join, v = tbl20.Call("/BF/Servers/Join", tbl21, ref2)
				j = Join
				v37 = v
				j = j and j.j
			else
				j = Join2
				v37 = v38
				j = j and j.j
			end
		end

		return j, v37
	end

	tbl10.ReadJson = function(arg)
		if isfile(arg) then
			local ok, result = pcall(HttpService.JSONDecode, HttpService, readfile(arg))

			if not ok then
				return
			end

			local v = result
			if type(v) ~= "table" then
				return
			end
			return v
		end
	end

	tbl10.Save = function(arg, arg2)
		if arg then
			tbl9[arg] = arg2
		end

		if not isfolder(tbl.ConfigFolder) then
			makefolder(tbl.ConfigFolder)
		end

		writefile(tbl.ConfigFolder .. "/" .. Players.LocalPlayer.Name .. "-Gay.json", HttpService:JSONEncode(tbl9))
	end

	tbl10.Blacklist = function(arg)
		if table.find(tbl10.JobIds, arg) then
			return
		end
		table.insert(tbl10.JobIds, arg)

		while #tbl10.JobIds > tbl.BlacklistLimit do
			table.remove(tbl10.JobIds, 1)
		end

		writefile(tbl.BlacklistFile, HttpService:JSONEncode(tbl10.JobIds))
	end

	tbl11.Remote = function(...)
		local commF = ReplicatedStorage.Remotes.CommF_
		local v = commF
		local invokeServer = commF.InvokeServer
		local v37 = table.pack(...)
		v37.n = 1 + v37.n
		table.move(v37, 1, v37.n, 2, v37)
		v37[1] = v
		return invokeServer(table.unpack(v37, 1, v37.n))
	end

	tbl11.Notify = function(arg, arg2, arg3)
		local flag = false

		while not flag do
			tbl11.UI:Notify({
				Title = arg,
				Content = tostring(arg2),
				Icon = tbl.NotifyIcon,
				IconThemed = true,
				Duration = arg3 or 5,
			})

			flag = true
		end
	end

	tbl11.JoinTeam = function()
		while not Players.LocalPlayer.Team do
			local v = pcall
			local remote = tbl11.Remote
			local team = getgenv().Team
			local v37, v38, str

			if team then
				v37 = v
				v38 = remote
				str = "SetTeam"
			else
				v37 = v
				v38 = remote
				str = "SetTeam"
				team = "Marines"
			end

			v37(v38, str, team)
			task.wait(1)
		end
	end

	tbl11.QueueOnTeleport = function(arg)
		local flag = arg ~= Enum.TeleportState.Started
		if flag then
			return
		end

		if type(flag) ~= "thread" and not tbl9["Auto Execute Script"] then
			return
		end

		if tbl11.Queued then
			return
		end

		if type(queue_on_teleport) ~= "function" then
			return
		end

		if type(getgenv().NightHopLoader) ~= "string" then
			return
		end
		tbl11.Queued = true
		queue_on_teleport(getgenv().NightHopLoader)
	end

	tbl12.GetItems = function()
		local n8 = 3106098199
		local n9 = 606057013
		local n10 = 795753369
		local updated = tbl12.Updated
		if tick() - updated < 2 then
			return tbl12.Items
		end
		local service = tbl12.Service
		local v = bit32.band(n8, n10)

		if not service.IsInitialized then
			return tbl12.Items
		end

		local tbl21 = {}
		local tbl22 = {}
		local v37, v38, v39 = pairs(tbl12.Service:GetItems(tbl12.Keys.MASTERY))
		local n11 = n9 - v
		local v40 = __geniter_packed(v37, v38, v39)
		local v41 = table.pack(v40())

		if v41[1] then
			local v42 = (v41[2])[2]

			while true do
				tbl22[v42.ItemId] = v42.Value
				local v43 = table.pack(v40())

				if v43[1] then
					v42 = (v43[2])[2]
				else
					break
				end
			end
		end

		local v42 = tbl22
		local v43 = tbl21
		local v44, v45, v46 = pairs(tbl12.Service:GetItems(tbl12.Keys.QUANTITY))
		local v47 = __geniter_packed(v44, v45, v46)

		local v50

		while true do
			local v51 = table.pack(v47())

			if not v51[1] then
				break
			end

			local v52 = (v51[2])[2]
			local exitTo = nil

			while true do
				local v53 = pcall
				local n14 = n11 + 292160393

				local function fn3()
					local v54 = nil
					local n15 = 0
					local flag = true

					while true do
						if flag then
							v54 = tbl12.ItemId.getDataFromId(v52.ItemId)

							if n14 + 47443440 == 16707468 then
								n15 = 1
								flag = false
							else
								n15 = 2
								flag = false
							end

							continue
						end

						if n15 <= 1 then
							n14 = bit32.bxor(n14, 2068712579)
							n15 = 2
							flag = false
							continue
						end

						break
					end

					return v54:unwrap()
				end

				local v54 = bit32.bxor(n10, 779944198)
				n14 = bit32.bxor(n14, v54)
				local v55
				v55, v50 = v53(fn3)

				if v55 then
					exitTo = 1
					break
				else
					local v56 = table.pack(v47())
					if v56[1] then
						v52 = (v56[2])[2]
						continue
					end
					break
				end
			end

			if exitTo == 1 then
				local v53 = v47

				local v58 = v50
				local v59 = v53

				if v58 then
					local storageKey = v58.StorageKey
					local tbl23 = {}
					local count = v52.Value
					local v64, v65, v66, v67, v68

					if count then
						local v69 = v59

						v64 = storageKey
						v65 = tbl23
						v66 = v69

						v65.Count = count
					else
						local v69 = v59

						v64 = storageKey
						v65 = tbl23
						v66 = v69

						v65.Count = 0
					end

					v65.Type = v58.Type
					local v69 = v42[v52.ItemId]
					local v70 = bit32.bxor(n10, 4294967295)
					local v71, v72, v73, v74, v75, n14, n15

					if v69 then
						v71 = v64
						v72 = v65
						v73 = v66

						v72.Mastery = v69
					else
						v71 = v64
						v72 = v65
						v73 = v66

						v72.Mastery = 0
					end

					v43[v71] = v72
					n10 = v70 + 1591506739
					v47 = v73
				else
					v47 = v59
				end

				continue
			end

			break
		end

		tbl12.Items = v43
		tbl12.Updated = tick()
		return v43
	end

	tbl12.GetItem = function(arg)
		local v = tbl12.GetItems()[arg]

		if v then
			local v37 = v
			if v37.Count < 1 then
				return
			end
			return v37
		end
	end

	tbl12.FindTool = function(arg)
		local flag = true

		while flag do
			local localPlayer = Players.LocalPlayer

			for _, v in ipairs({ localPlayer.Backpack, localPlayer.Character }) do
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("Tool") and child.Name:find(arg, 1, true) then
						return child
					end
				end
			end

			flag = false
		end
	end

	tbl12.HasLegendaryItem = function()
		for _, legendaryItem in ipairs(tbl.LegendaryItems) do
			if tbl12.FindTool(legendaryItem) then
				return true
			end
		end

		return false
	end

	tbl12.FirstMissing = function(arg)
		local flag = true

		while flag do
			for _, v in ipairs(arg) do
				if tbl12.GetItem(v) then
					continue
				end
				return v
			end

			flag = false
		end
	end

	tbl12.FirstUnmastered = function(arg)
		local flag = false

		while true do
			if flag then
				return
			else
				local v, v37, v38 = ipairs(arg)
				local v39 = __geniter_packed(v, v37, v38)

				while true do
					local v40 = table.pack(v39())

					if not v40[1] then
						break
					end

					local v41 = (v40[2])[2]
					local masteryNeeded = tbl.MasteryNeeded
					if tbl12.GetItem(v41).Mastery < masteryNeeded then
						return v41
					end
				end

				flag = true
			end
		end
	end

	tbl12.EquipTool = function(arg)
		local localPlayer = Players.LocalPlayer

		if localPlayer.Character then
			local v = localPlayer
			local humanoid = v.Character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				local v37 = v.Backpack:FindFirstChild(arg)
				if not v37 then
					return
				end

				humanoid:EquipTool(v37)
				return
			end
		end
	end

	local function equipWeapon(arg)
		local localPlayer = Players.LocalPlayer
		local character = localPlayer.Character
		local v, humanoid

		if character then
			v = localPlayer
			humanoid = v.Character:FindFirstChildOfClass("Humanoid")
		else
			v = localPlayer
			humanoid = character
		end

		if humanoid then
			local v37, v38, v39 = ipairs(v.Backpack:GetChildren())
			local v40 = __geniter_packed(v37, v38, v39)
			local v41 = table.pack(v40())

			if v41[1] then
				local v42 = (v41[2])[2]

				while true do
					if v42:IsA("Tool") and v42.ToolTip == arg then
						humanoid:EquipTool(v42)
						return
					end

					local v43 = table.pack(v40())
					if v43[1] then
						v42 = (v43[2])[2]
						continue
					end
					break
				end
			end

			return
		end
	end

	tbl12.EquipWeapon = equipWeapon

	tbl13.IsAlive = function(arg)
		arg = arg and arg:FindFirstChildOfClass("Humanoid")
		return arg ~= nil and arg.Health > 0
	end

	tbl13.Find = function(arg)
		if arg then
			local tbl21 = tbl.BossGroups[arg] or { arg }
			local v, v38, v39 = ipairs({ Workspace:FindFirstChild("Enemies"), ReplicatedStorage })
			local v40 = __geniter_packed(v, v38, v39)

			while true do
				local v43 = table.pack(v40())

				if not v43[1] then
					break
				end

				local v44 = (v43[2])[2]
				local v45 = ipairs
				local v46, children, v47, v48, v49

				if v44 then
					local v51 = v40

					v46 = v45
					children = v44:GetChildren()
					v47 = v51
				else
					local v50 = v40

					v46 = v45
					children = v44
					v47 = v50
				end

				children = children or {}
				local v50, v51, v52 = v46(children)
				v40 = v47

				local v53 = __geniter_packed(v50, v51, v52)
				local v54 = table.pack(v53())

				if v54[1] then
					local v55 = (v54[2])[2]

					while true do
						if v55:IsA("Model") and table.find(tbl21, v55.Name) and tbl13.IsBoss(v55) then
							return v55
						end

						local v56 = table.pack(v53())
						if v56[1] then
							v55 = (v56[2])[2]
							continue
						end
						break
					end
				end
			end

			return
		end
	end

	tbl13.IsBoss = function(arg)
		if not arg.Parent then
			return false
		end

		if arg:FindFirstChild("VehicleSeat") then
			return false
		end
		return arg:FindFirstChild("HumanoidRootPart") ~= nil and tbl13.IsAlive(arg)
	end

	tbl13.StatusText = function()
		local tbl21 = {}
		local v, v38, v39 = ipairs(tbl.Bosses)
		local v40 = __geniter_packed(v, v38, v39)

		while true do
			local v43 = table.pack(v40())

			if not v43[1] then
				break
			end

			local v44 = (v43[2])[2]
			local insert = table.insert
			local v45 = tbl13.Find(v44)
			local v46, str, v47, v48, v49

			if v45 then
				local v50 = v40

				v46 = insert
				str = " 🟢"
				v47 = v50
			else
				local v50 = v40

				v46 = insert
				str = v45
				v47 = v50
			end

			str = str or " 🔴"
			v46(tbl21, v44 .. str)
			v40 = v47
		end

		return table.concat(tbl21, "\n")
	end

	tbl14.GetRoot = function()
		local character = nil
		local n8 = 0
		local flag = true

		while true do
			if flag then
				character = Players.LocalPlayer.Character

				if character then
					n8 = 1
					flag = false
				else
					n8 = 2
					flag = false
				end

				continue
			end

			if n8 <= 1 then
				character = character:FindFirstChild("HumanoidRootPart")
				n8 = 2
				flag = false
				continue
			end

			break
		end

		return character
	end

	tbl14.GetDistance = function(arg, arg2)
		local v = nil
		local n8 = 0
		local flag = true

		while true do
			if flag then
				local v38 = arg2
				local v39 = v
				local v40 = v38

				if n8 <= 0 then
					local v41 = v39
					arg2 = v40
					v = v41
					local v42 = tbl14.GetRoot()

					if v42 then
						v = v42
						n8 = 4
						flag = false
					else
						n8 = 3
						flag = false
					end

					continue
				end

				local v41 = v39
				local v42 = v40
				v = v41
				if n8 <= 1 then
					return v42
				end
				arg2 = v42.Magnitude
				n8 = 1
				flag = true
			else
				local v38 = arg2
				local v39 = v
				local v40 = v38
				if n8 <= 3 then
					break
				end
				local v41 = v39
				local n9 = v40
				v = v41

				if n8 <= 4 then
					local n10 = v.Position - arg

					if n9 then
						local v42 = v
						local v43 = n10
						local v44 = v42
						n9 = 5
						local v45 = v44
						local v46 = v43
						v = v45
						n10 = v46
					end

					if n9 then
						local v42 = n9
						arg2 = n10
						n8 = v42
						flag = n8 <= 2
					else
						arg2 = n10
						n8 = 2
						flag = true
					end

					continue
				else
					arg2 = Vector3.new(n9.X, 0, n9.Z)
					n8 = 2
				end

				flag = true
			end
		end

		return math.huge
	end

	tbl14.Hold = function(arg)
		local head = arg:FindFirstChild("Head")

		if head then
			local v = head

			if not v:FindFirstChild("BodyVelocity") then
				local bodyVelocity = Instance.new("BodyVelocity")
				bodyVelocity.Velocity = Vector3.zero
				bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
				bodyVelocity.P = 1500
				bodyVelocity.Parent = v
			end
		end

		local v, v38, v39 = ipairs(arg:GetChildren())
		local v40 = __geniter_packed(v, v38, v39)
		local v41 = table.pack(v40())

		if v41[1] then
			local v42 = (v41[2])[2]

			while true do
				if v42:IsA("BasePart") then
					v42.CanCollide = false
				end

				local v43 = table.pack(v40())
				if v43[1] then
					v42 = (v43[2])[2]
					continue
				end
				break
			end
		end
	end

	tbl14.NearestEntrance = function(arg)
		local v = tbl.SeaIndex[Workspace:GetAttribute("MAP")]

		if v then
			local v39 = v

			if v39 == 3 and not tbl12.GetItem("Valkyrie Helm") then
				return
			end

			local v40, v41, v42 = pairs(tbl.Entrances[v39])
			local huge = math.huge
			local v43 = nil
			local v44 = nil
			local v45 = __geniter_packed(v40, v41, v42)
			local magnitude

			while true do
				local v46 = table.pack(v45())

				if not v46[1] then
					break
				end

				local v47 = (v46[2])[1]
				local v48 = (v46[2])[2]
				local exitTo = nil

				while true do
					magnitude = (v48 - arg).Magnitude

					if magnitude < huge then
						exitTo = 1
						break
					else
						local v49 = table.pack(v45())

						if v49[1] then
							v47 = (v49[2])[1]
							v48 = (v49[2])[2]
							continue
						end

						break
					end
				end

				if exitTo == 1 then
					huge = magnitude
					v43 = v48
					v44 = v47
					continue
				end

				break
			end

			return v43, v44
		end
	end

	tbl14.LeaveTemple = function(arg)
		local v = arg

		if tbl.SeaIndex[Workspace:GetAttribute("MAP")] ~= 3 then
			return false
		end

		local templeCenter = tbl.TempleCenter
		local position = v.Position

		if (templeCenter - position).Magnitude <= 3000 then
			return false
		end

		if tbl14.GetDistance(tbl.TempleCenter) > 3000 then
			return false
		end

		if tbl14.GetDistance(tbl.TempleExit.Position) > 10 then
			tbl14.MoveTo(tbl.TempleExit)
			return true
		end
		tbl11.Remote("RaceV4Progress", "Check")

		tbl11.Remote("RaceV4Progress", "TeleportBack")
		task.wait(0.5)
		return true
	end

	tbl14.UseEntrance = function(arg, arg2)
		local v = arg2
		local v40 = arg
		if v < tbl.EntranceRange then
			return false
		end
		local now = os.clock()

		local entranceOffUntil = tbl14.EntranceOffUntil
		local flag

		if entranceOffUntil then
			flag = now < entranceOffUntil
		else
			flag = now < 0
		end

		if flag then
			return false
		end
		local v42 = tbl14.GetRoot()

		if not v42 then
			return false
		end

		local v43 = v42

		if tbl14.EntranceAt then
			local entranceAt = tbl14.EntranceAt
			if os.clock() - entranceAt < 2.5 then
				return true
			end
			local magnitude = (v43.Position - tbl14.EntranceFrom).Magnitude

			tbl14.EntranceAt = nil
			if not (magnitude > 100) then
				tbl14.EntranceOffUntil = os.clock() + 60
				return false
			end
		end

		local v44, v45 = tbl14.NearestEntrance(v40)

		if not v44 then
			return false
		end

		local v46 = v44
		local v47 = v45
		if (v46 - v40).Magnitude + tbl.InstantRange > v then
			return false
		end
		local v48 = v43
		local v49 = v47
		local v50 = tbl14
		local v51 = tbl14
		local position = v48.Position
		v50.EntranceAt = os.clock()
		v51.EntranceFrom = position
		local v52 = v49
		local v53 = tbl14
		local v54 = v46
		local v55 = v52
		v53.CancelTween()
		local remote = tbl11.Remote
		local flag2 = v55 == "Great Tree"
		local v56, str, templeEntrance, v57

		if flag2 then
			v56 = remote
			local v58 = v54
			str = "requestEntrance"
			templeEntrance = tbl.TempleEntrance
			v57 = v58
		else
			local v58 = v54
			v56 = remote
			str = "requestEntrance"
			templeEntrance = flag2
			v57 = v58
		end

		v56(str, templeEntrance or v57)
		return true
	end

	local function fn3(arg)
		local RunService2 = game:GetService("RunService")
		local Players2 = game:GetService("Players")
		local genv = getgenv()
		local v = nil

		local tbl21 = {
			Enum.HumanoidStateType.Freefall,
			Enum.HumanoidStateType.FallingDown,
			Enum.HumanoidStateType.Ragdoll,
			Enum.HumanoidStateType.Swimming,
			Enum.HumanoidStateType.Seated,
			Enum.HumanoidStateType.Jumping,
		}

		local function fn4(arg2)
			local flag = type(arg2) == "number" and arg2 == arg2
			return flag and math.abs(arg2) < math.huge
		end

		local function fn5(arg2)
			local str = "Vector3"
			return typeof(arg2) == str and fn4(arg2.X) and fn4(arg2.Y) and fn4(arg2.Z) and fn4(arg2.Magnitude)
		end

		local function fn6(arg2)
			local v40 = arg2
			local kind = typeof(v40)
			local localPlayer = Players2.LocalPlayer
			if kind == "CFrame" then
				return v40.Position, false
			end
			local v41 = kind
			local v42 = localPlayer
			if v41 == "Vector3" then
				return v40, false
			end

			if v41 ~= "Instance" then
				return nil, false, "Move Failed: Invalid Target"
			end

			if v40 == v42 then
				return nil, false, "Move Failed: Self Target"
			end

			if v42 and v42.Character then
				if v40 == v42.Character then
					return nil, false, "Move Failed: Self Target"
				end

				if v40:IsDescendantOf(v42.Character) then
					return nil, false, "Move Failed: Self Target"
				end
			end

			if v40:IsA("Player") then
				if v40.Parent ~= Players2 then
					return nil, true, "Move Paused: Target Unavailable"
				end
				local character = v40.Character
				if not character then
					return nil, true, "Move Paused: Target Character Unavailable"
				end
				v40 = character
			end

			if not v40:IsDescendantOf(workspace) then
				return nil, false, "Move Paused: Target Unavailable"
			end

			if v40:IsA("BasePart") then
				local model = v40:FindFirstAncestorOfClass("Model")
				local humanoid = model and model:FindFirstChildOfClass("Humanoid")

				if humanoid then
					local health = humanoid.Health

					if health <= 0 then
						return nil, true, "Move Paused: Target Dead"
					end
				end

				return v40.Position, humanoid ~= nil
			end

			if not v40:IsA("Model") then
				return nil, false, "Move Failed: Invalid Target"
			end

			local humanoid = v40:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = v40:FindFirstChild("HumanoidRootPart")

			if humanoid then
				local v43 = humanoidRootPart
				if humanoid.Health <= 0 then
					return nil, true, "Move Paused: Target Dead"
				end

				if not v43 then
					return nil, true, "Move Paused: Target Root Unavailable"
				end

				if v43:IsA("BasePart") then
					return v43.Position, true
				end
				return nil, true, "Move Paused: Target Root Unavailable"
			end

			if v40:FindFirstChildWhichIsA("BasePart", true) then
				return v40:GetPivot().Position, false
			end
			return nil, false, "Move Paused: Target Empty"
		end

		local n12 = 63618727

		local function fn7(arg2)
			local n13 = 2850494061

			local v40 = arg2
			local str = nil

			local function fn8(arg3, arg4, ...)
				local v41 = pcall
				local v42 = table.pack(...)
				v42.n = 1 + v42.n
				table.move(v42, 1, v42.n, 2, v42)
				v42[1] = arg3

				if not v41(table.unpack(v42, 1, v42.n)) then
					str = "Move Cleanup Failed: Restore Error"
				end

				return (bit32.bxor(arg4, 508598322))
			end

			local cs = v40.cs

			local v41 = __geniter_packed(cs, nil, nil)
			local v42 = table.pack(v41())

			if v42[1] then
				local v43 = (v42[2])[2]

				while true do
					local flag = bit32.bxor(fn8(v43.Disconnect, 194105083, v43), 179070917) == 326331158
					local v44 = table.pack(v41())

					if v44[1] then
						v43 = (v44[2])[2]
					else
						break
					end
				end
			end

			local clear = table.clear
			local v43 = bit32.band(n13, n12)
			clear(v40.cs)
			local v44 = __geniter_packed({ "ao", "lv", "at" }, nil, nil)
			local v45

			while true do
				local v46 = table.pack(v44())

				if not v46[1] then
					break
				end

				local v47 = (v46[2])[2]
				local exitTo = nil

				while true do
					v45 = v40[v47]

					if v45 then
						exitTo = 1
						break
					else
						local v48 = table.pack(v44())
						if v48[1] then
							v47 = (v48[2])[2]
							continue
						end
						break
					end
				end

				if exitTo == 1 then
					fn8(v45.Destroy, 194105083, v45)
					v40[v47] = nil
					continue
				end

				break
			end

			local v46 = __geniter_packed(v40.pc, nil, nil)
			local v47 = table.pack(v46())

			if v47[1] then
				local v48 = (v47[2])[1]
				local v49 = (v47[2])[2]

				while true do
					local n17 = 391101384

					local function fn9()
						local exitTo = nil
						local v50, str2, v51

						while true do
							v50 = v48
							local n18 = n17 == 302364151 and 2

							if n18 then
								local v52 = n18
								str2 = "CanCollide"
								v51 = v52

								if not (v51 <= 1) then
									exitTo = 1
									break
								end

								if v51 <= 0 then
									continue
								else
									exitTo = 2
									break
								end
							end

							break
						end

						if exitTo ~= 1 then
							if exitTo == 2 then
								v48.CanCollide = v49
								return
							elseif not v50.CanCollide then
								v48.CanCollide = v49
								return
							end

							return
						end

						if v51 <= 2 then
							n17 = bit32.bxor(n17, 779953605)

							if not v50[str2] then
								v48.CanCollide = v49
							end
						elseif v51 <= 3 then
							if v50[str2] then
								return
							end

							v48.CanCollide = v49
							return
						end
					end

					n17 = 397878414
					fn8(fn9, 194105083)
					local v50 = table.pack(v46())

					if not v50[1] then
						break
					end

					v48 = (v50[2])[1]
					v49 = (v50[2])[2]
				end
			end

			table.clear(v40.pc)
			local h = v40.h

			if h then
				local function fn9()
					if not h.AutoRotate then
						h.AutoRotate = v40.ar
					end
				end

				fn8(fn9, 194105083)

				local function fn10()
					local v48 = h

					if not v48.PlatformStand then
						h.PlatformStand = v40.pl
					end
				end

				fn8(fn10, 194105083)

				for k, v48 in v40.hs do
					local n19 = 105856278

					local function fn11()
						local stateEnabled = h:GetStateEnabled(k)

						if bit32.bxor(n19, 458723982) ~= 390317022 then
							n19 = bit32.bxor(n19, 617828555)
						end

						if not stateEnabled then
							h:SetStateEnabled(k, v48)
						end
					end

					n19 = bit32.bxor(n19, v43 - 4287144955)
					fn8(fn11, 194105083)
				end
			end

			table.clear(v40.hs)
			v40.c = nil
			v40.h = nil
			v40.r = nil
			v40.q = nil

			return str == nil, str
		end

		n12 = 234625107

		local function fn8(arg2, arg3, arg4)
			if not arg2.on then
				return arg2.st ~= "Error", arg2.er
			end

			arg2.on = false

			if arg2.cn then
				arg2.cn:Disconnect()
				arg2.cn = nil
			end

			local v41, v42 = fn7(arg2)
			local str, str2, v43, v44

			if v41 then
				local v45 = v41
				local v46 = v42
				str = "st"
				str2 = "er"
				v43 = v45
				v44 = v46
			else
				local v45 = v41
				local v46 = v42
				arg3 = v41
				str = "st"
				str2 = "er"
				v43 = v45
				v44 = v46
			end

			arg3 = arg3 or "Error"
			arg4 = v44 or arg4
			arg2[str] = arg3
			arg2[str2] = arg4

			if genv.__BFCustomTween == arg2.hd then
				genv.__BFCustomTween = nil
			end

			if arg2.st == "Error" then
				warn(arg2.er)
			end

			return v43, arg2.er
		end

		local function fn9(arg2, arg3)
			if arg3:IsA("BasePart") then
				if not arg3:IsDescendantOf(arg2.c) then
					return
				end

				local flag = arg2.pc[arg3] == nil

				if flag then
					arg2.pc[arg3] = arg3.CanCollide
				end

				arg3.CanCollide = false
				return
			end
		end

		local function fn10(arg2, arg3, arg4, arg5)
			local v41 = arg2
			local v42 = arg3
			local v43 = arg4
			local v44 = arg5
			local autoRotate = v43.AutoRotate
			local platformStand = v43.PlatformStand
			v41.c = v42
			v41.h = v43
			v41.r = v44
			v41.ar = autoRotate
			v41.pl = platformStand
			local v45 = v43

			for _, v46 in tbl21 do
				v41.hs[v46] = v45:GetStateEnabled(v46)
				v45:SetStateEnabled(v46, false)
			end

			v45.AutoRotate = false
			v45.PlatformStand = false
			v45:Move(Vector3.zero, false)
			v45:ChangeState(Enum.HumanoidStateType.Running)
			local lookVector = v44.CFrame.LookVector

			local n19 = lookVector * Vector3.new(1, 0, 1)
			local v52 = fn5(n19)
			local v53, str, flag

			if v52 then
				v53 = n19
				str = "f"
				flag = v53.Magnitude > 0.001
			else
				v53 = n19
				str = "f"
				flag = v52
			end

			v41[str] = flag and v53.Unit or Vector3.new(0, 0, -1)
			v41.at = Instance.new("Attachment")

			local at = v41.at
			v41.at.Name = "BFCT_Attachment"
			at.Parent = v44
			v41.lv = Instance.new("LinearVelocity")
			local lv = v41.lv
			local at2 = v41.at
			v41.lv.Name = "BFCT_LinearVelocity"
			lv.Attachment0 = at2
			local lv2 = v41.lv
			local vector = Enum.VelocityConstraintMode.Vector
			v41.lv.RelativeTo = Enum.ActuatorRelativeTo.World
			lv2.VelocityConstraintMode = vector
			local lv3 = v41.lv
			local lv4 = v41.lv
			local lv5 = v41.lv
			lv3.ForceLimitsEnabled = false
			lv4.VectorVelocity = Vector3.zero
			lv5.Parent = v44
			v41.ao = Instance.new("AlignOrientation")
			local ao = v41.ao
			local ao2 = v41.ao
			local at3 = v41.at
			ao.Name = "BFCT_AlignOrientation"
			ao2.Attachment0 = at3
			local ao3 = v41.ao
			v41.ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
			ao3.RigidityEnabled = true
			local ao4 = v41.ao
			v41.ao.CFrame = CFrame.lookAt(Vector3.zero, v41.f)
			ao4.Parent = v44
			local cs = v41.cs
			local n21 = #v41.cs + 1
			local descendantAdded = v42.DescendantAdded
			local v54 = descendantAdded
			local connect = descendantAdded.Connect

			local function fn11(arg6)
				if v41.on then
					if v41.c ~= v42 then
						return
					end

					if not pcall(fn9, v41, arg6) then
						fn8(v41, "Error", "Move Failed: Noclip Update Error")
					end

					return
				end
			end

			cs[n21] = connect(v54, fn11)
			local descendants, v56, v57 = v42:GetDescendants()
			local v58 = __geniter_packed(descendants, v56, v57)
			local v59 = table.pack(v58())

			if v59[1] then
				local v60 = (v59[2])[2]

				while true do
					fn9(v41, v60)
					local v61 = table.pack(v58())

					if v61[1] then
						v60 = (v61[2])[2]
					else
						break
					end
				end
			end
		end

		local function fn11(y, m)
			local G, Z, j, X, F, R, P, U, e = 102, y, m
			while true do
				if G <= 57 then
					if G <= 28 then
						if G <= 13 then
							if G <= 6 then
								if G <= 2 then
									if G <= 0 then
										y = Z.q
										if y then
											G, F = 2, "q"
										else
											G, F, P = 28, "q", y
										end
									elseif G <= 1 then
										Z.us = os.clock()
										local y = F.SeatPart:FindFirstChild("SeatWeld")
										F.Sit = false
										if y then
											G, P = 58, y
										else
											G = 94
										end
									else
										G, P = 28, Z.sm > 0
									end
								elseif G <= 4 then
									if G <= 3 then
										local y = CFrame.lookAt(
											Vector3.new(0.0, 0.0, 0.0),
											Z.f,
											(Vector3.new(0.0, 1.0, 0.0))
										) + X
										Z.lv.VectorVelocity, Z.ao.CFrame = Vector3.new(0.0, 0.0, 0.0), y.Rotation
										R.AssemblyLinearVelocity, R.AssemblyAngularVelocity =
											Vector3.new(0.0, 0.0, 0.0), Vector3.new(0.0, 0.0, 0.0)
										R.CFrame = y
										Z.lc = X
										G = Z.q and 67 or 6
									else
										G, P = 83, Z.q:Lerp(X, 1 - math.exp(-j / Z.sm))
									end
								elseif G <= 5 then
									G, X = 42, "Arrived"
								else
									return
								end
							elseif G <= 9 then
								if G <= 7 then
									G = U and 98 or 89
								elseif G <= 8 then
									fn8(Z, "Error", "Move Failed: Controller Removed")
									return
								else
									R.CFrame = R.CFrame + Vector3.new(0, 8, 0)
									G = 23
								end
							elseif G <= 11 then
								if G <= 10 then
									G, U = 111, Z.c ~= X
								else
									G = F.SeatPart and 44 or 45
								end
							elseif G <= 12 then
								fn8(Z, "Error", j)
								return
							else
								fn8(Z, "Error", "Move Failed: Invalid Position")
								return
							end
						elseif G <= 20 then
							if G <= 16 then
								if G <= 14 then
									local y = X + P(U, F, 0)
									if fn5(y) then
										G, X = 0, y
									else
										G = 57
									end
								elseif G <= 15 then
									return
								elseif e then
									G, F = 97, e
								else
									G = 39
								end
							elseif G <= 18 then
								if G <= 17 then
									return
								else
									G = Z.ao and 112 or 8
								end
							elseif G <= 19 then
								Z.st = "WaitingForCharacter"
								Z.er = "Move Paused: Character Unavailable"
								return
							else
								G, F = 40, (X:FindFirstChildOfClass("Humanoid"))
							end
						elseif G <= 24 then
							if G <= 22 then
								if G <= 21 then
									local y = P <= F
									if y then
										G = 35
									else
										G, X = 35, y
									end
								else
									G = fn5(Z.lc) and 90 or 62
								end
							elseif G <= 23 then
								G = 45
							else
								local y, x = X - R.Position, F * j
								local u = y.Magnitude
								if fn4(u) then
									G, j, F, P = 21, y, x, u
								else
									G = 68
								end
							end
						elseif G <= 26 then
							if G <= 25 then
								G, U = 7, Z.h ~= F
							else
								G = fn5(R.Position) and 114 or 110
							end
						elseif G <= 27 then
							F:ChangeState(Enum.HumanoidStateType.Running)
							G = 78
						else
							G = P and 4 or 83
						end
					elseif G <= 42 then
						if G <= 35 then
							if G <= 31 then
								if G <= 29 then
									if P then
										G, P = 103, F
									else
										G = 103
									end
								elseif G <= 30 then
									fn10(Z, X, F, R)
									Z.lc = nil
									G = 31
								else
									local y = Z.at
									local D = not y
									if y then
										G = 56
									else
										G, P = 63, D
									end
								end
							elseif G <= 33 then
								if G <= 32 then
									m = math.min(j, 0.1)
									local y = Players2.LocalPlayer
									G, j, X = y and 38 or 54, m, y
								else
									G = Z.lv.Parent ~= R and 80 or 18
								end
							elseif G <= 34 then
								local y = not P
								if P then
									G = 10
								else
									G, U = 111, y
								end
							else
								G = X and 95 or 87
							end
						elseif G <= 38 then
							if G <= 36 then
								G = (R.Position - Z.rb).Magnitude > 50 and 59 or 49
							elseif G <= 37 then
								Z.f = j.Unit
								G = 3
							else
								G, X = 54, X.Character
							end
						elseif G <= 40 then
							if G <= 39 then
								G = F and 100 or 97
							elseif X then
								G = 77
							else
								G, R = 66, X
							end
						elseif G <= 41 then
							G = P and 96 or 19
						else
							G = X and 91 or 84
						end
					elseif G <= 49 then
						if G <= 45 then
							if G <= 43 then
								G = P - U > 0.5 and 74 or 23
							elseif G <= 44 then
								local y, p = os.clock(), tbl14.SailBeat
								if p then
									G, P, U = 43, y, p
								else
									G, P = 51, y
								end
							elseif X then
								G = 53
							else
								G, P = 29, X
							end
						elseif G <= 47 then
							if G <= 46 then
								G, P = 34, not F.SeatPart
							else
								local y = R.Position
								Z.q = nil
								Z.st = "WaitingForTarget"
								Z.er = P
								G, X = 48, y
							end
						elseif G <= 48 then
							G = Z.lc and 22 or 62
						else
							Z.rbn = Z.rbn + 1
							G = Z.rbn > 3 and 108 or 62
						end
					elseif G <= 53 then
						if G <= 51 then
							if G <= 50 then
								G, P = 106, F.Health > 0
							else
								G, U = 43, 0
							end
						elseif G <= 52 then
							G = P and 82 or 33
						else
							G, P = 29, X:IsDescendantOf(workspace)
						end
					elseif G <= 55 then
						if G <= 54 then
							if X then
								G = 20
							else
								G, F = 40, X
							end
						else
							G = genv.__BFCustomTween ~= Z.hd and 75 or 93
						end
					elseif G <= 56 then
						G, P = 63, Z.at.Parent ~= R
					else
						fn8(Z, "Error", "Move Failed: Invalid Offset")
						return
					end
				elseif G <= 86 then
					if G <= 71 then
						if G <= 64 then
							if G <= 60 then
								if G <= 58 then
									P:Destroy()
									G = 94
								elseif G <= 59 then
									Z.rb = R.Position
									Z.rbn = 1
									G = 62
								else
									G, F = 24, Z.sp
								end
							elseif G <= 62 then
								if G <= 61 then
									Z[F] = X
									local y = Z.q
									Z.er = nil
									G, X = 48, y
								else
									local y = Z.slow
									if y then
										G = 105
									else
										G, F = 71, y
									end
								end
							elseif G <= 63 then
								G = P and 52 or 115
							else
								fn8(Z, "Error", "Move Failed: Controller Removed")
								return
							end
						elseif G <= 67 then
							if G <= 65 then
								return
							elseif G <= 66 then
								G = F and 11 or 45
							else
								local y = P <= F + 0.001
								if y then
									G, j = 5, "st"
								else
									G, j, X = 42, "st", y
								end
							end
						elseif G <= 69 then
							if G <= 68 then
								fn8(Z, "Error", "Move Failed: Invalid Distance")
								return
							else
								Z.rb = R.Position
								Z.rbn = 1
								G = 62
							end
						elseif G <= 70 then
							G, e = 16, Z.ht
						else
							G = F and 24 or 60
						end
					elseif G <= 78 then
						if G <= 74 then
							if G <= 72 then
								G = Z.rb and 36 or 69
							elseif G <= 73 then
								G, P = 109, not R.Anchored
							else
								local y, O = os.clock(), Z.us
								if O then
									G, P, U = 104, y, O
								else
									G, P = 101, y
								end
							end
						elseif G <= 76 then
							if G <= 75 then
								fn8(Z, "Replaced")
								return
							else
								G = fn5(X) and 86 or 13
							end
						elseif G <= 77 then
							G, R = 66, (X:FindFirstChild("HumanoidRootPart"))
						else
							F:Move(Vector3.new(0.0, 0.0, 0.0), false)
							local y, O, p = fn6(Z.t)
							G, X, F, P = y and 76 or 26, y, O, p
						end
					elseif G <= 82 then
						if G <= 80 then
							if not (G <= 79) then
								fn8(Z, "Error", "Move Failed: Controller Removed")
								return
							end

							for y, O in Z.pc, nil, nil do
								if y:IsDescendantOf(X) then
									y.CanCollide = false
								else
									if not y.CanCollide then
										y.CanCollide = O
									end
									Z.pc[y] = nil
								end
							end
							F.AutoRotate = false
							F.PlatformStand = false
							local y = tbl21
							for O, O in y, nil, nil do
								if F:GetStateEnabled(O) then
									F:SetStateEnabled(O, false)
								end
							end
							G = F:GetState() ~= Enum.HumanoidStateType.Running and 27 or 78
						elseif G <= 81 then
							G, F = 14, 0
						else
							fn8(Z, "Error", "Move Failed: Controller Removed")
							return
						end
					elseif G <= 84 then
						if G <= 83 then
							if P then
								G, X = 61, P
							else
								G = 61
							end
						else
							G, X = 91, "Moving"
						end
					elseif G <= 85 then
						G = P and 88 or 113
					else
						G = 26
					end
				elseif G <= 100 then
					if G <= 93 then
						if G <= 89 then
							if G <= 87 then
								G, X = 95, R.Position + j * (F / P)
							elseif G <= 88 then
								G, P = 113, (R:IsA("BasePart"))
							else
								G, U = 98, Z.r ~= R
							end
						elseif G <= 91 then
							if G <= 90 then
								G = (R.Position - Z.lc).Magnitude > 25 and 72 or 62
							else
								Z[j] = X
								G = 6
							end
						elseif G <= 92 then
							local y, O = fn7(Z)
							if y then
								G = 41
							else
								G, j = 12, O
							end
						else
							G = fn4(j) and 99 or 65
						end
					elseif G <= 96 then
						if G <= 94 then
							F:ChangeState(Enum.HumanoidStateType.Jumping)
							G = R and 9 or 23
						elseif G <= 95 then
							local y = j * Vector3.new(1, 0, 1)
							if y.Magnitude > 1 then
								G, j = 37, y
							else
								G = 3
							end
						else
							G = 30
						end
					elseif G <= 98 then
						if G <= 97 then
							G = F and 14 or 81
						else
							G = U and 92 or 31
						end
					elseif G <= 99 then
						G = j <= 0 and 17 or 32
					else
						G, F = 97, 25
					end
				elseif G <= 107 then
					if G <= 103 then
						if G <= 101 then
							G, U = 104, 0
						elseif G <= 102 then
							G = Z.on and 55 or 15
						else
							G = P and 50 or 106
						end
					elseif G <= 105 then
						if G <= 104 then
							G = P - U > 0.5 and 1 or 23
						else
							G, F = 71, math.min(Z.sp, 180)
						end
					elseif G <= 106 then
						if P then
							G, P = 85, R
						else
							G = 85
						end
					else
						local y, O = Vector3.new, Z.ht ~= nil
						if O then
							G, P, U = 70, y, 0
						else
							G, P, U, e = 16, y, 0, O
						end
					end
				elseif G <= 111 then
					if G <= 109 then
						if G <= 108 then
							Z.slow = true
							G = 62
						else
							G = P and 46 or 34
						end
					elseif G <= 110 then
						fn8(Z, "Error", "Move Failed: Invalid Character Position")
						return
					else
						G = U and 7 or 25
					end
				elseif G <= 113 then
					if G <= 112 then
						G = Z.ao.Parent ~= R and 64 or 79
					else
						G = P and 73 or 109
					end
				elseif G <= 114 then
					G = X and 107 or 47
				else
					G, P = 52, not Z.lv
				end
			end
		end

		local function fn12(arg2, arg3)
			local v41 = arg2
			local tbl22 = arg3

			if v41 == nil then
				if v and v.on then
					return fn8(v, "Stopped")
				end

				return true
			end

			if tbl22 ~= nil and type(tbl22) ~= "table" then
				return nil, "Move Failed: Invalid Options"
			end

			tbl22 = tbl22 or {}
			local speed = tbl22.Speed == nil and 200 or tbl22.Speed
			local height = tbl22.Height
			local smoothTime = tbl22.SmoothTime

			local flag = smoothTime == nil
			local v42, sm

			if flag then
				v42 = height
				sm = 0.075
			else
				sm = flag
				v42 = height
			end

			sm = sm or tbl22.SmoothTime

			if not fn4(speed) then
				return nil, "Move Failed: Invalid Speed"
			end

			if speed <= 0 then
				return nil, "Move Failed: Invalid Speed"
			end

			if v42 ~= nil then
				if not fn4(v42) then
					return nil, "Move Failed: Invalid Height"
				end

				if not fn5(Vector3.new(0, v42, 0)) then
					return nil, "Move Failed: Invalid Height"
				end
			end

			if not fn4(sm) then
				return nil, "Move Failed: Invalid Smooth Time"
			end

			if sm < 0 then
				return nil, "Move Failed: Invalid Smooth Time"
			end
			local kind = typeof(v41)

			if kind ~= "Vector3" then
				local v45 = kind

				if v45 ~= "CFrame" then
					if v45 ~= "Instance" then
						return nil, "Move Failed: Invalid Target"
					end

					if not v41:IsA("Player") and not v41:IsA("Model") and not v41:IsA("BasePart") then
						return nil, "Move Failed: Invalid Target"
					end
				end
			end

			local v45 = pcall
			local v46 = fn6

			local v48, v49, v50, v51 = v45(v46, v41)

			if not v48 then
				return nil, "Move Failed: Target Read Error"
			end

			local v52 = v51
			local v53 = v49
			if v52 == "Move Failed: Self Target" then
				return nil, v52
			end

			if v53 then
				if not fn5(v53) then
					return nil, "Move Failed: Invalid Position"
				end
				local v54 = fn5
				local vector = Vector3.new
				local n22, n23, v55, v56

				if v42 then
					n22 = v42
					n23 = 0
					v55 = vector
					v56 = v54
				else
					n23 = 0
					v55 = vector
					v56 = v54
					n22 = 0
				end

				if not v56(v53 + v55(n23, n22, 0)) then
					return nil, "Move Failed: Invalid Position"
				end
			end

			if not RunService2:IsClient() then
				return nil, "Move Failed: Client Required"
			end

			if v and v.on and genv.__BFCustomTween == v.hd then
				if v.t ~= v41 then
					v.q = nil
				elseif v.ht ~= v42 then
					v.q = nil
				end

				if v.st == "Arrived" then
					local v54 = v
					local v55 = v

					v.rb = nil
					v54.rbn = nil
					v55.slow = nil
				end

				local v54 = v
				local v55 = v
				local v56 = v
				v.t = v41
				v54.sp = speed

				v55.ht = v42
				v56.sm = sm
				return v.hd
			end

			local bfCustomTween = genv.__BFCustomTween

			if bfCustomTween ~= nil then
				local v54 = bfCustomTween
				if type(v54) ~= "table" then
					return nil, "Move Failed: Controller Slot Occupied"
				end

				if type(v54.Stop) ~= "function" then
					return nil, "Move Failed: Controller Slot Occupied"
				end

				local ok, result = pcall(v54.Stop, v54)
				if not ok then
					return nil, "Move Failed: Previous Controller Cleanup"
				end

				if not result then
					return nil, "Move Failed: Previous Controller Cleanup"
				end
			end

			local tbl23 = { on = true, t = v41, sp = speed, ht = v42, sm = sm, cs = {} }

			tbl23.pc = {}

			tbl23.hs = {}
			tbl23.st = "Starting"
			tbl23.er = nil
			local freeze = table.freeze
			local tbl24 = {}

			local function stop()
				local v57 = fn8
				local v58 = tbl23

				return v57(v58, "Stopped")
			end

			tbl24.Stop = stop

			local function getState()
				local v59 = tbl23

				return v59.st, tbl23.er
			end

			tbl24.GetState = getState
			tbl23.hd = freeze(tbl24)
			local v59 = genv
			local hd = tbl23.hd
			v = tbl23

			v59.__BFCustomTween = hd
			local v60 = pcall

			local function fn13()
				local v61 = tbl23
				local preSimulation = RunService2.PreSimulation

				v61.cn = preSimulation:Connect(function(y)
					local p, h = 1, y
					while true do
						if p <= 0 then
							return
						elseif p <= 1 then
							p = pcall(fn11, tbl23, h) and 0 or 2
						else
							fn8(tbl23, "Error", "Move Failed: Frame Update Error")
							p = 0
						end
					end
				end)
			end

			if v60(fn13) then
				return tbl23.hd
			end
			fn8(tbl23, "Error", "Move Failed: Frame Connection Error")
			return nil, tbl23.er
		end

		return fn12, 272943381
	end

	local v40 = bit32.bxor(v2, 76246587)
	local v41, v42 = fn3(v40)

	local function flat(arg, arg2)
		return ((arg - arg2) * Vector3.new(1, 0, 1)).Magnitude
	end

	local v44 = bit32.bor(v33 // 175, v42)
	tbl14.Flat = flat

	tbl14.Go = function(arg)
		local v = tbl14.GetRoot()
		local flag = not v
		local flag2

		if v then
			flag2 = (arg - v.Position).Magnitude >= 200
		else
			flag2 = flag
		end

		local v45 = flag2
		local v46 = v41
		local tbl21 = { Height = 0 }
		local min = math.min
		local tweenSpeed = tbl.TweenSpeed
		local v47, v48, str, n9

		if v45 then
			v47 = v46
			v48 = tbl21
			str = "Speed"
			n9 = 250
		else
			v47 = v46
			v48 = tbl21
			str = "Speed"
			n9 = 320
		end

		v48[str] = min(tweenSpeed, n9)
		return v47(arg, v48)
	end

	tbl14.FlyAboveSea = function(arg, arg2)
		local flag = tbl14.Flat(arg, arg2.Position) > 100
		local vector, v, v45, str, flag2

		if flag then
			vector = flag
			v = arg
			v45 = arg2

			flag2 = v45.Position.Y < 70
		else
			v = arg
			v45 = arg2

			vector = flag
			flag2 = flag
		end

		if flag2 then
			tbl14.Go(Vector3.new(v45.Position.X, 80, v45.Position.Z))
		else
			local go = tbl14.Go
			local v47

			if vector then
				v47 = go

				vector = Vector3.new(v.X, 80, v.Z)
			else
				v47 = go
			end

			v47(vector or v)
		end

		task.wait(0.5)
	end

	local seaThreeDealers = { ["-91,-54"] = Vector3.new(-4512, 15, -2659) }
	seaThreeDealers["-20,-281"] = Vector3.new(-993, 10, -14033)
	seaThreeDealers["-9,105"] = Vector3.new(-413, 9, 5266)
	seaThreeDealers["-191,-167"] = Vector3.new(-9533, 6, -8327)

	seaThreeDealers["-3,106"] = Vector3.new(-139, 9, 5341)
	seaThreeDealers["78,-53"] = Vector3.new(3931, 7, -2639)
	seaThreeDealers["-324,34"] = Vector3.new(-16193, 11, 1741)
	tbl14.SeaThreeDealers = seaThreeDealers

	tbl14.FindDealer = function(arg)
		local v = arg

		if not tbl14.Dealers then
			local v46 = tbl14
			local flag = Workspace:GetAttribute("MAP") == "Sea3"
			local str, v47, v48

			if flag then
				str = "Dealers"
				v47 = v46

				v48 = table.clone(tbl14.SeaThreeDealers)
			else
				v48 = flag
				str = "Dealers"
				v47 = v46
			end

			v47[str] = v48 or {}
		end

		local findFirstChild = ReplicatedStorage.FindFirstChild
		local v46 =
			__geniter_packed({ Workspace:FindFirstChild("NPCs"), findFirstChild(ReplicatedStorage, "NPCs") }, nil, nil)

		while true do
			local v49 = table.pack(v46())

			if not v49[1] then
				break
			end

			local v50 = (v49[2])[2]
			local children, v51, v52, v53

			if v50 then
				local v54 = v46

				children = v50:GetChildren()
				v51 = v54
			else
				local v54 = v46
				children = v50
				local v55 = v54

				v51 = v55
			end

			children = children or {}
			local v54 = children
			v46 = v51

			local v55 = __geniter_packed(v54, nil, nil)

			while true do
				local v58 = table.pack(v55())

				if not v58[1] then
					break
				end

				local v59 = (v58[2])[2]
				local flag = v59.Name == "Boat Dealer"
				local position, v60, v61, v62, v63, v64, v65, v66, v67

				if flag then
					local v68 = v46

					local v71 = v55

					position = v59:GetPivot().Position
					v60 = v68

					v63 = v71
				else
					local v68 = v46

					local v71 = v55

					position = flag
					v60 = v68

					v63 = v71
				end

				if position then
					if position.Y > -1000 then
						tbl14.Dealers[math.floor(position.X / 50) .. "," .. math.floor(position.Z / 50)] = position
						v46 = v60

						v55 = v63
					else
						v46 = v60

						v55 = v63
					end
				else
					v46 = v60

					v55 = v63
				end
			end
		end

		local huge = math.huge
		local v49 = nil
		local v50 = __geniter_packed(tbl14.Dealers, nil, nil)
		local t139_704_d1_1 = table.pack(v50())

		if t139_704_d1_1[1] then
			local v51 = (t139_704_d1_1[2])[2]

			while true do
				local v52 = huge
				local v53 = v49
				local v54 = v52
				local magnitude = (v51 - v).Magnitude

				if magnitude < v54 then
					huge = magnitude
					v49 = v51
					local v55 = table.pack(v50())
					if v55[1] then
						v51 = (v55[2])[2]
						continue
					end
					break
				else
					local v55 = v53
					huge = v54
					v49 = v55
					local v56 = table.pack(v50())
					if v56[1] then
						v51 = (v56[2])[2]
						continue
					end
					break
				end
			end
		end

		return v49
	end

	tbl14.FindBoat = function()
		local boats = Workspace:FindFirstChild("Boats")
		local v

		if boats then
			boats = boats:GetChildren()
			v = nil
		else
			v = nil
		end

		local v47 = boats
		local v48 = v
		local v49 = v47
		local tbl21, v50

		if v49 then
			local v51 = v48
			tbl21 = v49
			v50 = v51
		else
			local v51 = v48
			tbl21 = {}
			v50 = v51
		end

		for _, v53 in tbl21 do
			local owner = v53:FindFirstChild("Owner")
			local v54, v55, flag

			if owner then
				flag = owner.Value == Players.LocalPlayer
			else
				flag = owner
			end

			flag = flag and v53:FindFirstChildWhichIsA("VehicleSeat", true)

			if flag and flag.CFrame.UpVector.Y >= 0.5 and flag.Position.Y >= 2 then
				return v53
			end

			if not v50 then
				v50 = flag

				v50 = v50 and v53 or nil
			end
		end

		return v50
	end

	tbl14.SitBoat = function(arg, arg2, arg3)
		local v = arg2
		local v47 = arg3
		local v48 = nil
		local v49 = arg
		local n11 = os.clock() + 6

		while (v49.Position - v47.Position).Magnitude > 15 and os.clock() < n11 and v.Health > 0 do
			tbl14.Go(v49.Position + Vector3.new(0, 3, 0))
			task.wait(0.1)
		end

		v41(nil)

		if (v49.Position - v47.Position).Magnitude > 15 then
			return false
		end

		if v49.Occupant and v49.Occupant ~= v then
			return false
		end

		local tbl21 = { v48, 3, 1, nil, 0 }

		while true do
			local n13 = tbl21[5] + 1
			tbl21[5] = n13

			if not (n13 <= 3) then
				break
			end

			v.PlatformStand = false

			if v.SeatPart and v.SeatPart ~= v49 then
				v.Sit = false
				task.wait(0.2)
			end

			v47.AssemblyLinearVelocity = Vector3.zero
			v47.CFrame = v49.CFrame * CFrame.new(0, 2.5, 0)
			pcall(v49.Sit, v49, v)
			local n15 = os.clock() + 2

			while true do
				task.wait(0.1)
				if not (v.SeatPart == v49 and v49:FindFirstChild("SeatWeld") or os.clock() > n15) then
					continue
				end
				break
			end

			if v.SeatPart == v49 and v49:FindFirstChild("SeatWeld") then
				return true
			end
		end

		return false
	end

	tbl14.BoatFails = {}

	tbl14.BoatKey = function()
		local beli = Players.LocalPlayer:FindFirstChild("Data") and Players.LocalPlayer.Data:FindFirstChild("Beli")
		local ok, result = pcall(require, ReplicatedStorage.Modules.BoatInfo)
		local str

		if ok then
			str = "Dinghy"
			local v = result

			if type(v) == "table" then
				local team = Players.LocalPlayer.Team

				local flag = team and Players.LocalPlayer.Team.Name == "Pirates"

				if flag then
					flag = "Pirate"
				end

				flag = flag or "Marine"
				local ok2 = pcall(v.getForDealer, flag) and v.getForDealer(flag) or {}
				local v47 = str

				for _, v50 in ok2 do
					local v51 = v.List[v50]
					local cost, v52, v53, n15, n16

					if v51 then
						cost = v51.Cost
					else
						cost = v51
					end

					if not cost then
						cost = math.huge
					end

					if v51 then
						local v54 = tbl14.BoatFails[v50]
						local v55, v56, v57, v58, n17, n18, v59, v60, speed, v61, v62, v63, v64, v65, v66, tbl21, v67, v68, n19, n20, v69, speed2, flag2, v70, v71, n21, n22, v72, v73, v74, v75, v76, v77, tbl22, v78, speed3

						if v54 then
							local v80 = v54

							if v80 < 2 and beli and beli.Value >= cost then
								speed = v51.Speed

								if speed then
									v62 = speed

									v65 = v.List[v47]

									if v65 then
										tbl21 = v65
									else
										tbl21 = {}
									end

									speed2 = tbl21.Speed

									if speed2 then
										flag2 = v62 > speed2
									else
										flag2 = v62 > 0
									end

									if flag2 then
										v72 = v50

										v47 = v72
									end
								else
									v76 = v.List[v47]

									if v76 then
										tbl22 = v76
									else
										tbl22 = {}
									end

									speed3 = tbl22.Speed

									if speed3 and 0 > speed3 then
										v72 = v50

										v47 = v72
									end
								end
							end
						else
							if beli and beli.Value >= cost then
								speed = v51.Speed

								if speed then
									v62 = speed

									v65 = v.List[v47]

									if v65 then
										tbl21 = v65
									else
										tbl21 = {}
									end

									speed2 = tbl21.Speed

									if speed2 then
										flag2 = v62 > speed2
									else
										flag2 = v62 > 0
									end

									if flag2 then
										v72 = v50

										v47 = v72
									end
								else
									v76 = v.List[v47]

									if v76 then
										tbl22 = v76
									else
										tbl22 = {}
									end

									speed3 = tbl22.Speed

									if speed3 and 0 > speed3 then
										v72 = v50

										v47 = v72
									end
								end
							end
						end
					end
				end

				str = v47
			end
		else
			str = "Dinghy"
			return str
		end

		return str
	end

	tbl14.BuyBoat = function()
		local v = tbl14.BoatKey()
		local ok, result = pcall(tbl11.Remote, "BuyBoat", v)
		local flag = not ok
		local v47, flag2

		if ok then
			v47 = v
			flag2 = result ~= 1
		else
			v47 = v
			flag2 = flag
		end

		if flag2 then
			local boatFails = tbl14.BoatFails
			local v48 = tbl14.BoatFails[v47]

			if v48 then
				boatFails[v47] = v48 + 1
			else
				boatFails[v47] = 1
			end
		end
	end

	tbl14.PullBoat = function(pullingBoat, arg, arg2)
		if tbl14.PullingBoat == pullingBoat then
			return
		end

		while true do
			local v = tbl14

			if not v.PullConnection then
				break
			end

			local v47 = v
			tbl14.PullConnection:Disconnect()
			if v47 then
				break
			end
		end

		local now = os.clock()
		tbl14.PullingBoat = pullingBoat
		tbl14.PullConnection = RunService.Heartbeat:Connect(function(y)
			local b, D, T, r = 8, y
			while true do
				if b <= 6 then
					if b <= 2 then
						if b <= 0 then
							b = r and 11 or 2
						elseif b <= 1 then
							tbl14.PullConnection:Disconnect()
							tbl14.PullConnection, tbl14.PullingBoat = nil, nil
							return
						else
							b, r = 11, not pullingBoat.Parent
						end
					elseif b <= 4 then
						if b <= 3 then
							b = isnetworkowner(arg) and 7 or 4
						else
							return
						end
					elseif b <= 5 then
						return
					else
						b = isnetworkowner and 3 or 13
					end
				elseif b <= 9 then
					if b <= 7 then
						b = 13
					elseif b <= 8 then
						y = Vector3.new(arg2.Position.X - arg.Position.X, 0, arg2.Position.Z - arg.Position.Z)
						local O = y.Magnitude < 30
						if O then
							b, T, r = 0, y, O
						else
							b, T = 12, y
						end
					else
						b, r = 10, os.clock() - now > 25
					end
				elseif b <= 11 then
					if b <= 10 then
						b = r and 1 or 6
					else
						b = r and 10 or 9
					end
				elseif b <= 12 then
					b, r = 0, arg.Occupant
				else
					pullingBoat:PivotTo(pullingBoat:GetPivot() + T.Unit * math.min(T.Magnitude, 300 * D))
					b = 5
				end
			end
		end)
	end

	local n9 = v44 + 4075124436

	local function sail(arg, arg2)
		local state = 1
		local n10, n11, n12, v47, v48, bodyPosition, n13, character, humanoid, v49, v50, vehicleSeat, huge, v51, v52, n14, bodyVelocity, maxForce, tbl21, connection, v53, n15, v54, v55, v56, now, n16, v57, v58, str, v59, __fit9574, __fis9574, __fic9574, v60, v61, v62, n17, v63, n18

		while true do
			if state == 1 then
				n10 = 2987371421

				v47 = arg
				v48 = arg2
				bodyPosition = nil

				character = Players.LocalPlayer.Character
				humanoid = character and character:FindFirstChildOfClass("Humanoid")

				if character then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

					v49 = humanoidRootPart
				else
					v49 = character
				end

				local flag2 = not humanoid or not v49

				if flag2 then
					return
				end

				if humanoid.Health <= 0 then
					return
				end
				v50 = tbl14.FindBoat()

				if v50 then
					state = 2
				else
					vehicleSeat = v50
					state = 3
				end
			elseif state == 2 then
				vehicleSeat = v50:FindFirstChildWhichIsA("VehicleSeat", true)
				state = 3
			else
				if state == 3 then
					local humanoid2 = v50 and v50:FindFirstChild("Humanoid")
					local flag = vehicleSeat ~= nil
					local flag2

					if flag then
						local flag3 = not humanoid2

						if humanoid2 then
							flag2 = humanoid2.Value > 0
						else
							flag2 = flag3
						end
					else
						flag2 = flag
					end

					flag2 = flag2 and v50 ~= tbl14.BadBoat

					if flag2 then
						flag2 = humanoid.SeatPart == vehicleSeat or vehicleSeat.Position.Y > -50
					end

					if flag2 then
						huge = tbl14.Flat(vehicleSeat.Position, v49.Position)
					else
						huge = flag2
					end

					huge = huge or math.huge

					if flag2 and huge > 60 then
						local flag3 = huge <= 2000

						if flag3 then
							local v = flag3
							local occupant = vehicleSeat.Occupant
							n10 = bit32.lshift(n10, 6)

							if occupant == nil and humanoid.SeatPart ~= vehicleSeat then
								if not isnetworkowner then
									tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 20, 0), v49)
									return
								end

								if not isnetworkowner(vehicleSeat) then
									tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 20, 0), v49)
									return
								end

								tbl14.PullBoat(v50, vehicleSeat, v49)
								tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 20, 0), v49)
								return
							end

							if type(v) ~= "number" then
								n10 -= 3520805795
							else
								state = 2
								continue
							end
						end
					end

					local flag3 = huge > 2000 and tbl14.FindDealer(v49.Position)

					if
						flag3
						and flag2
						and huge < math.min((flag3 - v49.Position).Magnitude + 2500, tbl14.Flat(v47, v49.Position))
					then
						tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 20, 0), v49)
						return
					end

					if huge > 2000 then
						if not flag3 then
							tbl14.FlyAboveSea(v47, v49)
							return
						end

						if (flag3 - v49.Position).Magnitude > 80 then
							tbl14.FlyAboveSea(flag3 + Vector3.new(0, 30, 0), v49)
							return
						else
							v41(nil)
							tbl14.BuyBoat()

							task.wait(1)
							return
						end
					else
						if humanoid.SeatPart ~= vehicleSeat then
							local magnitude = (vehicleSeat.Position + Vector3.new(0, 3, 0) - v49.Position).Magnitude
							if magnitude > 12 then
								tbl14.FlyAboveSea(vehicleSeat.Position + Vector3.new(0, 3, 0), v49)
								return
							end

							if magnitude > 12 then
								state = 9
								continue
							end
						end

						if humanoid.SeatPart ~= vehicleSeat then
							tbl14.SitBoat(vehicleSeat, humanoid, v49)
							return
						end
						n14 = os.clock() + 2
						state = 4
					end
				else
					local flag

					if state == 4 then
						local seatWeld = vehicleSeat:FindFirstChild("SeatWeld")
						local flag2 = not seatWeld
						local flag3

						if seatWeld then
							flag3 = flag2
						else
							flag3 = humanoid.SeatPart == vehicleSeat
						end

						flag3 = flag3 and os.clock() < n14

						if flag3 then
							task.wait(0.1)
							state = 4
						else
							if not vehicleSeat:FindFirstChild("SeatWeld") then
								humanoid.Sit = false
								return
							end
							bodyVelocity = vehicleSeat:FindFirstChildOfClass("BodyVelocity")

							bodyPosition = vehicleSeat:FindFirstChildOfClass("BodyPosition")
							maxForce = bodyVelocity and bodyVelocity.MaxForce
							huge = bodyPosition and bodyPosition.MaxForce
							local vector = Vector3.new(v47.X, 160, v47.Z)
							local tbl22 = {}
							local n19 = 0
							local boatSpeed = tbl.BoatSpeed
							local heartbeat = RunService.Heartbeat

							tbl21 = {}
							connection = heartbeat:Connect(function(y)
								local v, m, G, Z, j, X, F, R = 22, y
								while true do
									if v <= 10 then
										if v <= 4 then
											if v <= 1 then
												if v <= 0 then
													n19 = os.clock()
													tbl22, v = v50:GetDescendants(), 4
												else
													y = X(F, R)
													local h = G.Y > y
													if h then
														v, X = 3, y
													else
														v, X, F = 15, y, h
													end
												end
											elseif v <= 2 then
												v, R = 1, 0
											elseif v <= 3 then
												v, F = 15, math.max(X, G.Y - 200 * m)
											else
												local y = tbl22
												for h, h in y, nil, nil do
													if h:IsA("BasePart") and h.CanCollide then
														h.CanCollide = false
													end
												end
												y = vehicleSeat.Position
												v, G, Z, j, X, F = 5, y, Vector3.new, vector.X - y.X, 0, vector
											end
										elseif v <= 7 then
											if v <= 5 then
												local y = Z(j, X, F.Z - G.Z)
												local h, b, T = y.Magnitude > 1, math.max, tbl14.BoatLift
												if T then
													v, Z, j, X, F, R = 1, y, h, b, 160, T
												else
													v, Z, j, X, F = 2, y, h, b, 160
												end
											elseif v <= 6 then
												return
											else
												v = bodyPosition and 17 or 18
											end
										elseif v <= 8 then
											v, F = 11, math.min(X, G.Y + 200 * m)
										elseif v <= 9 then
											bodyVelocity.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)
											v = 7
										else
											local y, h, b = Vector3.new(G.X, F, G.Z) + m, vehicleSeat, CFrame.lookAt
											if j then
												v, m, G, j, X = 14, y, h, "CFrame", b
											else
												v, m, G, Z, X = 19, y, h, "CFrame", b
											end
										end
									elseif v <= 16 then
										if v <= 13 then
											if v <= 11 then
												if j then
													v = 21
												else
													v, m = 20, j
												end
											elseif v <= 12 then
												G[Z] = X(m, m + j)
												vehicleSeat.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
												vehicleSeat.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
												v = 6
											else
												v, m = 10, Vector3.new(0.0, 0.0, 0.0)
											end
										elseif v <= 14 then
											v, Z, j = 19, j, Z.Unit
										elseif v <= 15 then
											v = F and 11 or 8
										else
											v, j = 12, vehicleSeat.CFrame.LookVector
										end
									elseif v <= 19 then
										if v <= 17 then
											bodyPosition.MaxForce = Vector3.new(0.0, 0.0, 0.0)
											v = 18
										elseif v <= 18 then
											v = os.clock() - n19 > 2 and 0 or 4
										else
											v = j and 12 or 16
										end
									elseif v <= 20 then
										v = m and 10 or 13
									elseif v <= 21 then
										v, m = 20, Z.Unit * math.min(Z.Magnitude, boatSpeed * m)
									else
										tbl14.SailBeat = os.clock()
										v = bodyVelocity and 9 or 7
									end
								end
							end)
							local connection2 = RunService.Stepped:Connect(function()
								local y = 1
								while true do
									if y <= 1 then
										if y <= 0 then
											local h = character
											for E, E in h:GetChildren() do
												if E:IsA("BasePart") and E.CanCollide then
													tbl21[E] = true
													E.CanCollide = false
												end
											end
											y = 3
										else
											y = humanoid.SeatPart ~= vehicleSeat and 2 or 0
										end
									elseif y <= 2 then
										return
									else
										return
									end
								end
							end)
							local n20 = os.clock() + 300
							local v = nil
							flag = false

							local function fn4()
								local n22 = 1458603215
								local n23 = 1162215300

								if not v48() then
									return "Off", (bit32.bxor(n23, 1224737423))
								end

								if humanoid.Health <= 0 then
									return "Died", n22 - 1252689860
								end

								if flag then
									return nil, 205913355
								end

								if humanoid.SeatPart ~= vehicleSeat then
									return "Unseated", 205913355
								end
								local n25 = vehicleSeat.Position - v49.Position

								local flag4 = n25.Magnitude >= 30
								local now2

								if flag4 then
									now2 = v or os.clock()
								else
									now2 = flag4
								end

								v = now2 or nil

								if v and os.clock() - v > 1 then
									return "Detached", 205913355
								end

								if os.clock() >= n20 then
									return "Timeout", 205913355
								end

								if tbl14.Flat(v47, vehicleSeat.Position) <= 200 then
									return "Arrived", 205913355
								end
								return nil, 205913355
							end

							v53 = fn4
							n15 = 0
							v54 = connection2

							local v67
							v67, v55 = v53(-4014822789)
							local now2 = os.clock()
							local v68 = tbl14.Flat(v47, vehicleSeat.Position)
							local v69 = tbl14
							v56 = bit32.bxor(n10, n9)
							v69.BoatLift = 0
							now = nil
							n16 = 0
							v57 = v68
							v58 = now2
							str = v67

							state = 5
						end
					elseif state == 5 then
						if str then
							tbl14.BoatLift = 0
							connection:Disconnect()
							v54:Disconnect()
							__fit9574, __fis9574, __fic9574 = tbl21
							if type(__fit9574) ~= "table" then
								state = 8
								continue
							end
							__fit9574, __fis9574, __fic9574 = pairs(__fit9574)
							state = 8
						else
							task.wait(0.2)
							local v
							v, v60 = v53(v56 - 2509126899)

							if os.clock() - v58 > 3 then
								str = v
								local v65 = tbl14.Flat(v47, vehicleSeat.Position)
								v61 = bit32.bxor(v56, v55)
								local flag2 = v57 - v65 < 60

								if flag2 then
									v62 = v65
									n17 = math.min(n16 + 1, 3)
								else
									n17 = flag2
									v62 = v65
								end

								n17 = n17 or math.max(n16 - 1, 0)
								tbl14.BoatLift = ({ 0, 450, 800, 1200 })[n17 + 1]
								local now2 = os.clock()
								local flag3 = n17 >= 2
								local flag4

								if flag3 then
									v63 = now2
									flag4 = os.clock() - n15 > 15
								else
									flag4 = flag3
									v63 = now2
								end

								if flag4 then
									flag = true
									local now3 = os.clock()
									humanoid.Sit = false
									pcall(humanoid.ChangeState, humanoid, Enum.HumanoidStateType.Jumping)
									task.wait(0.6)

									if (vehicleSeat.Position - v49.Position).Magnitude <= 15 then
										n15 = now3
										v49.AssemblyLinearVelocity = Vector3.zero
										v49.CFrame = vehicleSeat.CFrame * CFrame.new(0, 2.5, 0)
									else
										n15 = now3
									end

									pcall(vehicleSeat.Sit, vehicleSeat, humanoid)
									n18 = os.clock() + 2
									state = 6
								else
									state = 7
								end
							else
								str = v
								state = 5
							end
						end
					elseif state == 6 then
						local flag2 = os.clock() < n18
						local flag3

						if flag2 then
							flag3 = not (humanoid.SeatPart == vehicleSeat and vehicleSeat:FindFirstChild("SeatWeld"))
						else
							flag3 = flag2
						end

						if flag3 then
							task.wait(0.1)
							state = 6
						else
							flag = false

							local now2 = os.clock()
							local v65 = tbl14.Flat(v47, vehicleSeat.Position)
							local v66 = bit32.bxor(v55, 485971824)
							local v67, v68 = v53(v66)
							v62 = v65

							v63 = now2
							str = v67
							state = 7
						end
					elseif state == 7 then
						now = n17 >= 3 and (now or os.clock()) or nil

						if now and os.clock() - now > 6 then
							tbl14.BadBoat = v50
							str = "Stuck"
						end

						v56 = bit32.bxor(v61, 205913355)
						local v = v63
						n16 = n17
						v57 = v62
						v58 = v
						state = 5
					elseif state == 8 then
						local v = __fit9574(__fis9574, __fic9574)
						__fic9574 = v

						if v == nil then
							if bodyVelocity and maxForce then
								bodyVelocity.MaxForce = maxForce
							end

							if bodyPosition and huge then
								state = 9
							else
								state = 10
							end
						else
							v.CanCollide = true
							state = 8
						end
					elseif state == 9 then
						bodyPosition.MaxForce = huge
						state = 10
					elseif state == 10 then
						tbl14.Go(Vector3.new(vehicleSeat.Position.X, 80, vehicleSeat.Position.Z))
						humanoid.Sit = false
						return
					end
				end
			end
		end
	end

	local v = bit32.bxor(v42, 124384239)
	n9 = bit32.bxor(n9, v)
	tbl14.Sail = sail

	tbl14.CancelTween = function()
		local flag = true

		while flag do
			v41(nil)
			flag = false
		end
	end

	local function release()
		local lastMove = tbl14.LastMove
		if tick() - lastMove < 2 then
			return
		end

		if tbl14.Sailing then
			return
		end
		v41(nil)
		local character = Players.LocalPlayer.Character

		if character then
			local v48 = character
			local bodyVelocity = v48:FindFirstChild("Head") and v48.Head:FindFirstChild("BodyVelocity")

			if bodyVelocity then
				bodyVelocity:Destroy()
			end
		end
	end

	tbl14.Release = release

	tbl14.MoveTo = function(arg)
		local v49 = arg
		local character = Players.LocalPlayer.Character

		if character then
			local v50 = character
			local humanoidRootPart = v50:FindFirstChild("HumanoidRootPart")

			if not humanoidRootPart then
				return
			end

			local v51 = humanoidRootPart
			local humanoid = v50:FindFirstChildOfClass("Humanoid")

			if not humanoid then
				return
			end

			local v52 = humanoid
			tbl14.LastMove = tick()
			tbl14.Target = v49.Position
			if tbl14.Sailing then
				return
			end

			if tbl14.LeaveTemple(v49) then
				return
			end
			local getDistance = tbl14.GetDistance
			local position = v49.Position

			local v54 = getDistance(position, true)
			local snapRange = tbl.SnapRange

			if tbl14.GetDistance(v49.Position) <= snapRange then
				local v55 = v50
				local v56 = v52
				local v57 = v55
				v41(nil)
				tbl14.Hold(v57)
				v56.Sit = false
				v57:PivotTo(v49)
				return
			end

			local v55 = v54
			if tbl14.UseEntrance(v49.Position, v55) then
				return
			end

			if v55 > tbl.BoatRange and v51.Position.Y < 2500 and v49.Position.Y < 2500 then
				tbl14.Sailing = true
				local spawn = task.spawn

				local function fn4()
					local v56 = v49

					local position2 = v56.Position

					local function fn5()
						local lastMove = tbl14.LastMove
						local flag2 = tick() - lastMove < 3 and tbl14.Target ~= nil
						return flag2 and tbl14.Flat(tbl14.Target, position2) < 1000
					end

					while fn5() do
						local v57 = tbl14.GetRoot()

						if v57 then
							local boatRange = tbl.BoatRange
							if tbl14.Flat(position2, v57.Position) <= boatRange then
								break
							end
							local ok, result = pcall(tbl14.Sail, position2, fn5)

							if not ok then
								warn("[Hop Boss] Sail " .. tostring(result))
								task.wait(1)
							end

							task.wait(0.1)
							continue
						end

						break
					end

					tbl14.Sailing = false
				end

				spawn(fn4)
				return
			end

			local head = v50:FindFirstChild("Head")
			local bodyVelocity = head and head:FindFirstChild("BodyVelocity")

			if bodyVelocity then
				bodyVelocity:Destroy()
			end

			tbl14.Go(v49.Position)
			return
		end
	end

	tbl15.Setup = function()
		local net = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net")
		tbl15.RegisterHit = net:WaitForChild("RE/RegisterHit")

		tbl15.RegisterAttack = net:WaitForChild("RE/RegisterAttack")
		local v49 = tbl15

		local combatRemoteThread = require(ReplicatedStorage.Modules.Flags).COMBAT_REMOTE_THREAD
		local v51, str, flag

		if combatRemoteThread then
			v51 = v49
			str = "RemoteThread"
			flag = combatRemoteThread
		else
			v51 = v49
			str = "RemoteThread"
			flag = false
		end

		v51[str] = flag
		if type(getsenv) ~= "function" then
			return
		end
		local v52, v53, v54 = ipairs(Players.LocalPlayer.PlayerScripts:GetChildren())
		local v55 = __geniter_packed(v52, v53, v54)

		local n11, result

		while true do
			local v58 = table.pack(v55())

			if not v58[1] then
				break
			end

			local v59 = (v58[2])[2]
			local exitTo = nil

			while true do
				local ok
				ok, result = pcall(getsenv, v59)

				if ok then
					exitTo = 1
					break
				else
					local v60 = table.pack(v55())
					if v60[1] then
						v59 = (v60[2])[2]
						continue
					end
					break
				end
			end

			if exitTo == 1 then
				local v60 = v55

				local v63 = result
				local v64 = v60

				if type(v63) == "table" then
					if type(v63._G) == "table" then
						if v63._G.SendHitsToServer then
							tbl15.SendHits = v63._G.SendHitsToServer
							v55 = v64
						else
							v55 = v64
						end
					else
						v55 = v64
					end
				else
					v55 = v64
				end

				continue
			end

			break
		end
	end

	tbl15.GetTarget = function(arg, arg2)
		if tbl13.IsAlive(arg) then
			if arg:FindFirstChild("VehicleSeat") then
				return
			end

			while true do
				local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")

				if not humanoidRootPart then
					break
				end

				local upperTorso = humanoidRootPart
				local v49 = tbl
				if (upperTorso.Position - arg2.Position).Magnitude > v49.AttackRange then
					return
				end
				arg2 = v49
				local tbl21 = {}
				upperTorso = arg:FindFirstChild("UpperTorso") or upperTorso
				tbl21[1] = arg
				tbl21[2] = upperTorso
				if type(arg2) ~= "number" then
					return tbl21
				end
			end

			return
		end
	end

	tbl15.FruitAt = 0

	local function attackFruit()
		local now = tick()
		local lastMove = tbl14.LastMove

		if now - lastMove > 1 then
			return
		end
		local fruitAt = tbl15.FruitAt
		if tick() - fruitAt < 0.12 then
			return
		end
		local v50 = tbl14.GetRoot()
		local v51, parent

		if v50 then
			v51 = v50
			parent = v50.Parent
		else
			v51 = v50
			parent = v50
		end

		if parent then
			local tool = parent:FindFirstChildOfClass("Tool")

			if not tool then
				return
			end

			local v52 = tool
			if v52.ToolTip ~= "Blox Fruit" then
				return
			end

			local v53, v54, v55 = ipairs(Workspace.Enemies:GetChildren())
			local huge = math.huge
			local v56 = nil
			local v57 = __geniter_packed(v53, v54, v55)

			local t1410_1173_d1_1 = table.pack(v57())

			if t1410_1173_d1_1[1] then
				local v60 = (t1410_1173_d1_1[2])[2]

				while true do
					local v61 = tbl15.GetTarget(v60, v51)

					if v61 then
						local v63 = huge
						local v64 = v56
						local v65 = v57

						local v67 = v61
						local v68 = v63
						local v69 = v64
						local magnitude = (v61[2].Position - v51.Position).Magnitude
						local v70 = v65

						if magnitude then
							if magnitude < v68 then
								local v73 = v67
								huge = magnitude
								v57 = v70

								v56 = v73[2]
								local v74 = table.pack(v57())
								if v74[1] then
									v60 = (v74[2])[2]
									continue
								end
							else
								huge = v68
								v56 = v69
								v57 = v70

								local v73 = table.pack(v57())
								if v73[1] then
									v60 = (v73[2])[2]
									continue
								end
							end
						else
							huge = v68
							v56 = v69
							v57 = v70

							local v73 = table.pack(v57())
							if v73[1] then
								v60 = (v73[2])[2]
								continue
							end
						end

						break
					else
						local v62 = table.pack(v57())
						if v62[1] then
							v60 = (v62[2])[2]
							continue
						end
						break
					end
				end
			end

			local v60 = v56

			if not v60 then
				return
			end

			local v61 = v60
			tbl15.FruitAt = tick()
			local leftClickRemote = v52:FindFirstChild("LeftClickRemote")

			if leftClickRemote then
				local v62 = leftClickRemote

				if v62:IsA("RemoteEvent") then
					local n13 = v61.Position - v51.Position
					if n13.Magnitude < 1 then
						return
					end
					v62:FireServer(n13.Unit, 1)
					return
				end
			end

			local humanoid = parent:FindFirstChildOfClass("Humanoid")
			local remoteFunction = humanoid and humanoid:FindFirstChildOfClass("RemoteFunction")

			if remoteFunction and not tbl15.Tapping then
				tbl15.Tapping = true
				local spawn = task.spawn

				local function fn4()
					pcall(remoteFunction.InvokeServer, remoteFunction, "TAP")
					local v62 = tbl15

					v62.Tapping = false
				end

				spawn(fn4)
			end

			return
		end
	end

	tbl15.AttackFruit = attackFruit

	tbl15.Attack = function()
		if tbl9["Select Tool"] == "Blox Fruit" then
			return tbl15.AttackFruit()
		end
		local v49 = tbl9
		local selectTool = v49["Select Tool"]

		if selectTool == "Gun" then
			return tbl15.AttackGun()
		end
		local v56 = v49
		local lastMove = tbl14.LastMove
		if tick() - lastMove > 1 then
			return
		end
		local v57 = tbl14.GetRoot()

		if v57 then
			local v58 = v57
			local tbl21 = {}
			local v59, v60, v61 = ipairs(Workspace.Enemies:GetChildren())
			local v62 = __geniter_packed(v59, v60, v61)

			while true do
				local v63 = table.pack(v62())

				if not v63[1] then
					break
				end

				local v64 = v58
				local v65 = tbl21
				local v66 = v64
				local v67 = tbl15.GetTarget((v63[2])[2], v66)

				if v67 then
					local v68 = v65
					v58 = v66
					tbl21 = v68
					table.insert(tbl21, v67)
				else
					local v68 = v65
					v58 = v66
					tbl21 = v68
				end
			end

			local v63 = tbl21

			if #v63 == 0 then
				return
			end

			while true do
				tbl15.RegisterAttack:FireServer(0)

				if not tbl15.RemoteThread then
					break
				end

				if tbl15.SendHits then
					tbl15.SendHits(v63[1][2], v63)
					return
				end

				if v56 then
					break
				end
			end

			tbl15.RegisterHit:FireServer(v63[1][2], v63)
			return
		end
	end

	tbl15.GunReadyAt = 0

	tbl15.FireGun = function(arg, arg2)
		local v49 = arg2
		local v50 = arg
		local v51 = nil
		local CombatUtil = require(ReplicatedStorage.Modules.CombatUtil)
		local CombatController = require(ReplicatedStorage.Controllers.CombatController)
		if CombatUtil:IsGunReloading(v50) then
			return 0.1
		end
		local v52 = CombatUtil
		local getupvalue = debug.getupvalue

		local v59 = getupvalue(CombatController.Attack, 9)

		if type(v59) ~= "function" then
			return nil, "Shoot Function Changed"
		end

		local v60 = v59
		if debug.info(v60, "n") ~= "shootGun" then
			return nil, "Shoot Function Changed"
		end
		local tbl21 = { 19, 12, v51, nil, 1 }
		local n14 = tbl21[2] + 1
		tbl21[2] = n14
		local v61 = n14
		local v62 = type
		local v63 = debug

		while true do
			if v62(v63.getupvalue(v60, v61)) ~= "number" then
				return nil, "Validator Changed"
			else
				local n15 = tbl21[2] + 1
				local v64 = n15
				tbl21[2] = v64

				if n15 <= 19 then
					v61 = v64
					v62 = type
					v63 = debug
					continue
				end

				break
			end
		end

		local v64 = debug.getupvalue(v60, 13)
		local v65 = debug.getupvalue(v60, 14)
		local v66 = debug.getupvalue(v60, 15)
		local v67 = debug.getupvalue(v60, 16)
		local v68 = v64
		local v69 = debug.getupvalue(v60, 17)
		local v70 = debug.getupvalue(v60, 18)
		local n15 = (v66 * v65 + v68 * v67) % v69 * v69
		local n16 = v68 * v65
		local n17 = debug.getupvalue(v60, 19) + 1
		local v71 = v70
		local v72 = v69
		local n18 = (n15 + n16) % v71
		local n19 = math.floor(n18 / v72)
		debug.setupvalue(v60, 13, n18 - n19 * v72)
		debug.setupvalue(v60, 15, n19)
		debug.setupvalue(v60, 19, n17)
		ReplicatedStorage.Remotes.Validator2:FireServer(math.floor(n18 / v71 * 16777215), n17)
		require(ReplicatedStorage.Modules.Net):RemoteEvent("ShootGunEvent"):FireServer(v49.Position, { v49 })
		local weaponData = v52:GetWeaponData(v52:GetWeaponName(v50))
		local clamp = math.clamp
		local v73 = tonumber
		local v74, n20

		if weaponData then
			v74 = clamp
			n20 = v73(weaponData.Cooldown) or 0.3
		else
			v74 = clamp
			n20 = v73(weaponData) or 0.3
		end

		return v74(n20, 0.05, 1)
	end

	tbl15.AttackGun = function()
		local lastMove = tbl14.LastMove

		if tick() - lastMove > 1 then
			return
		end
		local gunReadyAt = tbl15.GunReadyAt

		if tick() < gunReadyAt then
			return
		end

		if type(debug.getupvalue) ~= "function" then
			return
		end

		if type(debug.setupvalue) ~= "function" then
			return
		end

		local v54 = tbl14.GetRoot()

		if v54 then
			local v55 = v54
			local parent = v55.Parent

			local v62 = v55

			local v65 = v62
			local v66 = parent

			if v66 then
				local tool = v66:FindFirstChildOfClass("Tool")

				if not tool then
					return
				end

				local v69 = tool
				if v69.ToolTip ~= "Gun" then
					return
				end
				local v70, v71, v72 = ipairs(Workspace.Enemies:GetChildren())
				local huge = math.huge
				local v73 = nil

				for _, v76 in v70, v71, v72 do
					local v77 = tbl15.GetTarget(v76, v65)
					local v78, v79, v80, v81, magnitude, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97

					if v77 then
						local v98 = huge
						local v99 = v73

						local v101 = v77
						local v102 = v98
						local v103 = v99

						local humanoidRootPart = v76:FindFirstChild("HumanoidRootPart")

						if humanoidRootPart then
							huge = v102
							v73 = v103
							v80 = humanoidRootPart

							if v80 then
								magnitude = (v80.Position - v65.Position).Magnitude
							else
								magnitude = v80
							end

							if magnitude then
								if magnitude < huge then
									v85 = v65
									v86 = v69

									v89 = magnitude
									v90 = v80

									v65 = v85
									v69 = v86

									huge = v89
									v73 = v90
								else
									v93 = v65
									v94 = v69

									v97 = huge
									v65 = v93
									v69 = v94

									huge = v97
								end
							end
						else
							local v104 = v101[2]

							huge = v102
							v73 = v103
							local v105 = v104
							local magnitude2

							if v105 then
								magnitude2 = (v105.Position - v65.Position).Magnitude
							else
								magnitude2 = v105
							end

							if magnitude2 then
								if magnitude2 < huge then
									v85 = v65
									v86 = v69

									v89 = magnitude2
									v90 = v105

									v65 = v85
									v69 = v86

									huge = v89
									v73 = v90
								else
									v93 = v65
									v94 = v69

									v97 = huge
									v65 = v93
									v69 = v94

									huge = v97
								end
							end
						end
					else
						v80 = v77

						if v80 then
							magnitude = (v80.Position - v65.Position).Magnitude
						else
							magnitude = v80
						end

						if magnitude then
							if magnitude < huge then
								v85 = v65
								v86 = v69

								v89 = magnitude
								v90 = v80

								v65 = v85
								v69 = v86

								huge = v89
								v73 = v90
							else
								v93 = v65
								v94 = v69

								v97 = huge
								v65 = v93
								v69 = v94

								huge = v97
							end
						end
					end
				end

				local v76 = v73

				if not v76 then
					return
				end

				local ok, result, result2 = pcall(tbl15.FireGun, v69, v76)
				local flag = not ok
				local v77, v78, v79, v80

				if ok then
					local v81 = result
					v77 = result2
					local v82 = v81
					v78 = v77
					v79 = ok
					v80 = v82
				else
					local v81 = ok
					local v82 = result2
					local v83 = flag
					local v84 = v81
					local v85 = v82
					v78 = v83
					v79 = v84
					v80 = result
					v77 = v85
				end

				if v78 or type(v80) ~= "number" then
					local v81 = v79
					local v82 = v80
					local v83 = v77
					local v84 = v81
					tbl15.GunReadyAt = tick() + 2
					local v85 = warn
					local v86, v87, str

					if v84 then
						local v88 = v82
						v86 = v85
						v87 = v88
						str = "[Night Hub] Gun:"
					else
						v83 = v84
						local v88 = v82
						v86 = v85
						v87 = v88
						str = "[Night Hub] Gun:"
					end

					v86(str, v83 or v87)
					return
				end

				tbl15.GunReadyAt = tick() + v80
				return
			end
		end
	end

	local function teleport(arg)
		tbl10.Blacklist(arg)

		task.spawn(function()
			local serverBrowser = ReplicatedStorage:FindFirstChild("__ServerBrowser")

			if serverBrowser and pcall(serverBrowser.InvokeServer, serverBrowser, "teleport", arg) then
				return
			end

			pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, arg, Players.LocalPlayer)
		end)
	end

	tbl16.Teleport = teleport

	tbl16.Join = function(arg, arg2)
		local v49 = arg
		local flag = arg2
		local v50, v51 = tbl20.Resolve(v49)
		local str, v52

		if v50 then
			str = v51
			v52 = v50
			local lower = string.lower

			if lower(v52) == string.lower(game.JobId) then
				str = "same"
			end
		else
			str = v51
			v52 = v50
		end

		if v52 and not flag and table.find(tbl10.JobIds, v52) then
			str = "joined"
		end

		local flag2 = not v52
		local flag3

		if v52 then
			flag3 = str == "same"
		else
			flag3 = flag2
		end

		if flag3 or str == "joined" then
			if not flag then
				flag = str ~= "gone" and str ~= "joined" and str ~= "same"
			end

			if flag then
				local notify = tbl11.Notify

				local why = tbl20.Why
				local str2, v53, str3, v54

				if str then
					str2 = str
					v53 = why
					str3 = "Server Joining"
					v54 = notify
				else
					v53 = why
					str3 = "Server Joining"
					v54 = notify
					str2 = "gone"
				end

				v54(str3, v53(str2), 4)
			end

			return false, str
		end

		local notify = tbl11.Notify
		local str2 = string.sub(v52, 1, 8)
		local players = v49.Players
		notify(
			"Server Joining",
			"Đang vào server "
				.. str2
				.. " | báo "
				.. tbl18.AgeText(v49.Seen)
				.. " trước | "
				.. players
				.. "/"
				.. v49.Max
				.. " người",
			4
		)
		tbl16.Teleport(v52)
		return true
	end

	local function say(arg, arg2, arg3, arg4)
		local now = tick()
		local v49 = tbl20.SaidAt[arg]
		local n13, v50, v51, n14, v52

		if v49 then
			n13 = now - v49

			if arg4 then
				v50 = arg4
				v51 = n13
				n14 = v50
				v52 = v51
			else
				n14 = 30
				v52 = n13
			end
		else
			n13 = now - 0

			if arg4 then
				v50 = arg4
				v51 = n13
				n14 = v50
				v52 = v51
			else
				n14 = 30
				v52 = n13
			end
		end

		if v52 < n14 then
			return
		end
		tbl20.SaidAt[arg] = tick()
		tbl11.Notify(arg2, arg3, 5)
	end

	tbl16.Say = say

	tbl16.Usable = function(arg)
		if arg.Players >= arg.Max then
			return false
		end
		local v49, v50, v51 = ipairs(tbl20.Tried)
		local v52 = __geniter_packed(v49, v50, v51)
		local v53 = table.pack(v52())

		if v53[1] then
			local v54 = (v53[2])[2]

			while true do
				if v54.Api == arg.Api and math.abs(v54.First - arg.First) <= 3 then
					local until_ = v54.Until
					if tick() < until_ then
						return false
					end
				end

				local v55 = table.pack(v52())
				if v55[1] then
					v54 = (v55[2])[2]
					continue
				end
				break
			end
		end

		return true
	end

	tbl16.Hop = function(arg, arg2)
		local v49 = arg
		local v50 = arg2

		if v49 then
			if v49 == "" then
				return
			end

			if not v50 and not tbl9["Auto Kill Boss [HOP]"] then
				return
			end

			if not v50 and tbl9["Stop when have legendary items"] and tbl12.HasLegendaryItem() then
				return
			end

			local v51 = tbl10

			v51.Blacklist(game.JobId)
			local getServers = tbl20.GetServers
			local v53 = tbl.BossApi[v49]

			local v59, v60

			if v53 then
				local v61 = getServers
				v59 = v53
				v60 = v61
			else
				local v61 = getServers
				v59 = v49
				v60 = v61
			end

			local v61, v62 = v60(v59)

			if v61 then
				local v63, v64, v65 = ipairs(v61)
				local v66 = __geniter_packed(v63, v64, v65)
				local v67 = table.pack(v66())
				local v68, v69

				if v67[1] then
					local v70 = (v67[2])[2]
					local exitTo = nil

					while true do
						if tbl16.Usable(v70) then
							exitTo = 1
							break
						else
							local v71 = table.pack(v66())
							if v71[1] then
								v70 = (v71[2])[2]
								continue
							end
							break
						end
					end

					local flag

					if exitTo == 1 then
						local v71 = tbl16

						local v73, v74 = v71.Join(v70)
						local v75, v76, flag2, v77

						if v73 then
							local v78 = v66
							v75 = v73
							v76 = v74
							flag2 = v73
							v77 = v78
						else
							local v78 = v66
							v76 = v74
							v75 = v73
							flag2 = v76 == "gone"
							v77 = v78
						end

						local flag3 = flag2 or v76 == "joined"
						local flag4, v78

						if flag3 then
							flag4 = flag3
							v78 = v77
						else
							v78 = v77
							flag4 = v76 == "same"
						end

						local v79

						if flag4 then
							v79 = v78
							table.insert(tbl20.Tried, { Api = v70.Api, First = v70.First, Until = tick() + 300 })
						else
							v79 = v78
						end

						if v75 then
							task.wait(10)
						else
							local v80 = table.pack(v79())

							if not v80[1] then
								v68 = tbl20

								flag = #v68.Tried > 200

								if flag then
									tbl20.Tried = {}
								end

								tbl16.Say(
									"none",
									"Hop " .. v49,
									"Chưa có server " .. v49 .. " mới, đang đợi finder..."
								)
								task.wait(8)
								return
							end

							local v81 = (v80[2])[2]
							local exitTo2 = nil

							while not tbl16.Usable(v81) do
								local v82 = table.pack(v79())

								if v82[1] then
									v81 = (v82[2])[2]
								else
									exitTo2 = 1
									break
								end
							end

							if exitTo2 == 1 then
								v68 = tbl20

								flag = #v68.Tried > 200

								if flag then
									tbl20.Tried = {}
								end

								tbl16.Say(
									"none",
									"Hop " .. v49,
									"Chưa có server " .. v49 .. " mới, đang đợi finder..."
								)
								task.wait(8)
								return
							end

							local v82 = tbl16

							local v84, v85 = v82.Join(v81)
							local v86, v87, flag5, v88

							if v84 then
								local v89 = v79
								v86 = v84
								v87 = v85
								flag5 = v84
								v88 = v89
							else
								local v89 = v79
								v87 = v85
								v86 = v84
								flag5 = v87 == "gone"
								v88 = v89
							end

							local flag6 = flag5 or v87 == "joined"
							local flag7, v89

							if flag6 then
								flag7 = flag6
								v89 = v88
							else
								v89 = v88
								flag7 = v87 == "same"
							end

							local v90

							if flag7 then
								v90 = v89
								table.insert(tbl20.Tried, { Api = v81.Api, First = v81.First, Until = tick() + 300 })
							else
								v90 = v89
							end

							if not v86 then
								local v91 = table.pack(v90())

								if not v91[1] then
									v68 = tbl20

									flag = #v68.Tried > 200

									if flag then
										tbl20.Tried = {}
									end

									tbl16.Say(
										"none",
										"Hop " .. v49,
										"Chưa có server " .. v49 .. " mới, đang đợi finder..."
									)
									task.wait(8)
									return
								end

								local v92 = (v91[2])[2]
								local exitTo3 = nil

								while not tbl16.Usable(v92) do
									local v93 = table.pack(v90())

									if v93[1] then
										v92 = (v93[2])[2]
									else
										exitTo3 = 1
										break
									end
								end

								if exitTo3 == 1 then
									v68 = tbl20

									flag = #v68.Tried > 200

									if flag then
										tbl20.Tried = {}
									end

									tbl16.Say(
										"none",
										"Hop " .. v49,
										"Chưa có server " .. v49 .. " mới, đang đợi finder..."
									)
									task.wait(8)
									return
								end

								local v93 = tbl16

								local v95, v96 = v93.Join(v92)
								local v97, v98, flag8, v99

								if v95 then
									local v100 = v90
									v97 = v95
									v98 = v96
									flag8 = v95
									v99 = v100
								else
									local v100 = v90
									v98 = v96
									v97 = v95
									flag8 = v98 == "gone"
									v99 = v100
								end

								local flag9 = flag8 or v98 == "joined"
								local flag10, v100

								if flag9 then
									flag10 = flag9
									v100 = v99
								else
									v100 = v99
									flag10 = v98 == "same"
								end

								local v101

								if flag10 then
									v101 = v100
									table.insert(
										tbl20.Tried,
										{ Api = v92.Api, First = v92.First, Until = tick() + 300 }
									)
								else
									v101 = v100
								end

								if not v97 then
									local v102 = table.pack(v101())

									if not v102[1] then
										v68 = tbl20

										flag = #v68.Tried > 200

										if flag then
											tbl20.Tried = {}
										end

										tbl16.Say(
											"none",
											"Hop " .. v49,
											"Chưa có server " .. v49 .. " mới, đang đợi finder..."
										)
										task.wait(8)
										return
									end

									local v103 = (v102[2])[2]
									local exitTo4 = nil

									while not tbl16.Usable(v103) do
										local v104 = table.pack(v101())

										if v104[1] then
											v103 = (v104[2])[2]
										else
											exitTo4 = 1
											break
										end
									end

									if exitTo4 == 1 then
										v68 = tbl20

										flag = #v68.Tried > 200

										if flag then
											tbl20.Tried = {}
										end

										tbl16.Say(
											"none",
											"Hop " .. v49,
											"Chưa có server " .. v49 .. " mới, đang đợi finder..."
										)
										task.wait(8)
										return
									end

									local v104 = tbl16

									local v106, v107 = v104.Join(v103)
									local v108, v109, flag11, v110

									if v106 then
										local v111 = v101
										v108 = v106
										v109 = v107
										flag11 = v106
										v110 = v111
									else
										local v111 = v101
										v109 = v107
										v108 = v106
										flag11 = v109 == "gone"
										v110 = v111
									end

									local flag12 = flag11 or v109 == "joined"
									local flag13, v111

									if flag12 then
										flag13 = flag12
										v111 = v110
									else
										v111 = v110
										flag13 = v109 == "same"
									end

									local v112

									if flag13 then
										v112 = v111
										table.insert(
											tbl20.Tried,
											{ Api = v103.Api, First = v103.First, Until = tick() + 300 }
										)
									else
										v112 = v111
									end

									if not v108 then
										local v113 = table.pack(v112())

										if v113[1] then
											repeat
												local v114 = table.pack(v112())
											until not v114[1]

											v68 = tbl20

											flag = #v68.Tried > 200

											if flag then
												tbl20.Tried = {}
											end

											tbl16.Say(
												"none",
												"Hop " .. v49,
												"Chưa có server " .. v49 .. " mới, đang đợi finder..."
											)
											task.wait(8)
											return
										end

										v68 = tbl20

										flag = #v68.Tried > 200

										if flag then
											tbl20.Tried = {}
										end

										tbl16.Say(
											"none",
											"Hop " .. v49,
											"Chưa có server " .. v49 .. " mới, đang đợi finder..."
										)
										task.wait(8)
										return
									end
								end
							end

							task.wait(10)
						end

						return
					end

					v68 = tbl20

					flag = #v68.Tried > 200

					if flag then
						tbl20.Tried = {}
					end

					tbl16.Say("none", "Hop " .. v49, "Chưa có server " .. v49 .. " mới, đang đợi finder...")
					task.wait(8)
					return
				end

				v68 = tbl20

				if #v68.Tried > 200 then
					tbl20.Tried = {}
				end

				tbl16.Say("none", "Hop " .. v49, "Chưa có server " .. v49 .. " mới, đang đợi finder...")
				task.wait(8)
				return
			end

			tbl16.Say("err", "Hop " .. v49, tbl20.Why(v62))
			task.wait(10)
			return
		end
	end

	tbl16.ClearTab = function(arg)
		local v49 = ipairs
		local v50 = tbl16.Buttons[arg]
		local v51, tbl21

		if v50 then
			v51 = v49
			tbl21 = v50
		else
			v51 = v49
			tbl21 = {}
		end

		local v52, v53, v54 = v51(tbl21)
		local v55 = __geniter_packed(v52, v53, v54)
		local v56 = table.pack(v55())

		if v56[1] then
			local v57 = (v56[2])[2]

			while true do
				pcall(v57.Destroy, v57)
				local v58 = table.pack(v55())

				if v58[1] then
					v57 = (v58[2])[2]
				else
					break
				end
			end
		end

		tbl16.Buttons[arg] = {}
	end

	tbl16.AddButton = function(arg, arg2, arg3)
		local v49 = arg
		local v50 = arg2
		local v51 = arg3
		local flag = v50.Players >= v50.Max
		local v52, str

		if flag then
			v52 = flag
			str = "<font color='rgb(255,80,80)'>"
		else
			v52 = flag
			str = ""
		end

		local players = v50.Players
		local max = v50.Max

		local str2, str3, v53, str4

		if v52 then
			local v54 = players
			str2 = "/"
			str3 = " người"
			v53 = v54
			str4 = " (đầy)</font>"
		else
			local v54 = players
			str2 = "/"
			str4 = v52
			str3 = " người"
			v53 = v54
		end

		local str5 = str .. v53 .. str2 .. max .. str3 .. (str4 or "")
		local ageText = tbl18.AgeText
		local tbl21 = {}
		local v54 = str5
		local str6 = "Có từ: "
			.. tbl18.AgeText(v50.Age)
			.. " trước  |  Báo gần nhất: "
			.. ageText(v50.Seen)
			.. " trước"
		local flag2 = v50.Sea > 0
		local v55, str7

		if flag2 then
			v55 = str6
			str7 = "  |  Sea " .. v50.Sea
		else
			v55 = str6
			str7 = flag2
		end

		str7 = str7 or ""
		tbl21[1] = v55
		tbl21[2] = v54 .. str7
		local tab = v49.Tab
		local v56 = tab
		local button = tab.Button
		local v57 = v56
		local tbl22 = {}
		local detail = v50.Detail

		if detail then
			local v58 = button
			local v59 = v57
			local v60 = tbl22
			local v61 = detail
			local str8

			if v52 then
				str8 = "  [ĐẦY]"
			else
				str8 = ""
			end

			v60.Title = "#" .. v51 .. "  " .. v61 .. str8
			v60.Desc = table.concat(tbl21, "\n")

			local function callback()
				tbl16.Join(v50, true)
			end

			v60.Callback = callback
			local v63 = v58(v59, v60)
			table.insert(tbl16.Buttons[v49.Title], v63)
			return
		end

		local v58 = button
		local v59 = v57
		local v60 = tbl22
		local title = v49.Title

		v60.Title = "#" .. v51 .. "  " .. title .. (v52 and "  [ĐẦY]" or "")
		v60.Desc = table.concat(tbl21, "\n")

		local function callback()
			tbl16.Join(v50, true)
		end

		v60.Callback = callback
		local v62 = v58(v59, v60)
		table.insert(tbl16.Buttons[v49.Title], v62)
	end

	tbl16.Refresh = function(arg)
		local v49 = arg
		if v49.Busy then
			return
		end
		local now = tick()
		local refreshedAt = v49.RefreshedAt
		local v50, v51

		if refreshedAt then
			if now - refreshedAt < 4 then
				tbl11.Notify("Refresh", "Đợi vài giây rồi bấm lại", 3)
				return
			end
			v49.Busy = true
			v50 = tick
		else
			if now - 0 < 4 then
				tbl11.Notify("Refresh", "Đợi vài giây rồi bấm lại", 3)
				return
			end
			v49.Busy = true
			v50 = tick
		end

		v49.RefreshedAt = v50()
		local now2 = tick()
		local ok, result, result2 = pcall(tbl20.GetServers, v49.Api)
		v49.Busy = false

		local v61, str, v62, clearTab

		if ok then
			v61 = now2
			str = result2
			v62 = result
			clearTab = tbl16.ClearTab
		else
			v61 = now2
			warn("[Night Hub]", result)
			str = "offline"
			v62 = nil
			clearTab = tbl16.ClearTab
		end

		clearTab(v49.Title)

		if v62 then
			local v63, v64, v65 = ipairs(v62)
			local v66 = __geniter_packed(v63, v64, v65)
			local v67 = table.pack(v66())

			if v67[1] then
				local v68 = (v67[2])[1]
				local v69 = (v67[2])[2]

				while true do
					tbl16.AddButton(v49, v69, v68)
					local v70 = table.pack(v66())

					if not v70[1] then
						break
					end

					v68 = (v70[2])[1]
					v69 = (v70[2])[2]
				end
			end

			if #v62 == 0 then
				tbl11.Notify("Refresh " .. v49.Title, "Chưa có server nào, thử lại sau 30s", 6)
				return
			end
			tbl11.Notify(
				"Refresh " .. v49.Title,
				string.format("%d server (%.1fs), bấm vào server để vào", #v62, tick() - v61),
				6
			)
			return
		end

		tbl11.Notify("Refresh " .. v49.Title, tbl20.Why(str), 7)
	end

	tbl14.LoadMap = function()
		local ok, result = pcall(require, ReplicatedStorage.Global)

		if ok then
			if type(result) ~= "table" then
				return
			end

			if type(result.fakeIslandMap) ~= "table" then
				return
			end
			local tbl21 = {}

			local v49 = __geniter_packed(result.fakeIslandMap, nil, nil)
			local t462_662_d1_1 = table.pack(v49())

			if t462_662_d1_1[1] then
				local v50 = (t462_662_d1_1[2])[2]

				while true do
					local part = Instance.new("Part")
					part.Transparency = 1
					part.CanCollide = false
					part.CanQuery = false
					part.Anchored = true
					part.Size = Vector3.zero
					part.CFrame = CFrame.new(v50.Position)
					part:AddTag("LoDPosition")
					part.Parent = Workspace.CurrentCamera
					table.insert(tbl21, part)
					local v51 = table.pack(v49())

					if v51[1] then
						v50 = (v51[2])[2]
					else
						break
					end
				end
			end

			local v50 = tbl21

			local function fn4()
				local v51 = __geniter_packed(result.fakeIslandMap, nil, nil)
				local v52 = table.pack(v51())

				if not v52[1] then
					return true
				end

				local v53 = (v52[2])[2]

				while v53.CurrentState do
					if v53.CurrentlyLoading then
						return false
					end
					local v54 = table.pack(v51())
					if not v54[1] then
						return true
					end

					v53 = (v54[2])[2]
					continue
				end

				return false
			end

			local now = os.clock()

			local v52 = fn4
			local n19 = now + 60

			while true do
				task.wait(1)
				if not (v52(495573092) or os.clock() > n19) then
					continue
				end
				break
			end

			Workspace:SetAttribute("IslandLODDisabled", true)
			local newIslandLOD = Players.LocalPlayer.PlayerScripts:FindFirstChild("NewIslandLOD")

			if newIslandLOD then
				newIslandLOD.Disabled = true
			end

			local v53 = __geniter_packed(v50, nil, nil)
			local v54 = table.pack(v53())

			if v54[1] then
				local v55 = (v54[2])[2]

				while true do
					v55:Destroy()
					local v56 = table.pack(v53())

					if v56[1] then
						v55 = (v56[2])[2]
					else
						break
					end
				end
			end

			return
		end
	end

	tbl14.InMirror = function(arg)
		return (arg - Vector3.new(-2089.87, 4536.92, -14800.01)).Magnitude < 1100
	end

	tbl17.EnterCakeMirror = function(arg)
		local v49 = arg

		if v49.Name ~= "Cake Prince" and v49.Name ~= "Dough King" then
			return false
		end

		local humanoidRootPart = v49:FindFirstChild("HumanoidRootPart")
		local v50 = tbl14.GetRoot()

		if not humanoidRootPart then
			return false
		end

		local v51 = humanoidRootPart
		local v52 = v50

		if not v52 then
			return false
		end

		if tbl14.InMirror(v52.Position) then
			return false
		end
		local inMirror = tbl14.InMirror
		local position = v51.Position

		local v59, now, mirrorAt, v60, v61, v62, v63, now2, mirrorFailAt, v64, v65, v66, v67, v68, v69, v70, v71, cakeLoaf, v72, v73, v74, v75, v76, bigMirror, main, kind, v77, v78, v79, v80, delay, n16, fn4, v81, v82, v83, v84, v85, v86, v87, v88, now3, mirrorFailAt2, v89

		if inMirror(position) then
			v59 = v52
			now = os.clock()
			mirrorAt = tbl17.MirrorAt

			if mirrorAt then
				v60 = v59
				v61 = now
				v62 = v60
				if v61 - mirrorAt < 3 then
					return true
				end
				v63 = v62
				now2 = os.clock()
				mirrorFailAt = tbl17.MirrorFailAt

				if mirrorFailAt then
					v65 = now2
					v66 = mirrorFailAt
					v67 = v63
					v68 = v65
					v69 = v67
					v70 = v66

					if not (v68 - v70 < 20) then
						v71 = v69
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v72 = v71
							v73 = cakeLoaf
							v74 = v72
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				else
					v82 = v63
					v83 = now2
					v84 = v82

					if not (v83 - -100 < 20) then
						v71 = v84
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v85 = v71
							v73 = cakeLoaf
							v74 = v85
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				end
			else
				v86 = v59
				v87 = now
				v88 = v86
				if v87 - -100 < 3 then
					return true
				end
				v63 = v88
				now3 = os.clock()
				mirrorFailAt2 = tbl17.MirrorFailAt

				if mirrorFailAt2 then
					v65 = now3
					v66 = mirrorFailAt2
					v67 = v63
					v68 = v65
					v69 = v67
					v70 = v66

					if not (v68 - v70 < 20) then
						v71 = v69
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v72 = v71
							v73 = cakeLoaf
							v74 = v72
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				else
					v89 = v63
					v83 = now3
					v84 = v89

					if not (v83 - -100 < 20) then
						v71 = v84
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v85 = v71
							v73 = cakeLoaf
							v74 = v85
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				end
			end
		else
			if tbl14.GetDistance(v51.Position) < 1000 then
				return false
			end
			v59 = v52
			now = os.clock()
			mirrorAt = tbl17.MirrorAt

			if mirrorAt then
				v60 = v59
				v61 = now
				v62 = v60
				if v61 - mirrorAt < 3 then
					return true
				end
				v63 = v62
				now2 = os.clock()
				mirrorFailAt = tbl17.MirrorFailAt

				if mirrorFailAt then
					v65 = now2
					v66 = mirrorFailAt
					v67 = v63
					v68 = v65
					v69 = v67
					v70 = v66

					if not (v68 - v70 < 20) then
						v71 = v69
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v72 = v71
							v73 = cakeLoaf
							v74 = v72
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				else
					v82 = v63
					v83 = now2
					v84 = v82

					if not (v83 - -100 < 20) then
						v71 = v84
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v85 = v71
							v73 = cakeLoaf
							v74 = v85
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				end
			else
				v86 = v59
				v87 = now
				v88 = v86
				if v87 - -100 < 3 then
					return true
				end
				v63 = v88
				now3 = os.clock()
				mirrorFailAt2 = tbl17.MirrorFailAt

				if mirrorFailAt2 then
					v65 = now3
					v66 = mirrorFailAt2
					v67 = v63
					v68 = v65
					v69 = v67

					if not (v68 - v66 < 20) then
						v71 = v69
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v72 = v71
							v73 = cakeLoaf
							v74 = v72
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81
						bigMirror = cakeLoaf

						if bigMirror then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				else
					v89 = v63
					v83 = now3
					v84 = v89

					if not (v83 - -100 < 20) then
						v71 = v84
						cakeLoaf = Workspace.Map:FindFirstChild("CakeLoaf")

						if cakeLoaf then
							v85 = v71
							v73 = cakeLoaf
							v74 = v85
							v75 = v73
							v76 = v75
							bigMirror = v75:FindFirstChild("BigMirror")

							if bigMirror then
								main = v76.BigMirror:FindFirstChild("Main")

								if main then
									kind = type(firetouchinterest)

									if kind ~= "function" then
										return false
									end

									if not main:FindFirstChildOfClass("TouchTransmitter") then
										return false
									end

									v78 = main
									tbl17.MirrorAt = os.clock()
									tbl14.CancelTween()
									firetouchinterest(v74, v78, 0)
									task.wait()
									v79 = firetouchinterest

									v79(v74, v78, 1)
									delay = task.delay

									fn4 = function()
										local v90 = tbl14.GetRoot()

										if v90 and not tbl14.InMirror(v90.Position) then
											tbl17.MirrorFailAt = os.clock()
										end
									end

									delay(3, fn4)
									return true
								end
							end

							return false
						end

						v81 = v71
						v76 = cakeLoaf
						v74 = v81

						if cakeLoaf then
							main = v76.BigMirror:FindFirstChild("Main")

							if main then
								kind = type(firetouchinterest)

								if kind ~= "function" then
									return false
								end

								if not main:FindFirstChildOfClass("TouchTransmitter") then
									return false
								end

								v78 = main
								tbl17.MirrorAt = os.clock()
								tbl14.CancelTween()
								firetouchinterest(v74, v78, 0)
								task.wait()
								v79 = firetouchinterest

								v79(v74, v78, 1)
								delay = task.delay

								fn4 = function()
									local v90 = tbl14.GetRoot()

									if v90 and not tbl14.InMirror(v90.Position) then
										tbl17.MirrorFailAt = os.clock()
									end
								end

								delay(3, fn4)
								return true
							end
						end

						return false
					end
				end
			end
		end

		return false
	end

	tbl17.Kill = function(arg, arg2)
		local v49 = nil
		local str = nil

		while true do
			local v50 = v49
			local v51 = str
			local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
			local flag = tbl9["Select Tool"] == "Blox Fruit"
			local v52, fruitOffset

			if flag then
				local v53 = v51
				v52 = humanoidRootPart
				local v54 = v50
				fruitOffset = tbl.FruitOffset
				v49 = v54
				str = v53
			else
				local v53 = v50
				local v54 = v51
				v52 = humanoidRootPart
				fruitOffset = flag
				v49 = v53
				str = v54
			end

			fruitOffset = fruitOffset or tbl.FarAbove

			if not tbl17.EnterCakeMirror(arg) then
				if not Players.LocalPlayer.Character:FindFirstChild("HasBuso") then
					tbl11.Remote("Buso")
				end

				local equipWeapon2 = tbl12.EquipWeapon
				local selectTool = tbl9["Select Tool"]

				if selectTool then
					v49 = equipWeapon2
					str = selectTool
				else
					v49 = equipWeapon2
					str = "Melee"
				end

				v49(str)

				if v52 then
					tbl14.MoveTo(v52.CFrame * fruitOffset)
				end
			end

			task.wait()
			local running = tbl.Running
			local flag2 = not running
			local flag3

			if running then
				flag3 = not tbl9[arg2]
			else
				flag3 = flag2
			end

			flag3 = flag3 or not arg.Parent or not tbl13.IsAlive(arg)
			if not flag3 then
				continue
			end
			break
		end
	end

	local function bossStep()
		local v50 = tbl9

		local v51 = v50
		local str, exitTo3, selectBoss, v52, str2, exitTo2, v53, v54, v55, kill, v56, v57

		if v51["Auto Kill Boss"] then
			str = "Auto Kill Boss"
			exitTo3 = nil

			while true do
				selectBoss = tbl9["Select Boss"]
				v52 = tbl13
				str2 = "Find"
				exitTo2 = nil

				while true do
					v53 = v52[str2](selectBoss)

					if v53 then
						exitTo2 = 1
						break
					else
						v54 = selectBoss

						if tbl9["Auto Kill Boss [HOP]"] then
							exitTo2 = 2
							break
						elseif not v51 then
							str = "Auto Kill Boss"
							selectBoss = tbl9["Select Boss"]
							v52 = tbl13
							str2 = "Find"
							continue
						end

						break
					end
				end

				if exitTo2 == 1 then
					exitTo3 = 1
					break
				elseif exitTo2 == 2 then
					tbl16.Hop(v54)

					if not v51 then
						str = "Auto Kill Boss"
						continue
					end

					exitTo3 = 2
					break
				end

				break
			end

			if exitTo3 ~= 1 then
				return
			end
		else
			if not tbl9["Auto Kill Boss [HOP]"] then
				return
			end
			str = "Auto Kill Boss [HOP]"
			local exitTo = nil

			while true do
				selectBoss = tbl9["Select Boss"]
				v52 = tbl13
				str2 = "Find"
				v53 = v52[str2](selectBoss)

				if v53 then
					exitTo = 1
					break
				else
					v54 = selectBoss

					if not tbl9["Auto Kill Boss [HOP]"] then
						if not v51 then
							str = "Auto Kill Boss"
							continue
						end

						exitTo = 2
						break
					end
				end

				break
			end

			if exitTo == 1 then
				v55 = v53

				if selectBoss == "Elite" then
					tbl11.Remote("EliteHunter")
					kill = tbl17.Kill
					v56 = v55
					v57 = str
				else
					kill = tbl17.Kill
					v56 = v55
					v57 = str
				end

				kill(v56, v57)
				return
			end

			if exitTo == 2 then
				return
			end
			tbl16.Hop(v54)
			if v51 then
				return
			end
			str = "Auto Kill Boss"
			exitTo3 = nil

			while true do
				selectBoss = tbl9["Select Boss"]
				v52 = tbl13
				str2 = "Find"
				exitTo2 = nil

				while true do
					v53 = v52[str2](selectBoss)

					if v53 then
						exitTo2 = 1
						break
					else
						v54 = selectBoss

						if tbl9["Auto Kill Boss [HOP]"] then
							exitTo2 = 2
							break
						elseif not v51 then
							str = "Auto Kill Boss"
							selectBoss = tbl9["Select Boss"]
							v52 = tbl13
							str2 = "Find"
							continue
						end

						break
					end
				end

				if exitTo2 == 1 then
					exitTo3 = 1
					break
				elseif exitTo2 == 2 then
					tbl16.Hop(v54)

					if not v51 then
						str = "Auto Kill Boss"
						continue
					end

					exitTo3 = 2
					break
				end

				break
			end

			if exitTo3 ~= 1 then
				if exitTo3 == 2 then
					return
				else
					return
				end
			end
		end

		v55 = v53

		if selectBoss == "Elite" then
			tbl11.Remote("EliteHunter")
			kill = tbl17.Kill
			v56 = v55
			v57 = str
		else
			kill = tbl17.Kill
			v56 = v55
			v57 = str
		end

		kill(v56, v57)
	end

	tbl17.BossStep = bossStep

	local function buyGhoul()
		tbl12.EquipTool("Hellfire Torch")
		task.wait(0.5)
		if tbl14.GetDistance(tbl.GhoulShop.Position) > 15 then
			tbl14.MoveTo(tbl.GhoulShop)
			return
		end
		tbl11.Remote("Ectoplasm", "BuyCheck", 4)
		tbl11.Remote("Ectoplasm", "Buy", 4)
	end

	tbl17.BuyGhoul = buyGhoul

	tbl17.GhoulStep = function()
		if tbl9["Auto Ghoul"] then
			if Workspace:GetAttribute("MAP") ~= "Sea2" then
				return
			end

			if Players.LocalPlayer.Data.Race.Value == "Ghoul" then
				return
			end

			if tbl12.FindTool("Hellfire Torch") then
				tbl17.BuyGhoul()
				return
			end
			local v51 = tbl13.Find("Cursed Captain")
			if v51 then
				tbl17.Kill(v51, "Auto Ghoul")
				return
			end
			tbl16.Hop("Cursed Captain", true)
			return
		end
	end

	tbl17.OpenTushitaDoor = function()
		local v51 = nil

		if tbl12.FindTool("Holy Torch") then
			tbl12.EquipTool("Holy Torch")
			local tbl21 = { v51, 0, 1, nil, 5 }
			local v52 = tbl21[2]

			while true do
				local n14 = v52 + 1
				local v53 = n14
				tbl21[2] = v53

				if not (n14 <= 5) then
					break
				end

				tbl11.Remote("TushitaProgress", "Torch", v53)
				v52 = tbl21[2]
			end

			return
		end

		if tbl13.Find("rip_indra") then
			tbl14.MoveTo(tbl.TushitaGate)
			return
		end

		if tbl9["Auto Tushita [HOP]"] then
			tbl16.Hop("rip_indra", true)
		end
	end

	local function tushitaStep()
		if tbl9["Auto Tushita"] then
			if tbl12.GetItem("Tushita") then
				return
			end
			local TushitaProgress = tbl11.Remote("TushitaProgress")

			if type(TushitaProgress) == "table" then
				if TushitaProgress.OpenedDoor then
					local Longma = tbl13.Find("Longma")
					if Longma then
						tbl17.Kill(Longma, "Auto Tushita")
						return
					end
					tbl11.Notify("Auto Tushita", "Longma Boss not spawn!", 5)
					task.wait(5.5)
					return
				end

				tbl17.OpenTushitaDoor()
				return
			end

			tbl17.OpenTushitaDoor()
			return
		end
	end

	tbl17.TushitaStep = tushitaStep

	tbl17.BuySword = function(arg)
		local LegendarySwordDealer = tbl11.Remote("LegendarySwordDealer", "1")

		if LegendarySwordDealer == arg then
			tbl11.Notify("Buy Sword Success!", LegendarySwordDealer, 2)
			tbl11.Remote("LegendarySwordDealer", "2")
			return
		end

		tbl16.Hop("Sword", true)
	end

	local function tripleKatanaStep()
		if tbl9["Auto True Triple Katana"] then
			local v53 = tbl12.FirstMissing(tbl.TripleKatana)
			if v53 then
				tbl17.BuySword(v53)
				return
			end
			local v54 = tbl12.FirstUnmastered(tbl.TripleKatana)
			if v54 then
				tbl11.Remote("LoadItem", v54)
				return
			end
			local remote = tbl11.Remote

			if remote("MysteriousMan", "1") == 0 then
				tbl11.Remote("MysteriousMan", "2")
			end

			return
		end
	end

	tbl17.TripleKatanaStep = tripleKatanaStep

	tbl17.LegendarySwordStep = function()
		if tbl9["Auto Buy Legendary Sword"] then
			local LegendarySwordDealer = tbl11.Remote("LegendarySwordDealer", "1")

			if not LegendarySwordDealer then
				return
			end

			tbl11.Notify("Buy Sword Success!", LegendarySwordDealer, 2)
			tbl11.Remote("LegendarySwordDealer", "2")
			task.wait(1)
			return
		end
	end

	tbl17.Run = function(arg, arg2)
		task.spawn(function()
			while tbl.Running do
				local ok, result = pcall(arg)

				if not ok then
					warn("[Night Hub]", result)
				end

				task.wait(arg2)
			end
		end)
	end

	tbl18.AgeText = function(arg)
		local str = arg <= 60 and "rgb(3, 252, 23)"

		if str then
			str = str or "rgb(255, 0, 0)"
		else
			str = arg <= 150 and "rgb(163, 181, 24)"

			if not (arg <= 0) then
				str = str or "rgb(255, 0, 0)"
			end
		end

		local str2 = arg < 60 and arg .. "s"

		if not str2 then
			str2 = arg < 3600 and math.floor(arg / 60) .. " phút"
		end

		return "<font color='"
			.. str
			.. "'>"
			.. (str2 or string.format("%dh%02d", arg // 3600, arg % 3600 // 60))
			.. "</font>"
	end

	local function toggle(arg, arg2, arg3)
		local toggle2 = arg.Toggle
		local v54 = arg
		local tbl21 = { Title = arg2, Desc = arg3 or "" }
		local v55 = tbl9[arg2]

		if v55 then
			tbl21.Value = v55
		else
			tbl21.Value = false
		end

		tbl21.Callback = function(arg4)
			local flag = false

			while not flag do
				tbl10.Save(arg2, arg4)
				flag = true
			end
		end

		toggle2(v54, tbl21)
	end

	tbl18.Toggle = toggle

	tbl18.Dropdown = function(arg, arg2, arg3, arg4)
		arg:Dropdown({
			Title = arg2,
			Desc = arg3,
			Values = arg4,
			Value = tbl9[arg2] or "",
			Callback = function(arg5)
				local flag = false

				while not flag do
					tbl10.Save(arg2, arg5)
					flag = true
				end
			end,
		})
	end

	tbl18.BuildGeneral = function(arg)
		local n15 = 1977727747
		local n16 = 3025055885
		local v55 = arg:Section({ Title = "General Tab", Opened = true })
		local v56 = v55:Tab({ Title = "Information", Icon = "info" })
		local v57 = v55:Tab({ Title = "Teleport", Icon = "map-pin" })
		local v58 = v55:Tab({ Title = "Farming", Icon = "swords" })
		v56:Paragraph({ Title = "Owner Information", Desc = "Name: Luong Minh Nghia\nAge: 14\nBirthDay: 12/8" })
		v56:Code({ Title = "Invite Link", Code = "https://discord.gg/nph6DJamMU" })
		local v59 = v58

		v56:Code({
			Title = "Infinite Yield",
			Code = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/edgeiy/infiniteyield/master/source"))()',
		})

		local n17 = 3231136193 + n16
		v56:Section({ Title = "Server Finder" })
		tbl18.FinderStatus = v56:Paragraph({ Title = "Trạng thái finder", Desc = tbl20.ReportText() })
		v56:Section({ Title = "Status Boss" })
		local v60 = tbl18
		local v61 = v56:Paragraph({ Title = "Boss Check", Desc = tbl13.StatusText() })
		v60.BossStatus = v61
		local v62 = v57

		for _, travel in ipairs(tbl.Travels) do
			local v64 = v62

			local v66 = v64
			local button = v66.Button
			local tbl21 = { Title = travel.Title, Desc = travel.Desc }
			local n18 = n17 + 2425399563

			local function callback()
				local v67 = tbl11
				local str

				if bit32.bxor(n18, 445081922) == 240319421 then
					n18 = bit32.bxor(n18, 843780113)
					str = "Remote"
				else
					str = "Remote"
				end

				v67[str](travel.Remote)
			end

			n18 = bit32.bxor(n18, n15 - 1681004318)
			tbl21.Callback = callback
			button(v66, tbl21)

			v62 = v66
		end

		tbl18.Dropdown(v59, "Select Tool", "Vũ khí dùng để đánh (mặc định Melee)", tbl.ToolTypes)
		tbl18.Dropdown(v59, "Select Boss", "Boss muốn đánh / hop tới", tbl.SelectableBosses)
		tbl18.Toggle(v59, "Auto Execute Script", "Tự chạy lại script sau khi đổi server")
		tbl18.Toggle(v59, "Auto Kill Boss", "Tự bay tới và đánh boss đã chọn")
		tbl18.Toggle(v59, "Auto Kill Boss [HOP]", "Không có boss thì tự hop sang server có boss")
		tbl18.Toggle(
			v59,
			"Stop when have legendary items",
			"Dừng hop khi có God's Chalice / Fist Of Darkness / Hellfire Torch"
		)
		tbl18.Toggle(v59, "Auto Buy Legendary Sword", "Tự mua kiếm huyền thoại khi gặp lái buôn (Sea 2)")
		v59:Section({ Title = "Item" })
		tbl18.Toggle(v59, "Auto Tushita", "Mở cửa Tushita + đánh Longma")
		tbl18.Toggle(v59, "Auto Tushita [HOP]", "Hop tìm rip_indra để mở cửa Tushita")
		tbl18.Toggle(v59, "Auto True Triple Katana", "Mua + cày mastery 3 kiếm rồi đổi True Triple Katana")
		v59:Section({ Title = "Race" })
		tbl18.Toggle(v59, "Auto Ghoul", "Hop Cursed Captain lấy Hellfire Torch, đổi tộc Ghoul (Sea 2)")
	end

	tbl18.BuildHop = function(arg)
		local v55 = arg:Section({ Title = "Hop Tab", Opened = true })
		local v56, v57, v58 = ipairs(tbl.HopTabs)

		for _, v61 in v56, v57, v58 do
			local tab = v55.Tab
			local v62 = v55
			local tbl21 = { Title = v61.Title }
			local icon = v61.Icon
			local v63, v64, v65, icon2, v66, v67

			if icon then
				v63 = tab
				v64 = v62
				v65 = tbl21
				icon2 = icon
			else
				v63 = tab
				v64 = v62
				v65 = tbl21
				icon2 = "server"
			end

			v65.Icon = icon2
			v61.Tab = v63(v64, v65)
			tbl16.Buttons[v61.Title] = {}

			v61.Tab:Button({
				Title = "Refresh List",
				Desc = "Tìm server " .. v61.Title .. " (server mới nhất ở trên, server đầy ở cuối)",
				Callback = function()
					local flag = false

					while not flag do
						task.spawn(tbl16.Refresh, v61)
						flag = true
					end
				end,
			})
		end
	end

	tbl18.Build = function()
		local details = v5.Details
		local flag = type(details) == "table"
		local v55, flag2

		if flag then
			v55 = details
			flag2 = v55.version ~= nil
		else
			v55 = details
			flag2 = flag
		end

		flag2 = flag2 and v55.version ~= "Free"
		local ui = tbl11.UI
		local createWindow = ui.CreateWindow
		local v56 = ui
		local tbl21 = {}
		local version = tbl.Version
		local v57 = flag2
		local v58, v59, v60, v61, str

		if v57 then
			v58 = createWindow
			v59 = v56
			v60 = tbl21
			v61 = version
			str = "<font color='rgb(255,255,0)'>[PREMIUM]</font>"
		else
			v58 = createWindow
			v59 = v56
			v60 = tbl21
			v61 = version
			str = v57
		end

		v60.Title = "Night Hub Hop Boss " .. v61 .. " " .. (str or "[FREE]")
		v60.Icon = "rbxassetid://117874257607161"
		v60.IconThemed = true
		v60.IconSize = 40
		v60.Author = "By @_luongminhnghia | discord.gg/NightHub"
		v60.Folder = "NightHubHopBoss"
		v60.Size = UDim2.new(0, 500, 0, 460)
		v60.Transparent = true
		v60.Theme = "Dark"
		v60.SideBarWidth = 200
		v60.ScrollBarEnabled = true
		v60.Debug = true
		local v62 = v58(v59, v60)
		v62:SetToggleKey(Enum.KeyCode.RightControl)
		tbl18.BuildGeneral(v62)
		tbl18.BuildHop(v62)
		v62:SelectTab(1)
		tbl18.Window = v62
	end

	if type(getgenv().NightHubHopStop) == "function" then
		pcall(getgenv().NightHubHopStop)
	end

	getgenv().NightHubHopStop = function()
		local n15 = 1
		local flag = false

		while not flag do
			if n15 <= 1 then
				tbl.Running = false
				tbl14.CancelTween()

				if tbl18.Window then
					n15 = 2
					flag = false
				else
					n15 = 0
					flag = true
				end

				continue
			else
				pcall(tbl18.Window.Destroy, tbl18.Window)
				n15 = 0
			end

			flag = true
		end
	end

	if tbl20.Sender() then
		tbl11.JoinTeam()
		local readJson = tbl10.ReadJson
		local configFolder = tbl.ConfigFolder

		tbl9 = readJson(configFolder .. "/" .. Players.LocalPlayer.Name .. "-Gay.json") or {}
		local v61 = tbl10.ReadJson(tbl.BlacklistFile)
		local str, tbl21

		if v61 then
			str = "JobIds"
			tbl21 = v61
		else
			str = "JobIds"
			tbl21 = {}
		end

		tbl10[str] = tbl21
		pcall(require, ReplicatedStorage.Controllers.UI.Inventory)
		tbl12.ItemId = require(ReplicatedStorage.Economy.ItemId)
		tbl12.Service = require(ReplicatedStorage.ItemReplicationService)
		tbl12.Keys = require(ReplicatedStorage.ItemReplicationService.KEYS)

		if
			not Workspace.Map:FindFirstChild("Temple of Time")
			and ReplicatedStorage:FindFirstChild("MapStash")
			and ReplicatedStorage.MapStash:FindFirstChild("Temple of Time")
		then
			ReplicatedStorage.MapStash["Temple of Time"].Parent = Workspace.Map
		end

		tbl15.Setup()
		tbl11.UI = loadstring(game:HttpGet(tbl.UiUrl))()
		tbl18.Build()
		Players.LocalPlayer.OnTeleport:Connect(tbl11.QueueOnTeleport)
		task.spawn(tbl14.LoadMap)
		tbl17.Run(tbl17.BossStep)
		tbl17.Run(tbl17.GhoulStep)
		tbl17.Run(tbl17.TushitaStep)
		tbl17.Run(tbl17.TripleKatanaStep)
		tbl17.Run(tbl17.LegendarySwordStep)
		tbl17.Run(tbl15.Attack, 0.03)
		tbl17.Run(tbl14.Release, 0.5)

		tbl17.Run(function()
			local flag = false

			while not flag do
				tbl18.BossStatus:SetDesc(tbl13.StatusText())
				tbl18.FinderStatus:SetDesc(tbl20.ReportText())
				flag = true
			end
		end, 1)

		task.delay(5, function()
			local flag = false

			while not flag do
				tbl17.Run(tbl20.Report, 5)
				flag = true
			end
		end)

		return
	end

	warn("[Night Hub] Missing Http Request")
	return
end
