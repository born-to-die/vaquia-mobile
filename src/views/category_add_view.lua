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

	local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	-- SUB-MAIN LABEL

	local subMainText = display.newText(
		{
			text = "Add category",
			x = display.contentCenterX,
			y = CH * 0.08,
			font = native.systemFont,
			fontSize = FONT_LARGE_SIZE,
			align = "left",
			width = display.contentWidth * 0.96,
		}
	)
	subMainText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

		--- LABEL PLAN

	local categoryNameText = display.newText(
		{
			text = "CATEGORY NAME",
			x = display.contentCenterX,
			y = BLOCK_DEFAULT_HEIGHT * 1.5,
			width = display.contentWidth * 0.96,
			size = HEADER_2_FONT_SIZE,
			align = "left"
		}
	)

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

			if not self.categoryNameField.text or self.categoryNameField.text == "" then
				native.showAlert(
					"Error",
					"Name category is empty",
					{ "OK" }
				)

				return
			end

			BaseRepository:insertCategory(
				self.categoryNameField.text
			)
			composer.removeScene(VIEW_MENU)
			composer.gotoScene(VIEW_MENU)
		end,
		labelAlign = "center",
		labelXOffset = display.contentWidth * 0.02
    })

	sceneGroup:insert(background)
	sceneGroup:insert(subMainText)
	sceneGroup:insert(categoryNameText)
	sceneGroup:insert(backButton)
	sceneGroup:insert(createButton)
end

function scene:show( event )
	local phase = event.phase
	
	if phase == "will" then
		
	elseif phase == "did" then

		--- FIELD PLAN

		self.categoryNameField = native.newTextField(
			display.contentWidth * 0.5,
			BLOCK_DEFAULT_HEIGHT * 2,
			display.contentWidth * 0.96,
			BUTTON_FONT_SIZE * 2
		)
		self.categoryNameField.text = tostring('')
		self.categoryNameField.size = BUTTON_FONT_SIZE
	end
end

function scene:hide( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	if event.phase == "will" then
		if self.categoryNameField then
			self.categoryNameField:removeSelf()
			self.categoryNameField = nil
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