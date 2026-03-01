local composer = require( "composer" )
local widget = require("widget")
local native = require("native")
local display = require("display")

local scene = composer.newScene()
scene.scrollView = nil

function scene:create( event )

	local sceneGroup = self.view

	local params = event.params or {}
	local categoryName = params.categoryName
	local id = params.id
	local completed = params.completed
	local monthId = params.monthId

	print("Open edit view for plan id: " .. id)

	local py = PADDING_TOP_DEFAULT_SIZE

	local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	-- MAIN LABEL

	local title = display.newText(
		"EDIT PLAN",
		display.contentCenterX,
		BLOCK_DEFAULT_HEIGHT * 1,
		native.systemFont,
		FONT_HEADER_SIZE
	)
	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	-- NAME PLAN

	local planNameText = display.newText({
		text = categoryName,
		x = display.contentCenterX,
		y = BLOCK_DEFAULT_HEIGHT * 2,
		width = WIDTH_DEFAULT_SIZE,
		font = native.systemFont,
		fontSize = HEADER_1_FONT_SIZE,
		align = "left"
	})
	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- BUTTON DELETE

	local deleteButton = widget.newButton({
		left = display.contentWidth * 0.85,
		top = BLOCK_DEFAULT_HEIGHT * 1.8,
		width = display.contentWidth * 0.13,
        label = "🗑️",
		labelColor = { default={ 1, 0.55, 0.55 }, over={ 0, 0, 0, 0.5 } },
        onRelease = function ()
			BaseRepository:deletePlan(id)
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view", {params={monthId=monthId}})
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "center"
    })

	--- LABEL PLAN

	local planLabelText = display.newText(
		{
			text = "PLAN",
			x = display.contentCenterX,
			y = BLOCK_DEFAULT_HEIGHT * 2.5,
			width = display.contentWidth * 0.96,
			size = HEADER_2_FONT_SIZE,
			align = "left"
		}
	)

	planLabelText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- LABEL REAL

	local realLabelText = display.newText(
		{
			text = "REAL",
			x = display.contentCenterX,
			y = BLOCK_DEFAULT_HEIGHT * 3.5,
			width = display.contentWidth * 0.96,
			size = HEADER_2_FONT_SIZE,
			align = "left"
		}
	)

	realLabelText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- LABEL COMMENT

	local commentLabelText = display.newText(
		{
			text = "COMMENT",
			x = display.contentCenterX,
			y = BLOCK_DEFAULT_HEIGHT * 4.5,
			width = display.contentWidth * 0.96,
			size = HEADER_2_FONT_SIZE,
			align = "left"
		}
	)

	commentLabelText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	self.completedCheckbox = widget.newSwitch({
		style = "checkbox",
		id = "myCheckbox",
		initialSwitchState = false,
		x = CX * 0.1,
		y = CH * 0.62,
		onPress = function(event)
			print("Checked:", event.target.isOn)
		end
	})
	self.completedCheckbox:setState({
		isOn = completed,
		isAnimated = true
	})

	--- LABEL COMPLETED

	local completedLabelText = display.newText(
		{
			text = "Mark as completed",
			x = CW * 0.58,
			y = CH * 0.62,
			width = display.contentWidth * 0.96,
			size = HEADER_2_FONT_SIZE,
			align = "left"
		}
	)

	planLabelText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- BUTTON UPDATE

	local updateButton = widget.newButton({
		left = display.contentWidth * 0.5,
		top = BLOCK_DEFAULT_HEIGHT * 7,
		width = display.contentWidth * 0.47,
        label = "UPDATE",
		labelColor = { default={ 0.55, 0.55, 1 }, over={ 0, 0, 0, 0.5 } },
        onPress = function ()
			print("Update plan id: " .. id)
			BaseRepository:updatePlan(
				id,
				self.planField.text,
				self.realField.text,
				self.commentField.text,
				self.completedCheckbox.isOn
			)
			BaseRepository:getPlan(id)
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view", {params={monthId=monthId}})
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "center",
		labelXOffset = display.contentWidth * 0.02
    })

	--- BUTTON BACK

	local backButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 7,
		width = display.contentWidth * 0.47,
        label = "BACK",
        onPress = function ()
			composer.gotoScene(VIEW_PLANS)
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "center",
		labelXOffset = display.contentWidth * 0.02
    })

	sceneGroup:insert(background)
	sceneGroup:insert(title)
	sceneGroup:insert(deleteButton)
	sceneGroup:insert(planNameText)
	sceneGroup:insert(planLabelText)
	sceneGroup:insert(realLabelText)
	sceneGroup:insert(self.completedCheckbox)
	sceneGroup:insert(completedLabelText)
	sceneGroup:insert(commentLabelText)
	sceneGroup:insert(updateButton)
	sceneGroup:insert(backButton)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	local params = event.params or {}
	local real = params.real
	local plan = params.plan
	local desc = params.desc
	
	if phase == "will" then
		
	elseif phase == "did" then

		-- FIELD REAL

		self.realField = native.newTextField(
			display.contentWidth * 0.5,
			BLOCK_DEFAULT_HEIGHT * 4,
			display.contentWidth * 0.96,
			BUTTON_FONT_SIZE * 2
		)
		self.realField.text = tostring(real)
		self.realField.size = BUTTON_FONT_SIZE
		self.realField.inputType = "decimal"

		--- FIELD PLAN

		self.planField = native.newTextField(
			display.contentWidth * 0.5,
			BLOCK_DEFAULT_HEIGHT * 3,
			display.contentWidth * 0.96,
			BUTTON_FONT_SIZE * 2
		)
		self.planField.text = tostring(plan)
		self.planField.size = BUTTON_FONT_SIZE
		self.planField.inputType = "decimal"

		-- -- FIELD COMMENT

		self.commentField = native.newTextBox(
			display.contentWidth * 0.5,
			BLOCK_DEFAULT_HEIGHT * 5.2,
			display.contentWidth * 0.96,
			BUTTON_FONT_SIZE * 4
		)
		self.commentField.text = desc
		self.commentField.isEditable = true
		self.commentField.size = BUTTON_FONT_SIZE
	end
end

function scene:hide( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	if event.phase == "will" then
		if self.planField then
			self.planField:removeSelf()
			self.planField = nil
		end
		if self.realField then
			self.realField:removeSelf()
			self.realField = nil
		end
		if self.commentField then
			self.commentField:removeSelf()
			self.commentField = nil
		end
	elseif phase == "did" then
		-- Called when the scene is now off screen
	end
end

function scene:destroy( event )
	local sceneGroup = self.view
	BaseRepository:close()
end

---------------------------------------------------------------------------------

-- Listener setup
scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )
scene:addEventListener( "destroy", scene )

-----------------------------------------------------------------------------------------

return scene