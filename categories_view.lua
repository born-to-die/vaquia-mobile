-----------------------------------------------------------------------------------------
--
-- view1.lua
--
-----------------------------------------------------------------------------------------

local composer = require( "composer" )
local widget = require("widget")
local media = require("media")
local scene = composer.newScene()

function scene:create( event )
	local sceneGroup = self.view
	
	-- Called when the scene's view does not exist.
	-- 
	-- INSERT code here to initialize the scene
	-- e.g. add display objects to 'sceneGroup', add touch listeners, etc.
	
	-- create a white background to fill screen
	local background = display.newRect( display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight )
	background:setFillColor( 1 )	-- white
	
	-- create some text
	local title = display.newText("Categories", display.contentCenterX, 32, native.systemFont, 32 )
	title:setFillColor( 0 )	-- black

	local scrollView = widget.newScrollView({
		top = 60,
		width = display.contentWidth,
		height = display.contentHeight - 120,
		scrollWidth = display.contentWidth - 40,
		scrollHeight = 1000, -- Можно сделать больше, чем видимая часть
		verticalScrollDisabled = false,
		horizontalScrollDisabled = true,
		backgroundColor = {0.95, 0.95, 0.95}
	})

	media.selectPhoto() 

	BaseRepository:init()

	local currentY = 10

	local categories = BaseRepository:getCategories()

	for key, row in pairs(categories) do

		local t = display.newText({
			text = (row.emoji or ' ') .. row.name,
			x = 120,
			y = 0,
			width = 200,
			font = native.systemFont,
			fontSize = 24,
			align = "left"
		})
		t:setFillColor(0,0,0)

		t.y = currentY + t.height * 0.5
		currentY = currentY + t.height + 10 -- добавим отступ

		scrollView:insert(t)
	end

	-- all objects must be added to group (e.g. self.view)
	sceneGroup:insert( background )
	sceneGroup:insert( title )
	sceneGroup:insert(scrollView)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	if phase == "will" then
		print("Will")
		-- Called when the scene is still off screen and is about to move on screen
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