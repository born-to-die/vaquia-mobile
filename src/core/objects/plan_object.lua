---@class PlanObject
PlanObject = {}
PlanObject.id = 0
PlanObject.plan = 0
PlanObject.real = 0
PlanObject.categoryName = ""
PlanObject.categoryEmoji = ""
PlanObject.isTemp = false
PlanObject.desc = ""
PlanObject.completed = false
PlanObject.percentFromMonth = nil

---@param plan integer
---@param real integer
---@param categoryName string
---@param isTemp boolean
---@param desc string
---@param completed boolean
---@return PlanObject
function PlanObject:create(
    id,
    plan,
    real,
    categoryName,
    categoryEmoji,
    isTemp,
    desc,
    completed
)
    local obj = {}

    obj.id = id
    obj.plan = plan
    obj.real = real
    obj.categoryName = categoryName
    obj.categoryEmoji = categoryEmoji
    obj.isTemp = isTemp
    obj.desc = desc
    obj.completed = completed

    setmetatable(obj, self)
    self.__index = self

    return obj
end

function PlanObject:calcProgress()
    if self.plan == 0 then
        return 0
    end

    return self.real / self.plan
end

---@param percentFromMonth number
function PlanObject:setPercentFromMonth(percentFromMonth)
    self.percentFromMonth = percentFromMonth
end
