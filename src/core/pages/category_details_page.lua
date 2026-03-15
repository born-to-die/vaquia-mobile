CategoryDetailsPage = {}

CategoryDetailsPage.total = 0
CategoryDetailsPage.categoryCreatedAt = nil
CategoryDetailsPage.firstPlanDate = nil
CategoryDetailsPage.lastThreeMonthsTotal = 0.0

---@param categoryId number
function CategoryDetailsPage:init(
    categoryId
)
    self.total = BaseRepository:getTotalRealForCategory(categoryId)
    self.categoryCreatedAt = BaseRepository:getCategoryCreatedAt(categoryId)
    self.firstPlanDate = BaseRepository:getFirstPlanDateForCategory(categoryId)
    self.lastThreeMonthsTotal = BaseRepository:getTotalRealForCategoryLastThreeMonths(categoryId)

    return self
end