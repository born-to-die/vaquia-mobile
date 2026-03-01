local composer = require( "composer" )
local widget = require("widget")
local native = require("native")
local display = require("display")
local scene = composer.newScene()

scene.scrollView = nil

function scene:create( event )

	local sceneGroup = self.view

	local params = event.params or {}
	local monthId = params.monthId
	local categoryId = params.categoryId
	local name =  params.name

	print("Open add plan plan view")

	local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	-- SUB-MAIN LABEL

	local subMainText = display.newText(
		{
			text = "Add plan",
			x = display.contentCenterX,
			y = CH * 0.04,
			font = native.systemFont,
			fontSize = FONT_MEDIUM_SIZE,
			align = "left",
			width = display.contentWidth * 0.96,
		}
	)
	subMainText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	-- MAIN LABEL

	local mainText = display.newText(
		{
			text = name,
			x = display.contentCenterX,
			y = CH * 0.08,
			font = native.systemFont,
			fontSize = FONT_LARGE_SIZE,
			align = "left",
			width = display.contentWidth * 0.96,
		}
	)
	mainText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- LABEL PLAN

	local planLabelText = display.newText(
		{
			text = "PLAN",
			x = display.contentCenterX,
			y = BLOCK_DEFAULT_HEIGHT * 1.5,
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
			y = BLOCK_DEFAULT_HEIGHT * 2.75,
			width = display.contentWidth * 0.96,
			size = HEADER_2_FONT_SIZE,
			align = "left"
		}
	)

	realLabelText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	-- BACK BUTTON

	local backButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = CH * 0.90,
		width = display.contentWidth * 0.33,
        label = "  ↩",
		fontSize = FONT_LARGE_SIZE,
		onRelease = function()
			composer.gotoScene("menu_view")
		end,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	-- CREATE BUTTON

	local createButton = widget.newButton({
		left = display.contentWidth * 0.35,
		top = CH * 0.90,
		width = display.contentWidth * 0.64,
        label = "CREATE",
		fontSize = BUTTON_FONT_SIZE,
		onPress = function ()
			BaseRepository:insertPlan(
				monthId,
				categoryId,
				tonumber(self.planField.text),
				tonumber(self.realField.text)
			)
			composer.removeScene(VIEW_MENU)
			composer.gotoScene(VIEW_MENU)
		end,
		labelAlign = "center",
		labelXOffset = display.contentWidth * 0.02
    })

	sceneGroup:insert(background)
	sceneGroup:insert(subMainText)
	sceneGroup:insert(mainText)
	sceneGroup:insert(planLabelText)
	sceneGroup:insert(realLabelText)
	sceneGroup:insert(backButton)
	sceneGroup:insert(createButton)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	local params = event.params or {}
	local real = ''
	local plan = ''
	local desc = "DESC"
	
	if phase == "will" then
		
	elseif phase == "did" then

		--- FIELD PLAN

		self.planField = native.newTextField(
			display.contentWidth * 0.5,
			BLOCK_DEFAULT_HEIGHT * 2,
			display.contentWidth * 0.96,
			BUTTON_FONT_SIZE * 2
		)
		self.planField.text = tostring(plan)
		self.planField.size = BUTTON_FONT_SIZE
		self.planField.inputType = "decimal"

		-- FIELD REAL

		self.realField = native.newTextField(
			display.contentWidth * 0.5,
			BLOCK_DEFAULT_HEIGHT * 3.25,
			display.contentWidth * 0.96,
			BUTTON_FONT_SIZE * 2
		)
		self.realField.text = tostring(real)
		self.realField.size = BUTTON_FONT_SIZE
		self.realField.inputType = "decimal"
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