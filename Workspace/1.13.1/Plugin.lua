-- @ScriptType: Script
-- @RunContext: 0


--!native

-- By Roller_Bott
---------------------------------------------------]
-- TODO --

--| ISSUES |--
--> 

--| URGENT |--
--> Let user choose file path to push to

--| OTHER |--
--> Revamp GUI:
----> [Animations]
----> [Fullscreen mode]
----> [Splashscreen]
----> [Tutorial]
----> [Checkbox settings for more detail]
----> [Dropdowns and topbar navigation option]
----> [Commission UI artist?]
--> Use flow charts to plan
--> Find a development team

---------------------------------------------------]

const StudioService = game:GetService("StudioService")
const Selection = game:GetService("Selection")

task.wait(1.5) ------------------------------------]
---------------------------------------------------]

---------------------------------------------------
---- STUDIO CHECK
if game["Run Service"]:IsEdit() then

	---------------------------------------------------
	-- VERSION CHECK
	local success, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfoAsync(138677233030370, Enum.InfoType.Asset) end)

	if success then
		local current_upd = info.Description
		local current_upd_header = current_upd:match("Version:%s*v[%d%.-]+")

		if not current_upd_header then return end
		current_upd_info = current_upd_header:match("v[%d%.-]+")

		if current_upd_info ~= script:GetAttribute("v") then
			warn("VERSION CHECK FAILED: "..current_upd_info.." ~= "..script:GetAttribute("v").."!")
			task.delay(3, function() warn("✕ | A new version of Git Sync is available! Please update your plugin as soon as possible! | ✕") end)
		else
			task.delay(3, function() warn("✓ | Your Git Sync plugin is up-to-date! | ✓") end)
		end
	else
		warn("Failed to retrieve product info. Please make sure your plugin is up-to-date.")
	end

	---------------------------------------------------
	-- GLOBALS
	local toolbar = plugin:CreateToolbar("GitSync")
	local mainBTN = toolbar:CreateButton("Push/Pull/Update", "Push, Pull, and Update Selected Scripts to and from GitHub", "rbxassetid://120039353796013", "F Menu")
	local settingsBTN = toolbar:CreateButton("Settings", "Configure GitSync Settings", "rbxassetid://140418971118966", "F Config")
	local infoBTN = toolbar:CreateButton("Info", "Help, Source Code, and more!", "rbxassetid://76424011275500", "F Info")

	local mouse = plugin:GetMouse()

	local isOpenMain = false
	local isOpenSettings = false
	local isOpenInfo = false

	local waiting = false
	local running = true
	local waitTime = 1
	
	local selectedscriptrows = {}

	const Gitsync = require("@self/Data")

	const CoreGui = game:GetService("CoreGui")
	const Style = require("@self/Style")
	const Interactions = require("@self/Interactions")
	const Functions = require("@self/Functions")

	---------------------------------------------------
	-- SETTINGS
	local repo_init = plugin:GetSetting(Gitsync.Settings.REPOSITORY) or ""
	plugin:SetSetting(Gitsync.Settings.REPOSITORY, repo_init)

	local token_init = plugin:GetSetting(Gitsync.Settings.TOKEN) or ""
	plugin:SetSetting(Gitsync.Settings.TOKEN, token_init)

	local branch_init = plugin:GetSetting(Gitsync.Settings.BRANCH) or "main"
	plugin:SetSetting(Gitsync.Settings.BRANCH, branch_init)
	local past_branch = branch_init

	local outputEnabled_init = plugin:GetSetting(Gitsync.Settings.OUTPUTENABLED) or true
	plugin:SetSetting(Gitsync.Settings.OUTPUTENABLED, outputEnabled_init)
	---------------------------------------------------
	-- INITIALIZATION
	Style.Init(plugin)
	Functions.Init(plugin)
	Interactions.Init(plugin)

	---------------------------------------------------
	-- PLUGIN INTERFACE SETUP
	----> Find UI
	local ui = script:FindFirstChild("GitSyncUI")
	local settingsui = script:FindFirstChild("SettingsUI")
	local infoui = script:FindFirstChild("InfoUI")

	assert(ui, "Main UI not found in the script!")
	assert(settingsui, "Settings UI not found in the script!")
	assert(infoui, "Info UI not found in the script!")

	----> Initialize widgets
	local widgetInfo = DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Float, false, false, 300, 500, 300, 200)
	local explorer_widget = plugin:CreateDockWidgetPluginGuiAsync("GitHubSyncExplorer", widgetInfo)
	local explorer_frame = script.ExplorerWindow:Clone()
	explorer_widget.Title = "Git Explorer - "..plugin:GetSetting(Gitsync.Settings.BRANCH)
	explorer_frame.Parent = explorer_widget
	explorer_frame.Size = UDim2.fromScale(1,1)

	----> Put temporary plugin UI templates in CoreUI
	local uiClone, settingsuiClone, infouiClone = ui:Clone(), settingsui:Clone(), infoui:Clone()
	uiClone.Enabled = false; settingsuiClone.Enabled = false; infouiClone.Enabled = false;
	uiClone.Parent = CoreGui; settingsuiClone.Parent = CoreGui; infouiClone.Parent = CoreGui;

	----> Connect functions to remote UI
	mainBTN.Click:Connect(function() isOpenMain = not(isOpenMain); uiClone.Enabled = isOpenMain; end)
	settingsBTN.Click:Connect(function() isOpenSettings = not(isOpenSettings); settingsuiClone.Enabled = isOpenSettings; end)
	infoBTN.Click:Connect(function() isOpenInfo = not(isOpenInfo); infouiClone.Enabled = isOpenInfo; end)

	----> Connect function for unloading behavior
	plugin.Unloading:Connect(function()

		running = false
		if uiClone then uiClone:Destroy() end
		if settingsuiClone then settingsuiClone:Destroy() end
		if infouiClone then infouiClone:Destroy() end	
		if explorer_widget then explorer_widget:Destroy() end

	end)

	----> Initialize UI input behavior
	local frame = uiClone.Frame
	local settingsFrame = settingsuiClone.Frame
	local infoFrame = infouiClone.Frame

	local pushButton = frame.Buttons.PushBTN
	local pullButton = frame.Buttons.PullBTN
	local loadRepoButton = frame.Buttons.ViewRepoBTN
	local loadBranchesButton = settingsFrame.LoadBranches
	local refreshButton = explorer_frame.Buttons.RefreshBTN
	local backButton = explorer_frame.Buttons.BackButton
	local pullFolderButton = explorer_frame.Buttons.PullFolderBTN

	local settingBTN_template = settingsFrame.ScrollingFrame.template

	local repoBox, tokenBox, branchBox = frame.repoBOX, frame.tokenBOX, settingsFrame.branchBOX
	repoBox.Text, tokenBox.Text, branchBox.Text = repo_init, token_init, branch_init

	----> Make UI frames draggable
	Style.makeDraggable(frame); Style.makeDraggable(settingsFrame); Style.makeDraggable(infoFrame);

	----> Setup tooltips for buttons
	Style.addTooltip(pushButton, "Push selected to Github"); Style.addTooltip(pullButton, "Pull selected from GitHub")
	Style.addTooltip(loadRepoButton, "View Repository"); Style.addTooltip(refreshButton, "Refresh viewer")
	Style.addTooltip(pullFolderButton, "Pull current directory")

	----> Set up close-window functionality
	frame.Close.MouseButton1Click:Connect(function() isOpenMain = not(isOpenMain); uiClone.Enabled = isOpenMain; end)
	settingsFrame.Close.MouseButton1Click:Connect(function() isOpenSettings = not(isOpenSettings); settingsuiClone.Enabled = isOpenSettings; end)
	infoFrame.Close.MouseButton1Click:Connect(function() isOpenInfo = not(isOpenInfo); infouiClone.Enabled = isOpenInfo; end)

	----> Make window refresh button functional
	refreshButton.MouseButton1Click:Connect(function()
		if waiting then return end
		waiting = true
		mouse.Icon = "rbxasset://SystemCursors/Busy"
		Functions.populateExplorer(explorer_frame.ScrollingFrame, Gitsync.CurrentPath)
		if plugin:GetSetting(Gitsync.Settings.OUTPUTENABLED) then print("Refreshed explorer window") end
		waiting = false
		mouse.Icon = "rbxasset://SystemCursors/Arrow"
	end)

	----> Make branch list load button functional
	loadBranchesButton.MouseButton1Click:Connect(function()
		for _, item in pairs(settingsFrame.ScrollingFrame:GetChildren()) do
			if not (item:IsA("GuiButton") and item ~= settingBTN_template) then continue end
			item:Destroy() ----> Clear list of branches
		end

		for _, branch in pairs(Interactions.listBranches()) do
			local temp =  settingBTN_template:Clone() ----> Make a new button
			temp.Text = branch.name
			temp.Parent = settingsFrame.ScrollingFrame

			temp.MouseButton1Click:Connect(function()
				settingsFrame.branchBOX.Text = branch.name
				plugin:SetSetting(Gitsync.Settings.BRANCH, branch.name)
			end)

			temp.Visible = true
		end

		Functions.populateExplorer(explorer_frame.ScrollingFrame, "")
	end)

	----> Make push system functional
	pushButton.MouseButton1Click:Connect(function()
		if waiting then return end

		waiting = true
		mouse.Icon = "rbxasset://SystemCursors/Busy"

		if plugin:GetSetting(Gitsync.Settings.REPOSITORY) == "" or plugin:GetSetting(Gitsync.Settings.TOKEN) == "" then
			warn("Enter both the repository name and token")
			pushButton.ImageLabel.ImageColor3 = Gitsync.Colors.Red
			return
		end

		if not Functions.confirm("push") then waiting=false; mouse.Icon = "rbxasset://SystemCursors/Arrow"; return end

		pushButton.ImageLabel.ImageColor3 = Gitsync.Colors.Blue

		Interactions.pushToGitHub(pushButton, frame.commitBOX.Text)

		Functions.populateExplorer(explorer_frame.ScrollingFrame, "")


		task.wait(waitTime)

		pushButton.ImageLabel.ImageColor3 = Gitsync.Colors.White

		waiting = false
		mouse.Icon = "rbxasset://SystemCursors/Arrow"
	end)

	----> Make selected-pull system functional
	pullButton.MouseButton1Click:Connect(function()
		if waiting then return end
		
		local selected = Selection:Get()

		if #selected == 0 then
			warn("No scripts selected: use repository viewer for pulling directories")
			return
		end

		if plugin:GetSetting(Gitsync.Settings.REPOSITORY) == "" or plugin:GetSetting(Gitsync.Settings.TOKEN) == "" then
			warn("Enter both the repository name and token")
			pullButton.ImageLabel.ImageColor3 = Gitsync.Colors.Red
			return
		end

		waiting = true
		mouse.Icon = "rbxasset://SystemCursors/Busy"
		
		local success = pcall(function()
			if not Functions.confirm("pull") then return end
			pullButton.ImageLabel.ImageColor3 = Gitsync.Colors.Blue
			Interactions.pullSelectedFromGitHub(pullButton, selected)
			task.wait(waitTime)
			pullButton.ImageLabel.ImageColor3 = Gitsync.Colors.White
		end)


		waiting = false
		mouse.Icon = "rbxasset://SystemCursors/Arrow"
		
		if not success then
			warn(`Pull failed`)
			pullButton.ImageLabel.ImageColor3 = Gitsync.Colors.Red
		end
	end)
	
	----> Make pull-directory system functional
	pullFolderButton.MouseButton1Click:Connect(function()
		local path = Gitsync.CurrentPath or ""
		local selected = Selection:Get()

		if #selected > 1 then
			warn("Multiple instances selected: select one pull destination in Studio's Explorer, or select nothing to default to Workspace.")
			return
		end

		local root = selected[1] or workspace

		if plugin:GetSetting(Gitsync.Settings.REPOSITORY) == "" or plugin:GetSetting(Gitsync.Settings.TOKEN) == "" then
			warn("Enter both the repository name and token")
			return
		end
		
		waiting = true
		mouse.Icon = "rbxasset://SystemCursors/Busy"

		local source = if (path == "") then "repository root" else path
		local success = pcall(function()
			if not Functions.confirm(`pull directory\n({source} → {root:GetFullName()})`) then return end
			pullFolderButton.ImageLabel.ImageColor3 = Gitsync.Colors.Blue
			Interactions.pullFromGitHub(pullFolderButton, path, root)
			task.wait(waitTime)
			pullFolderButton.ImageLabel.ImageColor3 = Gitsync.Colors.Gray -- bc the images themselves are different colors ik weird
		end)

		waiting = false
		mouse.Icon = "rbxasset://SystemCursors/Arrow"

		if not success then
			warn(`Pull directory failed: ({source} → {root:GetFullName()})`)
			pullFolderButton.ImageLabel.ImageColor3 = Gitsync.Colors.Red
		end
	end)

	----> Make repository explorer functional
	loadRepoButton.MouseButton1Click:Connect(function()
		if plugin:GetSetting(Gitsync.Settings.REPOSITORY) == "" or plugin:GetSetting(Gitsync.Settings.TOKEN) == "" then warn("Enter both repository name and token."); return end
		if not(plugin:GetSetting(Gitsync.Settings.REPOSITORY) and plugin:GetSetting(Gitsync.Settings.TOKEN)) then warn("Enter both repository name and token."); return end

		local success, branches = pcall(Interactions.listBranches)

		if not success or #branches==0 then explorer_widget.Enabled = true; return end

		explorer_widget.Enabled = true

		for i, v in pairs(explorer_frame.ScrollingFrame:GetChildren()) do
			if v:IsA("UIListLayout") then continue end
			v:Destroy()
		end

		Functions.populateExplorer(explorer_frame.ScrollingFrame, "")
	end)

	backButton.MouseButton1Click:Connect(function()
		local directories = Gitsync.CurrentPath:split("/")
		table.remove(directories, #directories)
		local newPath = table.concat(directories, "/")

		Gitsync.CurrentPath = newPath
		Functions.populateExplorer(explorer_frame.ScrollingFrame, Gitsync.CurrentPath)
	end)

	----> Update repo and token inputs
	repoBox.Text = string.rep("*", #repoBox.Text)
	tokenBox.Text = string.rep("*", #tokenBox.Text)

	repoBox.Focused:Connect(function()
		repoBox.Text = plugin:GetSetting(Gitsync.Settings.REPOSITORY)
	end)

	tokenBox.Focused:Connect(function()
		tokenBox.Text = plugin:GetSetting(Gitsync.Settings.TOKEN)
	end)

	repoBox.FocusLost:Connect(function()
		plugin:SetSetting(Gitsync.Settings.REPOSITORY, repoBox.Text)
		repoBox.Text = string.rep("*", #repoBox.Text)

		if plugin:GetSetting(Gitsync.Settings.REPOSITORY) == "" or plugin:GetSetting(Gitsync.Settings.TOKEN) == "" then return end
		if not(plugin:GetSetting(Gitsync.Settings.REPOSITORY) and plugin:GetSetting(Gitsync.Settings.TOKEN)) then return end

		Functions.populateExplorer(explorer_frame.ScrollingFrame, "")
	end)

	tokenBox.FocusLost:Connect(function()
		plugin:SetSetting(Gitsync.Settings.TOKEN, tokenBox.Text)
		tokenBox.Text = string.rep("*", #tokenBox.Text)

		if plugin:GetSetting(Gitsync.Settings.REPOSITORY) == "" or plugin:GetSetting(Gitsync.Settings.TOKEN) == "" then return end
		if not(plugin:GetSetting(Gitsync.Settings.REPOSITORY) and plugin:GetSetting(Gitsync.Settings.TOKEN)) then return end

		Functions.populateExplorer(explorer_frame.ScrollingFrame, "")
	end)

	----> Show tooltip when needed
	branchBox.Focused:Connect(function()
		settingsFrame.branchCreateTip.Visible = true
	end)

	----> Make branch choosing functional
	branchBox.FocusLost:Connect(function(enter, reason)
		if plugin:GetSetting(Gitsync.Settings.REPOSITORY) == "" or plugin:GetSetting(Gitsync.Settings.TOKEN) == "" then return end
		if not(plugin:GetSetting(Gitsync.Settings.REPOSITORY) and plugin:GetSetting(Gitsync.Settings.TOKEN)) then return end

		settingsFrame.branchCreateTip.Visible = false
		local branchName = branchBox.Text
		local branchExists = false

		for i, info in ipairs(Interactions.listBranches()) do if info.name == branchName then branchExists = true; break; end end

		if not branchExists then
			local sha = Interactions.getLatestCommitSHA()

			if not sha then return end

			if not(Interactions.createBranch(branchName, sha)) then
				branchBox.Text = plugin:GetSetting(Gitsync.Settings.BRANCH)
				warn("Attempt to create branch \""..branchName.."\" failed")
			else
				plugin:SetSetting(Gitsync.Settings.BRANCH, branchName or plugin:GetSetting(Gitsync.Settings.BRANCH))
				if plugin:GetSetting(Gitsync.Settings.OUTPUTENABLED) then print("Branch \""..branchName.."\" has been created successfully") end
			end
		end

		for _, item in pairs(settingsFrame.ScrollingFrame:GetChildren()) do
			if not (item:IsA("GuiButton") and item ~= settingBTN_template) then continue end
			item:Destroy() ----> Clear list of branches
		end

		for _, branch in pairs(Interactions.listBranches()) do
			local temp =  settingBTN_template:Clone() ----> Make a new button
			temp.Text = branch.name
			temp.Parent = settingsFrame.ScrollingFrame

			temp.MouseButton1Click:Connect(function()
				settingsFrame.branchBOX.Text = branch.name
				plugin:SetSetting(Gitsync.Settings.BRANCH, branch.name)

				while waiting do task.wait(.01) end

				waiting = true

				Functions.populateExplorer(explorer_frame.ScrollingFrame, "")

				waiting = false

				if plugin:GetSetting(Gitsync.Settings.OUTPUTENABLED) then print("Refreshed explorer window") end
			end)

			temp.Visible = true
		end
	end)

	----> Make toggle output setting functional
	settingsFrame.PrintToggle.MouseButton1Click:Connect(function()
		plugin:SetSetting(Gitsync.Settings.OUTPUTENABLED, not(plugin:GetSetting(Gitsync.Settings.OUTPUTENABLED)))

		----> Update settings widget display
		if plugin:GetSetting(Gitsync.Settings.OUTPUTENABLED) then
			settingsFrame.PrintToggle.TextColor3 = Gitsync.Colors.Green
			settingsFrame.PrintToggle.Text = "Printing All Output"
		else
			settingsFrame.PrintToggle.TextColor3 = Gitsync.Colors.Red
			settingsFrame.PrintToggle.Text = "Printing Only Errors"
		end
	end)

	---------------------------------------------------
	-- RUNTIME CODE
	----> 20 cycles per second
	while task.wait(.05) do
		if not running then break end
		----> Update repository explorer window title
		explorer_widget.Title = "Git Explorer - "..plugin:GetSetting(Gitsync.Settings.BRANCH)

		----> Update branch list
		if not (plugin:GetSetting(Gitsync.Settings.BRANCH) == past_branch) then
			past_branch = plugin:GetSetting(Gitsync.Settings.BRANCH)
			while waiting do task.wait(.01) end

			waiting = true

			Functions.populateExplorer(explorer_frame.ScrollingFrame, "")

			waiting = false
		end


		----> Update selected scripts list
		local scripts = Functions.getSelectedScripts()

		for instance, row in selectedscriptrows do
			if not scripts[instance] then
				row:Destroy()
				selectedscriptrows[instance] = nil
			end
		end

		for instance, data in scripts do
			local row = selectedscriptrows[instance]

			if not row then
				row = frame.ScrollingFrame.template:Clone()

				for property, value in StudioService:GetClassIcon(data.Class) do
					row.ImageLabel[property] = value
				end

				row.Parent = frame.ScrollingFrame
				row.Visible = true
				selectedscriptrows[instance] = row
			end

			row.Name = instance.Name
			row.Text = instance.Name
		end
	end
	
	---------------------------------------------------
end
-- END STUDIO CHECK :(