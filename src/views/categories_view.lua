local composer = require("composer")
local widget = require("widget")
local display = require("display")
local native = require("native")

local scene = composer.newScene()

---@param left number
---@param categoryId integer
---@param name string
local function createButtonForPlan(
	left,
	categoryId,
	name
)
    local function onButtonPress(e)
		composer.removeScene(VIEW_CATEGORY_EDIT)
        composer.gotoScene(VIEW_CATEGORY_EDIT, {
            params = {
				id = categoryId,
				name = name
			}
        })
    end

    return widget.newButton({
		left = left,
		width = display.contentWidth * 0.20,
        label = "Edit",
        onRelease = onButtonPress,
		fontSize = FONT_MICRO_SIZE
    })
end

---@param left number
---@param categoryId integer
---@param name string
local function createButtonForDetails(
	left,
	categoryId,
	name
)
    local function onButtonPress(e)
		composer.removeScene(VIEW_CATEGORY_DETAILS)
        composer.gotoScene(VIEW_CATEGORY_DETAILS, {
            params = {
				id = categoryId,
				name = name
			}
        })
    end

    return widget.newButton({
		left = left,
		width = display.contentWidth * 0.15,
        label = "View",
        onRelease = onButtonPress,
		fontSize = FONT_MICRO_SIZE
    })
end

function scene:create(event)
	local sceneGroup = self.view

	CategoriesPage:init()

	local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	local title = display.newText(
		{
			text = "Categories",
			x = display.contentCenterX,
			y = CH * 0.08,
			font = native.systemFont,
			fontSize = FONT_LARGE_SIZE,
			align = "left",
			width = display.contentWidth * 0.96,
		}
	)

	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	local scrollView = widget.newScrollView({
		top = CH * 0.15,
		width = display.contentWidth,
		height = CH * 0.64,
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

		local detailsButton = createButtonForDetails(
			scrollView.contentWidth * 0.62,
			row.id,
			row.name
		)

		detailsButton.y = currentY
		
		local editButton = createButtonForPlan(
			scrollView.contentWidth * 0.78,
			row.id,
			row.name
		)

		editButton.y = currentY

		currentY = currentY + editButton.height

		scrollView:insert(categoryText)
		scrollView:insert(detailsButton)
		scrollView:insert(editButton)
	end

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

	sceneGroup:insert(background)
	sceneGroup:insert(title)
	sceneGroup:insert(scrollView)
	sceneGroup:insert(backButton)
end

function scene:show(event)
	local sceneGroup = self.view
	local phase = event.phase

	if phase == "will" then

	elseif phase == "did" then

	end
end

function scene:hide(event)
	local sceneGroup = self.view
	local phase = event.phase

	if event.phase == "will" then

	elseif phase == "did" then

	end
end

function scene:destroy(event)
	local sceneGroup = self.view
	BaseRepository:close()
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

---------------------------------------------------------------------------------

-- Listener setup
scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

-----------------------------------------------------------------------------------------

return scene