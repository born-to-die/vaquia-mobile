local composer = require("composer")
local widget = require("widget")
local display = require("display")
local native = require("native")

local scene = composer.newScene()

scene.monthId = 1
scene.months = {
    "January", "February", "March", "April",
    "May", "June", "July", "August",
    "September", "October", "November", "December"
}

---@param left number
---@param planId integer
---@param categoryName string
---@param plan integer
---@param real integer
---@param id integer
---@param desc string
---@param completed boolean
---@param monthId number
local function createButtonForPlan(
	left,
	planId,
	categoryName,
	plan,
	real,
	id,
	desc,
	completed,
	monthId
)
    local function onButtonPress(e)
		composer.removeScene(VIEW_PLAN_EDIT)
        composer.gotoScene(VIEW_PLAN_EDIT, {
            params = {
				planId = planId,
				categoryName = categoryName,
				plan = plan,
				real = real,
				id = id,
				desc = desc,
				completed = completed,
				monthId = monthId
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

function scene:create(event)
	local sceneGroup = self.view

	self.monthId = event.params.monthId
	self.sortType = event.params.sortType or PlansPage.sortTypes[1]

	PlansPage:init(self.monthId, self.sortType)

	local background = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	-- SUB-MAIN LABEL

	local subMainText = display.newText(
		{
			text = "Plans",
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

	local title = display.newText(
		{
			text = self.months[PlansPage.month.month] .. ' ' .. PlansPage.month.year,
			x = display.contentCenterX,
			y = CH * 0.08,
			font = native.systemFont,
			fontSize = FONT_BIG_SIZE,
			align = "left",
			width = display.contentWidth * 0.96,
		}
	)

	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- LABEL TOTAL PROGRESS

	local totalProgressLabelText = display.newText(
		{
			text = "money progress",
			x = display.contentCenterX,
			y = CH * 0.158,
			width = display.contentWidth * 0.96,
			fontSize = FONT_MICRO_SIZE,
			align = "right"
		}
	)

	totalProgressLabelText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- PROGRESS VIEW TOTAL

	local totalProgressView = widget.newProgressView(
		{
			left = display.contentWidth * 0.02,
			top = CH * 0.15,
			width = display.contentWidth * 0.64,
			height = 400,
			isAnimated = true,
		}
	)

	totalProgressView:setProgress(PlansPage.totalProgressValue)

	--- PROGRESS VIEW TOTAL

	local day = os.date("%d")

	local monthProgressView = widget.newProgressView(
		{
			left = display.contentWidth * 0.02,
			top = CH * 0.17,
			width = display.contentWidth * 0.64,
			height = 400,
			isAnimated = true,
		}
	)

	monthProgressView:setProgress(PlansPage.monthProgressValue)

	--- LABEL REAL / PLAN

	local totalPlanRealLabelText = display.newText(
		{
			text = PlansPage.totalReal .. " / " .. PlansPage.totalPlan .. " " .. PlansPage.totalProgressPercent .. "%",
			x = display.contentCenterX,
			y = CH * 0.13,
			width = display.contentWidth * 0.96,
			fontSize = FONT_SMALL_SIZE,
			align = "right"
		}
	)
	totalPlanRealLabelText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- ##### PREV BUTTON

	local prevButton = widget.newButton({
		left = display.contentWidth * 0.6,
		top = CH * 0.025,
		width = display.contentWidth * 0.16,
        label = " <",
		fontSize = FONT_LARGE_SIZE,
		onRelease = function ()
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view", {params={monthId = PlansPage.prevMonthId}})
		end,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	--- ##### NEXT BUTTON

	local nextButton = widget.newButton({
		left = display.contentWidth * 0.8,
		top = CH * 0.025,
		width = display.contentWidth * 0.16,
        label = " >",
		fontSize = FONT_LARGE_SIZE,
		onRelease = function ()
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view", {params={monthId = PlansPage.nextMonthId}})
		end,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	--- LABEL PRIMARY VALUE

	local primaryTotalValueLabelText = display.newText(
		{
			text = "remaining: " .. PlansPage.remaining,
			x = display.contentCenterX,
			y = CH * 0.13,
			width = display.contentWidth * 0.96,
			fontSize = FONT_MICRO_SIZE,
			align = "left"
		}
	)


	--- LABEL MONTH PROGRESS

	local monthProgressLabelText = display.newText(
		{
			text = "month progress",
			x = display.contentCenterX,
			y = CH * 0.177,
			width = display.contentWidth * 0.96,
			fontSize = FONT_MICRO_SIZE,
			align = "right"
		}
	)
	monthProgressLabelText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- LABEL SORT TYPE

	local sortTypeText = display.newText(
		{
			text = "sorted: " .. self.sortType,
			x = display.contentCenterX,
			y = CH * 0.21,
			width = display.contentWidth * 0.96,
			fontSize = FONT_MICRO_SIZE,
			align = "right"
		}
	)
	sortTypeText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	--- SCROLL

	local scrollView = widget.newScrollView({
		top = CH * 0.23,
		width = display.contentWidth,
		height = CH * 0.64,
		scrollWidth = display.contentWidth - 40,
		scrollHeight = display.contentHeight,
		verticalScrollDisabled = false,
		horizontalScrollDisabled = true,
		backgroundColor = BACKGROUND_DEFAULT_COLOR
	})


	local plans = PlansPage.plans

	local currentY = 10

	for key, row in pairs(plans) do

		local categoryText = self:createCategoryText(row)

		categoryText.y = currentY + categoryText.height * 0.5

		local categoryPlanRealText = self:createPlanRealText(row)

		categoryPlanRealText.y = currentY + categoryPlanRealText.height * 0.5
		currentY = currentY + categoryPlanRealText.height + 10

		local editButton = createButtonForPlan(
			scrollView.contentWidth * 0.78,
			row.id,
			row.categoryName,
			row.plan,
			row.real,
			row.id,
			row.desc,
			row.completed,
			self.monthId
		)

		editButton.y = currentY

		local progressView = self:createProgressBar(row)

		progressView.y = currentY + progressView.height * 0.5

		currentY = currentY + editButton.height / 2

		scrollView:insert(categoryText)
		scrollView:insert(categoryPlanRealText)
		scrollView:insert(progressView)
		scrollView:insert(editButton)
	end

	local backButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = CH * 0.90,
		width = display.contentWidth * 0.48,
        label = "  ↩",
		fontSize = FONT_LARGE_SIZE,
		onRelease = function()
			composer.gotoScene("menu_view")
		end,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local addButton = widget.newButton({
		left = display.contentWidth * 0.52,
		top = CH * 0.90,
		width = display.contentWidth * 0.2,
        label = "Add",
		fontSize = FONT_MEDIUM_SIZE,
		onRelease = function()
			composer.gotoScene(VIEW_ADD_PLAN_CATEGORY, {params = {monthId = self.monthId}})
		end,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local changeSortButton = widget.newButton({
		left = display.contentWidth * 0.74,
		top = CH * 0.90,
		width = display.contentWidth * 0.2,
        label = "Sort",
		fontSize = FONT_MEDIUM_SIZE,
		onRelease = function()
			composer.removeScene("plans_view")
			composer.gotoScene(VIEW_PLANS, {params = {monthId = self.monthId, sortType = PlansPage.nextSortType}})
		end,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	sceneGroup:insert(background)
	sceneGroup:insert(subMainText)
	sceneGroup:insert(title)
	sceneGroup:insert(prevButton)
	sceneGroup:insert(nextButton)
	sceneGroup:insert(scrollView)
	sceneGroup:insert(totalProgressLabelText)
	sceneGroup:insert(totalProgressView)
	sceneGroup:insert(sortTypeText)
	sceneGroup:insert(monthProgressLabelText)
	sceneGroup:insert(monthProgressView)
	sceneGroup:insert(totalPlanRealLabelText)
	sceneGroup:insert(primaryTotalValueLabelText)
	sceneGroup:insert(backButton)
	sceneGroup:insert(addButton)
	sceneGroup:insert(changeSortButton)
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

---@param row PlanObject
---@return table
function scene:createCategoryText(row)
	local categoryText = display.newText({
		text = row.categoryEmoji .. " " .. row.categoryName,
		x = display.contentCenterX,
		y = 0,
		width = display.contentWidth * 0.96,
		fontSize = FONT_MEDIUM_SIZE,
		align = "left",
	})

	if row.completed or row.real == row.plan then
		categoryText:setFillColor(unpack(TEXT_DEFAULT_COLOR))
	elseif row.real > row.plan then
		categoryText:setFillColor(unpack(TEXT_FAILED_COLOR))
	else
		categoryText:setFillColor(unpack(TEXT_SUCCESS_COLOR))
	end

	return categoryText
end

---@param row PlanObject
---@return table
function scene:createPlanRealText(row)
	local categoryPlanRealText = display.newText({
		text = row.real .. '/' .. row.plan .. " " .. row.percentFromMonth .. "%",
		x = display.contentCenterX,
		y = 0,
		width = display.contentWidth * 0.50,
		fontSize = FONT_SMALL_SIZE,
		align = "right"
	})
	categoryPlanRealText:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	return categoryPlanRealText
end

---@param row PlanObject
---@return table
function scene:createProgressBar(row)
	local progressView = widget.newProgressView(
		{
			left = display.contentCenterX * 0.02,
			top = 200,
			width = display.contentWidth * 0.75,
			height = 400,
			isAnimated = true,
		}
	)

	progressView:setProgress(row:calcProgress())

	return progressView
end

---------------------------------------------------------------------------------

-- Listener setup
scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

-----------------------------------------------------------------------------------------

return scene