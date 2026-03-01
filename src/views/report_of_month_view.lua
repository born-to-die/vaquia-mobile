local composer = require( "composer" )
local native = require("native")
local display = require("display")
local widget = require("widget")
local system = require("system")

local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view

	local background = display.newRect(
		display.contentCenterX,
		display.contentCenterY,
		display.contentWidth,
		display.contentHeight
	)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	local title = display.newText(
		"REPORT",
		display.contentCenterX,
		BLOCK_DEFAULT_HEIGHT * 1,
		native.systemFont,
		FONT_HEADER_SIZE
	)
	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	local planNameText = display.newText({
		text = "BASIC",
		x = display.contentCenterX,
		y = BLOCK_DEFAULT_HEIGHT * 2,
		width = WIDTH_DEFAULT_SIZE,
		font = native.systemFont,
		fontSize = HEADER_1_FONT_SIZE,
		align = "left"
	})
	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	local star = display.newLine(
		display.contentWidth * 0.02,
		BLOCK_DEFAULT_HEIGHT * 2 + BLOCK_DEFAULT_HEIGHT * 0.2,
		display.contentWidth * 0.96,
		BLOCK_DEFAULT_HEIGHT * 2 + BLOCK_DEFAULT_HEIGHT * 0.2
	)
	star:setStrokeColor( 1, 1, 1, 1 )
	star.strokeWidth = 2

	local updateButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 3,
		width = display.contentWidth * 0.96,
        label = "Button 1",
		labelColor = { default={ 0.55, 0.55, 1 }, over={ 0, 0, 0, 0.5 } },
        onPress = function ()
			BaseRepository:updatePlan(
				id,
				self.planField.text,
				self.realField.text,
				self.commentField.text
			)
			BaseRepository:getPlan(id)
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view")
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local updateButton2 = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 4,
		width = display.contentWidth * 0.96,
        label = "Button 1",
		labelColor = { default={ 0.55, 0.55, 1 }, over={ 0, 0, 0, 0.5 } },
        onPress = function ()
			BaseRepository:updatePlan(
				id,
				self.planField.text,
				self.realField.text,
				self.commentField.text
			)
			BaseRepository:getPlan(id)
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view")
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local updateButton2 = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 5,
		width = display.contentWidth * 0.96,
        label = "Button 1",
		labelColor = { default={ 0.55, 0.55, 1 }, over={ 0, 0, 0, 0.5 } },
        onPress = function ()
			BaseRepository:updatePlan(
				id,
				self.planField.text,
				self.realField.text,
				self.commentField.text
			)
			BaseRepository:getPlan(id)
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view")
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local updateButton2 = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 6,
		width = display.contentWidth * 0.96,
        label = "Button 1",
		labelColor = { default={ 0.55, 0.55, 1 }, over={ 0, 0, 0, 0.5 } },
        onPress = function ()
			BaseRepository:updatePlan(
				id,
				self.planField.text,
				self.realField.text,
				self.commentField.text
			)
			BaseRepository:getPlan(id)
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view")
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local updateButton2 = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 7,
		width = display.contentWidth * 0.96,
        label = "Button 1",
		labelColor = { default={ 0.55, 0.55, 1 }, over={ 0, 0, 0, 0.5 } },
        onPress = function ()
			BaseRepository:updatePlan(
				id,
				self.planField.text,
				self.realField.text,
				self.commentField.text
			)
			BaseRepository:getPlan(id)
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view")
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local updateButton2 = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 8,
		width = display.contentWidth * 0.96,
        label = "Button 1",
		labelColor = { default={ 0.55, 0.55, 1 }, over={ 0, 0, 0, 0.5 } },
        onPress = function ()
			BaseRepository:updatePlan(
				id,
				self.planField.text,
				self.realField.text,
				self.commentField.text
			)
			BaseRepository:getPlan(id)
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view")
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	sceneGroup:insert(background)
	sceneGroup:insert(title)
	sceneGroup:insert(planNameText)
	sceneGroup:insert(updateButton)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	if phase == "will" then
	elseif phase == "did" then
	end	
end

function scene:hide( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	if event.phase == "will" then
		-- Called when the scene is on screen and is about to move off screen
		--
		-- INSERT code here to pause the scene
		-- e.g. stop timers, stop animation, unload sounds, etc.)
	elseif phase == "did" then
		-- Called when the scene is now off screen
	end
end

function scene:destroy( event )
	local sceneGroup = self.view
end

---------------------------------------------------------------------------------

-- Listener setup
scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )
scene:addEventListener( "destroy", scene )

-----------------------------------------------------------------------------------------

return scene