local composer = require( "composer" )
local widget = require("widget")
local native = require("native")
local display = require("display")

local scene = composer.newScene()
scene.scrollView = nil

local function formatDate(dateTime)

	if dateTime == nil or dateTime == "" then
		return "N/A"
	end

	local year, month, day = string.match(dateTime, "^(%d+)%-(%d+)%-(%d+)")

	if year ~= nil and month ~= nil and day ~= nil then
		return day .. "." .. month .. "." .. year
	end

	return dateTime
end

function scene:create( event )

	local sceneGroup = self.view

	local params = event.params or {}
	local id = params.id
	local name = params.name

	print("Open details view for category id: " .. id)

	local page = CategoryDetailsPage:init(id)

	local py = PADDING_TOP_DEFAULT_SIZE

	local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))
	sceneGroup:insert(background)

	-- MAIN LABEL

	local title = display.newText(
		{
			text = "Category details",
			x = display.contentCenterX,
			y = CH * 0.08,
			font = native.systemFont,
			fontSize = FONT_BIG_SIZE,
			align = "left",
			width = display.contentWidth * 0.96,
		}
	)
	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	-- NAME PLAN

	local planNameText = display.newText({
		text = name,
		x = display.contentCenterX,
		y = BLOCK_DEFAULT_HEIGHT * 1.4,
		width = WIDTH_DEFAULT_SIZE,
		font = native.systemFont,
		fontSize = FONT_LARGE_SIZE,
		align = "left"
	})
	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- Text Total

	local totalText = display.newText({
		text = "Total: " .. page.total,
		x = display.contentCenterX,
		y = BLOCK_DEFAULT_HEIGHT * 2.3,
		width = WIDTH_DEFAULT_SIZE,
		font = native.systemFont,
		fontSize = FONT_MEDIUM_SIZE,
		align = "left"
	})

	totalText:setFillColor(unpack(TEXT_DEFAULT_COLOR))
	sceneGroup:insert(totalText)

	local categoryCreatedAtText = display.newText({
		text = "Created at: " .. formatDate(page.categoryCreatedAt),
		x = display.contentCenterX,
		y = BLOCK_DEFAULT_HEIGHT * 3,
		width = WIDTH_DEFAULT_SIZE,
		font = native.systemFont,
		fontSize = FONT_MEDIUM_SIZE,
		align = "left"
	})
	categoryCreatedAtText:setFillColor(unpack(TEXT_DEFAULT_COLOR))
	sceneGroup:insert(categoryCreatedAtText)

	local firstPlanDateText = display.newText({
		text = "First plan date: " .. formatDate(page.firstPlanDate),
		x = display.contentCenterX,
		y = BLOCK_DEFAULT_HEIGHT * 3.7,
		width = WIDTH_DEFAULT_SIZE,
		font = native.systemFont,
		fontSize = FONT_MEDIUM_SIZE,
		align = "left"
	})
	firstPlanDateText:setFillColor(unpack(TEXT_DEFAULT_COLOR))
	sceneGroup:insert(firstPlanDateText)

	local lastThreeMonthsTotalText = display.newText({
		text = "Last 3 months spend: " .. page.lastThreeMonthsTotal,
		x = display.contentCenterX,
		y = BLOCK_DEFAULT_HEIGHT * 4.4,
		width = WIDTH_DEFAULT_SIZE,
		font = native.systemFont,
		fontSize = FONT_MEDIUM_SIZE,
		align = "left"
	})
	lastThreeMonthsTotalText:setFillColor(unpack(TEXT_DEFAULT_COLOR))
	sceneGroup:insert(lastThreeMonthsTotalText)


	--- BUTTON BACK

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
	sceneGroup:insert(title)
	sceneGroup:insert(planNameText)
	sceneGroup:insert(backButton)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	local params = event.params or {}
	local name = params.name
	
	if phase == "will" then

	elseif phase == "did" then

	end
end

function scene:hide( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	if event.phase == "will" then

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