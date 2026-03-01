local composer = require( "composer" )
local widget = require("widget")
local native = require("native")
local display = require("display")

local scene = composer.newScene()
scene.scrollView = nil

function scene:create( event )

	local sceneGroup = self.view

	local params = event.params or {}
	local id = params.id
	local name = params.name

	print("Open edit view for category id: " .. id)

	local py = PADDING_TOP_DEFAULT_SIZE

	local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	-- MAIN LABEL

	local title = display.newText(
		"EDIT CATEGORY",
		display.contentCenterX,
		BLOCK_DEFAULT_HEIGHT * 1,
		native.systemFont,
		FONT_HEADER_SIZE
	)
	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- LABEL PLAN

	local categoryNameLabelText = display.newText(
		{
			text = "PLAN",
			x = display.contentCenterX,
			y = BLOCK_DEFAULT_HEIGHT * 3,
			width = display.contentWidth * 0.96,
			size = HEADER_2_FONT_SIZE,
			align = "left"
		}
	)

	-- NAME PLAN

	local planNameText = display.newText({
		text = name,
		x = display.contentCenterX,
		y = BLOCK_DEFAULT_HEIGHT * 2,
		width = WIDTH_DEFAULT_SIZE,
		font = native.systemFont,
		fontSize = HEADER_1_FONT_SIZE,
		align = "left"
	})
	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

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
			composer.gotoScene("plans_view")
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
			composer.gotoScene(VIEW_CATEGORIES)
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "center",
		labelXOffset = display.contentWidth * 0.02
    })

	sceneGroup:insert(background)
	sceneGroup:insert(title)
	sceneGroup:insert(planNameText)
	sceneGroup:insert(categoryNameLabelText)
	sceneGroup:insert(updateButton)
	sceneGroup:insert(backButton)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	local params = event.params or {}
	local name = params.name
	
	if phase == "will" then
		
	elseif phase == "did" then

		-- FIELD REAL

		self.realField = native.newTextField(
			display.contentWidth * 0.5,
			BLOCK_DEFAULT_HEIGHT * 3.5,
			display.contentWidth * 0.96,
			BUTTON_FONT_SIZE * 2
		)
		self.realField.text = tostring(name)
		self.realField.size = BUTTON_FONT_SIZE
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