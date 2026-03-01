require "src.core.objects.plan_object"

---@class PlansPage
---@field prevMonthId number
---@field nextMonthId number
---@field month MonthObject
PlansPage = {}

PlansPage.totalPlan = 0
PlansPage.totalReal = 0
PlansPage.plans = {}
PlansPage.totalProgressValue = 0
PlansPage.totalProgressPercent = 0
PlansPage.monthProgressValue = 0
PlansPage.primaryTotalValue = 0
PlansPage.remaining = 0
PlansPage.prevMonthId = 1
PlansPage.nextMonthId = 1

PlansPage.sortTypes = {"by date", "by percent"}
PlansPage.nextSortType = nil

PlansPage.month = {}

---@param monthId number
---@param sortType string
function PlansPage:init(monthId, sortType)
    self.totalPlan = 0
    self.totalReal = 0
    self.totalProgressValue = 0
    self.totalProgressPercent = 0
    self.primaryTotalValue = 0

    self.prevMonthId = BaseRepository:getPrevMonthId(monthId) or monthId
    self.nextMonthId = BaseRepository:getNextMonthId(monthId) or monthId

    self.month = BaseRepository:getMonth(monthId)

    self.plans = BaseRepository:getPlans(monthId)

    for _, plan in pairs(self.plans) do
        self.totalPlan = self.totalPlan + plan.plan
        self.totalReal = self.totalReal + plan.real
        
        if plan.isTemp == true then
            self.primaryTotalValue = self.primaryTotalValue + plan.plan
        end
    end

    for _, plan in pairs(self.plans) do
        plan:setPercentFromMonth(math.ceil(plan.plan * 100 / self.totalPlan))
    end

    if self.totalPlan ~= 0 then
        self.totalProgressValue = self.totalReal / self.totalPlan
        self.totalProgressPercent = math.floor(self.totalReal * 100 / self.totalPlan)
    end

    self.remaining = SALARY - self.totalReal

    local currentMonthNumber = tonumber(os.date("%m"))

    if self.month.month == currentMonthNumber then
        local year = os.date("%Y")
        local month = os.date("%m")
        local currentDayNumber = tonumber(os.date("%d"))
        local lastDayOfMonth = os.date("*t", os.time{year = year, month = month + 1, day = 0}).day
        self.monthProgressValue = currentDayNumber / lastDayOfMonth
    elseif self.month.month > currentMonthNumber then
        self.monthProgressValue = 0
    else
        self.monthProgressValue = 1
    end

    if sortType == "by percent" then
        table.sort(self.plans, function(plan1, plan2)
            return plan1.percentFromMonth > plan2.percentFromMonth
        end)
    end

    -- SORT TYPE
    local currentSortTypeIndex = -1

    for i, v in ipairs(PlansPage.sortTypes) do
        if v == sortType then
            currentSortTypeIndex = i
            break
        end
    end

    if (currentSortTypeIndex == #self.sortTypes) then
        self.nextSortType = self.sortTypes[1]
    else
        self.nextSortType = self.sortTypes[currentSortTypeIndex + 1]
    end
end