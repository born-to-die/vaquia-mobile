local composer = require("composer")
local widget = require("widget")
local display = require("display")
local native = require("native")

local scene = composer.newScene()

function scene:create(event)
	local sceneGroup = self.view

	local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	local title = display.newText(
		{
			text = "Import DB SQL Dump",
			x = display.contentCenterX,
			y = CH * 0.08,
			font = native.systemFont,
			fontSize = FONT_LARGE_SIZE,
			align = "left",
			width = display.contentWidth * 0.96,
		}
	)

	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	

	local backButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = CH * 0.90,
		width = display.contentWidth * 0.48,
        label = "BACK",
		fontSize = BUTTON_FONT_SIZE,
		onRelease = function()
			composer.gotoScene("menu_view")
		end,
		labelAlign = "center",
		labelXOffset = display.contentWidth * 0.02
    })

	local importDumpButton = widget.newButton({
		left = display.contentWidth * 0.50,
		top = CH * 0.90,
		width = display.contentWidth * 0.48,
        label = "IMPORT",
		fontSize = BUTTON_FONT_SIZE,
		onRelease = function()
			
		end,
		labelAlign = "center",
		labelXOffset = display.contentWidth * 0.02
    })

	sceneGroup:insert(background)
	sceneGroup:insert(title)
	sceneGroup:insert(backButton)
	sceneGroup:insert(importDumpButton)
end

function scene:show(event)
	local sceneGroup = self.view
	local phase = event.phase

	if phase == "will" then

	elseif phase == "did" then

		-- FIELD COMMENT

		self.sqlDumpField = native.newTextBox(
			display.contentWidth * 0.5,
			BLOCK_DEFAULT_HEIGHT * 5,
			display.contentWidth * 0.96,
			BUTTON_FONT_SIZE * 25
		)
		self.sqlDumpField.text = ""
		self.sqlDumpField.isEditable = true
		self.sqlDumpField.size = BUTTON_FONT_SIZE

	end
end

function scene:hide(event)
	local sceneGroup = self.view
	local phase = event.phase

	if event.phase == "will" then
		if self.sqlDumpField then
			self.sqlDumpField:removeSelf()
			self.sqlDumpField = nil
		end
	elseif phase == "did" then

	end
end

function scene:destroy(event)
	local sceneGroup = self.view
	BaseRepository:close()
end

---------------------------------------------------------------------------------

-- Listener setup
scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

-----------------------------------------------------------------------------------------

return scene