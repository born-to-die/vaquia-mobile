display.setStatusBar(display.DefaultStatusBar)

CW = display.contentWidth
CH = display.contentHeight
CX = display.contentCenterX
CY = display.contentCenterY

SCALE = display.pixelHeight / display.contentHeight

safeTop = display.safeScreenOriginY
safeBottom = display.safeActualContentHeight + safeTop

FONT_MICRO_SIZE = 14
FONT_SMALL_SIZE = 16
FONT_MEDIUM_SIZE = 20
FONT_BIG_SIZE = 26
FONT_LARGE_SIZE = 32
FONT_HEADER_SIZE = 42

HEADER_1_FONT_SIZE = 32
HEADER_2_FONT_SIZE = 6
SUBHEADER_FONT_SIZE = 24

BUTTON_FONT_SIZE = 16

PADDING_TOP_DEFAULT_SIZE = 64
PADDING_DEFAULT_SIZE = 36

MARGIN_1_SIZE = 8

WIDTH_DEFAULT_SIZE = display.contentWidth * 0.96

BACKGROUND_DEFAULT_COLOR = {0.1, 0.1, 0.1}

TEXT_DEFAULT_COLOR = {0.75, 0.75, 0.75}
TEXT_SUCCESS_COLOR = {0.55, 0.95, 0.55}
TEXT_FAILED_COLOR = {0.95, 0.55, 0.55}

STORAGE_CURRENT_MONTH_ID = 29
SALARY = 110000

BLOCK_DEFAULT_HEIGHT = display.contentHeight / 10

VIEW_MENU = "menu_view"
VIEW_PLANS = "plans_view"
VIEW_PLAN_EDIT = "src.views.plan_edit_view"
VIEW_PLAN_ADD = "src.views.plan_add_view"
VIEW_CATEGORIES = "src.views.categories_view"
VIEW_CATEGORY_EDIT = "src.views.category_edit_view"
VIEW_CATEGORY_DETAILS = "src.views.category_details_view"
VIEW_ADD_PLAN_CATEGORY = "src.views.plan_add_category_view"
VIEW_ADD_PLAN_PLAN = "src.views.plan_add_plan_view"
VIEW_IMPORT_DB = "src.views.import_db_view"

local widget = require "widget"
local composer = require "composer"

require("src.core.external.BaseRepository")
require("src.core.pages.plans_page")
require("src.core.pages.categories_page")
require("src.core.pages.category_details_page")

require ("src.core.objects.month_object")

widget.setTheme("widget_theme_android_holo_dark")

local function onSystemEvent( event )
	if( event.type == "applicationExit" ) then
		BaseRepository:close()
	end
end

local function onCategoriesView( event )
	composer.gotoScene( "categories_view" )
end

local function onPlansView( event )
	composer.gotoScene(VIEW_MENU)
end

local function onPlanEditView( event )
	composer.gotoScene("src.views.plan_edit_view")
end

BaseRepository:init()

-- local tabButtons = {
-- 	{
-- 		label="Plans",
-- 		width = 32,
-- 		height = 32,
-- 		onPress = onPlansView,
-- 		selected = true,
-- 		size = SUBHEADER_FONT_SIZE,
-- 		labelYOffset = -8,
-- 	},
-- 	{
-- 		label="Categories",
-- 		width = 32,
-- 		height = 32,
-- 		onPress = onCategoriesView,
-- 		selected = false,
-- 		size = SUBHEADER_FONT_SIZE,
-- 		labelYOffset = -8,
-- 	},
	-- {
	-- 	label="Second",
	-- 	defaultFile="button2.png",
	-- 	overFile="button2-down.png",
	-- 	width = 32,
	-- 	height = 32,
	-- 	onPress=onSecondView
	-- },
-- }

-- local tabBar = widget.newTabBar{
-- 	top = display.contentHeight - 50,
-- 	buttons = tabButtons,
-- }

Runtime:addEventListener("system", onSystemEvent)

onPlansView()
