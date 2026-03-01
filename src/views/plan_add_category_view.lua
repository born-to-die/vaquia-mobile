local composer = require( "composer" )
local widget = require("widget")
local native = require("native")
local display = require("display")
local scene = composer.newScene()

scene.scrollView = nil

---@param left number
---@param categoryId integer
---@param name string
---@param monthId number
local function createButtonForSelectCategory(
	left,
	categoryId,
	name,
	monthId
)
    local function onButtonPress(e)
		composer.removeScene(VIEW_ADD_PLAN_PLAN)
        composer.gotoScene(VIEW_ADD_PLAN_PLAN, {
            params = {
				monthId = monthId,
				categoryId = categoryId,
				name = name
			}
        })
    end

    return widget.newButton({
		left = left,
		width = display.contentWidth * 0.20,
        label = "Select",
        onRelease = onButtonPress,
		fontSize = FONT_MICRO_SIZE
    })
end

---@param row CategoryObject
---@return table
function scene:createCategoryText(row)
	local categoryText = display.newText({
		text = row.name,
		x = display.contentCenterX,
		y = 0,
		width = display.contentWidth * 0.96,
		fontSize = FONT_MEDIUM_SIZE,
		align = "left",
	})

	return categoryText
end

function scene:create( event )

	CategoriesPage:init()

	local sceneGroup = self.view

	local params = event.params or {}
	local monthId = params.monthId

	print("Open add plan category view")

	local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	-- SUB-MAIN LABEL

	local subMainText = display.newText(
		{
			text = "Add plan ",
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
			text = "Select category",
			x = display.contentCenterX,
			y = CH * 0.08,
			font = native.systemFont,
			fontSize = FONT_LARGE_SIZE,
			align = "left",
			width = display.contentWidth * 0.96,
		}
	)
	mainText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	-- CATS SCROLLVIEW

	local scrollView = widget.newScrollView({
		top = CH * 0.15,
		width = display.contentWidth,
		height = CH * 0.72,
		scrollWidth = display.contentWidth - 40,
		scrollHeight = display.contentHeight,
		verticalScrollDisabled = false,
		horizontalScrollDisabled = true,
		backgroundColor = BACKGROUND_DEFAULT_COLOR
	})

	local categories = CategoriesPage.categories

	local currentY = 10

	for key, row in pairs(categories) do

		local categoryText = self:createCategoryText(row)

		categoryText.y = currentY + categoryText.height * 0.5

		local editButton = createButtonForSelectCategory(
			scrollView.contentWidth * 0.78,
			row.id,
			row.name,
			monthId
		)

		editButton.y = currentY

		currentY = currentY + editButton.height

		scrollView:insert(categoryText)
		scrollView:insert(editButton)
	end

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

	sceneGroup:insert(background)
	sceneGroup:insert(subMainText)
	sceneGroup:insert(mainText)
	sceneGroup:insert(scrollView)
	sceneGroup:insert(backButton)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	local params = event.params or {}
	local real = 50
	local plan = 100
	local desc = "DESC"
	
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