require "src.core.objects.category_object"

CategoriesPage = {}

CategoriesPage.categories = {}

function CategoriesPage:init()

    self.categories = BaseRepository:getCategories2()

end