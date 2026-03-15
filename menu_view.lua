local composer = require( "composer" )
local native = require("native")
local display = require("display")
local widget = require("widget")
local system = require("system")
local sqlite3 = require("sqlite3")

local scene = composer.newScene()

local function quoteIdentifier(identifier)
	return '"' .. tostring(identifier):gsub('"', '""') .. '"'
end

local function createDatabaseDumpFile()
	local dbPath = system.pathForFile(BaseRepository.dbFile, system.DocumentsDirectory)
	local dumpFileName = BaseRepository.dbFile .. ".sql"
	local dumpFilePath = system.pathForFile(dumpFileName, system.DocumentsDirectory)

	local db = sqlite3.open(dbPath)
	local dumpFile, dumpError = io.open(dumpFilePath, "w")

	if not dumpFile then
		db:close()
		return nil, dumpError
	end

	dumpFile:write("BEGIN TRANSACTION;\n")

	for row in db:nrows("SELECT name, sql FROM sqlite_master WHERE type = 'table' AND name NOT LIKE 'sqlite_%' ORDER BY name") do
		local tableName = row.name
		local quotedTableName = quoteIdentifier(tableName)

		if row.sql then
			dumpFile:write(row.sql .. ";\n")
		end

		local columnNames = {}
		for column in db:nrows("PRAGMA table_info(" .. quotedTableName .. ")") do
			table.insert(columnNames, quoteIdentifier(column.name))
		end

		if #columnNames > 0 then
			local valuesQuery = "SELECT " .. table.concat(columnNames, ", ") .. " FROM " .. quotedTableName

			for dataRow in db:nrows(valuesQuery) do
				local values = {}
				for _, columnName in ipairs(columnNames) do
					local value = dataRow[columnName:sub(2, -2)]
					if value == nil then
						table.insert(values, "NULL")
					elseif type(value) == "number" then
						table.insert(values, tostring(value))
					else
						table.insert(values, "'" .. tostring(value):gsub("'", "''") .. "'")
					end
				end

				dumpFile:write("INSERT INTO " .. quotedTableName .. " VALUES (" .. table.concat(values, ", ") .. ");\n")
			end
		end

		dumpFile:write("\n")
	end

	dumpFile:write("COMMIT;\n")
	dumpFile:close()
	db:close()

	return dumpFileName
end

function scene:create(event)

	local sceneGroup = self.view

	local background = display.newRect(
		display.contentCenterX,
		display.contentCenterY,
		display.contentWidth,
		display.contentHeight
	)
	background:setFillColor(unpack(BACKGROUND_DEFAULT_COLOR))

	local title = display.newText(
		"Vaquita 0.1 42",
		display.contentCenterX,
		64,
		native.systemFont,
		FONT_HEADER_SIZE
	)
	title:setFillColor(unpack(TEXT_DEFAULT_COLOR))

	local plansButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 3,
		width = display.contentWidth * 0.96,
        label = "📅 PLANS",
        onRelease = function ()
			composer.removeScene("plans_view")
			composer.gotoScene("plans_view", {params={monthId = BaseRepository:getLastMonthId()}})
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local catsButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 4,
		width = display.contentWidth * 0.96,
        label = "📚 CATEGORIES",
        onRelease = function ()
			composer.removeScene("src.views.categories_view")
			composer.gotoScene("src.views.categories_view")
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local addCategoryButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 5,
		width = display.contentWidth * 0.96,
        label = "ADD CATEGORY",
        onRelease = function ()
			composer.removeScene("src.views.category_add_view")
			composer.gotoScene("src.views.category_add_view")
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local addMonthButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 6,
		width = display.contentWidth * 0.96,
        label = "+ ADD MONTH",
        onRelease = function ()
			local lastMonth = BaseRepository:getLastMonth()
			local nextYearNumber = lastMonth.year
			local nextMonthNumber = lastMonth.month + 1

			if nextMonthNumber == 13 then
				nextMonthNumber = 1
				nextYearNumber = nextYearNumber + 1
			end

			local function onComplete( event )
				if event.action == "clicked" then
					local i = event.index
					if i == 2 then
						BaseRepository:insertMonth(nextYearNumber, nextMonthNumber)

						native.showAlert(
							"Success",
							"Month " .. nextYearNumber .. "-" .. nextMonthNumber .. " successfully added",
							{"OK" }
						)
					end
				end
			end

			native.showAlert(
				"Add month",
				"Add new month " .. nextYearNumber .. "-" .. nextMonthNumber .. "?",
				{"Cancel", "Confirm"},
				onComplete
			)
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	local backupButton = widget.newButton({
		left = display.contentWidth * 0.02,
		top = BLOCK_DEFAULT_HEIGHT * 7,
		width = display.contentWidth * 0.96,
        label = "⤴️ BACKUP",
        onRelease = function ()
			native.showPopup("mail", {
				subject = "Экспорт базы данных",
				body = "Смотри файл во вложении.",
				attachment = {
					{
						baseDir = system.DocumentsDirectory,
						filename = BaseRepository.dbFile,
						type = "application/octet-stream"
					}
				}
			})
		end,
		fontSize = BUTTON_FONT_SIZE,
		labelAlign = "left",
		labelXOffset = display.contentWidth * 0.02
    })

	sceneGroup:insert(background)
	sceneGroup:insert(title)
	sceneGroup:insert(plansButton)
	sceneGroup:insert(catsButton)
	sceneGroup:insert(addMonthButton)
	sceneGroup:insert(addCategoryButton)
	sceneGroup:insert(backupButton)
end

function scene:show( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	if phase == "will" then
	elseif phase == "did" then
	end	
end

function scene:hide( event )
	local sceneGroup = self.view
	local phase = event.phase
	
	if event.phase == "will" then
		-- Called when the scene is on screen and is about to move off screen
		--
		-- INSERT code here to pause the scene
		-- e.g. stop timers, stop animation, unload sounds, etc.)
	elseif phase == "did" then
		-- Called when the scene is now off screen
	end
end

function scene:destroy( event )
	local sceneGroup = self.view
end

---------------------------------------------------------------------------------

-- Listener setup
scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )
scene:addEventListener( "destroy", scene )

-----------------------------------------------------------------------------------------

return scene
