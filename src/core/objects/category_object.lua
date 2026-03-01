---@class CategoryObject
CategoryObject = {}
CategoryObject.id = 0
CategoryObject.name = ""

---@param id integer
---@param name string
---@return CategoryObject
function CategoryObject:create(
    id,
    name
)
    local obj = {}

    obj.id = id
    obj.name = name

    setmetatable(obj, self)
    self.__index = self

    return obj
end
