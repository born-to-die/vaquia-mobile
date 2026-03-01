CategoryDetailsPage = {}

CategoryDetailsPage.total = 0

---@param categoryId number
function CategoryDetailsPage:init(
    categoryId
)
    self.total = BaseRepository:getTotalRealForCategory(categoryId)

    return self
end