---@class MonthObject
---@field id number
---@field year number
---@field month number
MonthObject = {}
MonthObject.month = 1

---@param id number
---@param year number
---@param month number
---@return MonthObject
function MonthObject:create(
    id,
    year,
    month
)
    local obj = {}

    obj.id = id
    obj.year = year
    obj.month = month

    setmetatable(obj, self)
    self.__index = self

    return obj
end
