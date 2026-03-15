require "src.core.objects.plan_object"

local sqlite3 = require("sqlite3")
local native = require("native")

BaseRepository = {}
BaseRepository.dbFile = "data23.db"
BaseRepository.dbConnect = {}

function BaseRepository:init()
    copyFile("data.txt", nil, BaseRepository.dbFile, system.DocumentsDirectory, false)
    self.path = system.pathForFile(BaseRepository.dbFile, system.DocumentsDirectory)
end

function BaseRepository:close()

end

--- ##### CATEGORIES

---@return CategoryObject
function BaseRepository:getCategories2()
    self.dbConnect = sqlite3.open(self.path)

    local rows = {}

    for row in self.dbConnect:nrows("SELECT * FROM categories") do
        local c = CategoryObject:create(
            row.id,
            row.name
        )

        table.insert(rows, c)
    end

    self.dbConnect:close()

    return rows
end

function BaseRepository:getCategories()
    local rows = {}

    for row in self.dbConnect:nrows("SELECT * FROM categories") do
        table.insert(rows, {name = row.name, emoji = row.emoji})
    end

    return rows
end

function BaseRepository:insertCategory(name)
    self.dbConnect = sqlite3.open(self.path)

    local query = [[
        INSERT INTO categories
        (name, created_at, updated_at, is_temp, type_name, emoji)
        VALUES
        (?, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, ?, ?, ?)
    ]]

    local stmt = self.dbConnect:prepare(query)

    if not stmt then
        local message = self.dbConnect:errmsg()

        native.showAlert(
            "Database error",
            message or "Unknown error",
            { "OK" }
        )
        return
    end

    stmt:bind_values(name, 0, 'primary', '')
    stmt:step()
    stmt:finalize()

    self.dbConnect:close()
end

---@param id integer
---@param name string
function BaseRepository:updateCategory(
    id,
    name
)
    print("@name: " .. name)
    self.dbConnect = sqlite3.open(self.path)

    local query = [[
        UPDATE categories
        SET name = ?
        WHERE id = ?
    ]]

    local stmt = self.dbConnect:prepare(query)

    stmt:bind_values(name, id)
    stmt:step()
    stmt:finalize()

    self.dbConnect:close()
end

---@param category_id number
---@return string|nil
function BaseRepository:getCategoryCreatedAt(category_id)
    self.dbConnect = sqlite3.open(self.path)

    local createdAt = nil

    for row in self.dbConnect:nrows("SELECT created_at FROM categories WHERE id = " .. category_id .. " LIMIT 1") do
        createdAt = row.created_at
    end

    self.dbConnect:close()

    return createdAt
end

---@param category_id number
---@return string|nil
function BaseRepository:getFirstPlanDateForCategory(category_id)
    self.dbConnect = sqlite3.open(self.path)

    local firstCreatedAt = nil

    for row in self.dbConnect:nrows("SELECT MIN(created_at) AS firstCreatedAt FROM plans WHERE category_id = " .. category_id .. " AND created_at IS NOT NULL") do
        firstCreatedAt = row.firstCreatedAt
    end

    self.dbConnect:close()

    return firstCreatedAt
end

---@param category_id number
---@return number
function BaseRepository:getTotalRealForCategoryLastThreeMonths(category_id)
    self.dbConnect = sqlite3.open(self.path)

    local totalReal = 0

    local query = [[
        SELECT COALESCE(SUM(p.real), 0) AS totalReal
        FROM plans AS p
        INNER JOIN months AS m ON (m.id = p.month_id)
        WHERE p.category_id = 
    ]] .. category_id .. [[
        AND date(printf('%04d-%02d-01', m.year, m.month)) >= date('now', 'start of month', '-2 months')
        AND date(printf('%04d-%02d-01', m.year, m.month)) < date('now', 'start of month', '+1 month')
    ]]

    for row in self.dbConnect:nrows(query) do
        totalReal = row.totalReal
    end

    self.dbConnect:close()

    return totalReal
end

--- ##### PLANS

---@param monthId number
---@return PlanObject[]
function BaseRepository:getPlans(monthId)
    self.dbConnect = sqlite3.open(self.path)

    local q = [[
        SELECT 
            p.id,
            p.plan,
            p.real,
            c.name AS category_name,
            c.emoji,
            c.is_temp,
            p.desc,
            p.completed
        FROM plans AS p 
        LEFT JOIN categories AS c ON (c.id = p.category_id)
        WHERE p.month_id = 
    ]] .. monthId

    local rows = {}

    for row in self.dbConnect:nrows(q) do

        local real = row.real

        if real == "" then
            real = 0
        end

        local p = PlanObject:create(
            row.id,
            row.plan,
            real,
            row.category_name,
            row.emoji,
            row.is_temp == 1,
            row.desc,
            row.completed == 1
        )

        table.insert(rows, p)
    end

    self.dbConnect:close()

    return rows
end

function BaseRepository:getPlan(id)
    self.dbConnect = sqlite3.open(self.path)

    local rows = {}

    for row in self.dbConnect:nrows("SELECT p.id, p.plan, p.real FROM plans as p WHERE p.id = " .. id) do

        local p = PlanObject:create(
            row.id,
            row.plan,
            row.real,
            row.category_name,
            row.emoji
        )

        table.insert(rows, p)

        print("SELECT Plan {" .. "id: " .. row.id .. "; real: " .. row.real .. "}")
    end

    self.dbConnect:close()

    return rows
end

---@param category_id number
function BaseRepository:getTotalRealForCategory(category_id)
    self.dbConnect = sqlite3.open(self.path)

    local p = nil

    for row in self.dbConnect:nrows("SELECT SUM(real) AS totalReal FROM plans WHERE category_id = " .. category_id) do
        p = row.totalReal
    end

    self.dbConnect:close()

    return p
end

---@param id integer
---@param plan integer
---@param real integer
---@param desc string
---@param completed boolean
function BaseRepository:updatePlan(
    id,
    plan,
    real,
    desc,
    completed
)
    local completedNumber = completed and 1 or 0

    self.dbConnect = sqlite3.open(self.path)

    print(completedNumber)
    print("Update plan #" .. id .. " plan: " .. plan .. " real: " .. real)

    local query = [[
        UPDATE plans
        SET plan = ?, real = ?, desc = ?, completed = ?
        WHERE id = ?
    ]]

    local stmt = self.dbConnect:prepare(query)

    stmt:bind_values(plan, real, desc, completedNumber, id)
    stmt:step()
    stmt:finalize()

    self.dbConnect:close()
end

---@param monthId number
---@param categoryId number
---@param plan number
---@param real number
function BaseRepository:insertPlan(
    monthId,
    categoryId,
    plan,
    real
)
    self.dbConnect = sqlite3.open(self.path)

    print("Insert plan monthId: " .. monthId .. " categoryId: " .. categoryId .. " plan: " .. plan .. " real: " .. real)

    local query = [[
        INSERT INTO plans
        (user_id, month_id, category_id, plan, real)
        VALUES
        (?, ?, ?, ?, ?)
    ]]

    local stmt = self.dbConnect:prepare(query)

    stmt:bind_values(1, monthId, categoryId, plan, real)
    stmt:step()
    stmt:finalize()

    self.dbConnect:close()
end

---@param id integer
function BaseRepository:deletePlan(id)
    self.dbConnect = sqlite3.open(self.path)

    print("Delete plan #" .. id)

    local query = [[
        DELETE FROM plans WHERE id = ?
    ]]

    local stmt = self.dbConnect:prepare(query)

    stmt:bind_values(id)
    stmt:step()
    stmt:finalize()

    self.dbConnect:close()
end

--- ##### MONTHS

---@param id number
function BaseRepository:getMonth(id)
    self.dbConnect = sqlite3.open(self.path)

    local p = nil

    for row in self.dbConnect:nrows("SELECT * FROM months WHERE id = " .. id) do

        p = MonthObject:create(
            id,
            row.year,
            row.month
        )
    end

    self.dbConnect:close()

    return p
end

---@param monthId number
---@return nil|number
function BaseRepository:getNextMonthId(monthId)
    self.dbConnect = sqlite3.open(self.path)

    local p = nil

    for row in self.dbConnect:nrows("SELECT id FROM months WHERE id > " .. monthId .. " LIMIT 1") do

        p = row.id
    end

    self.dbConnect:close()

    return p
end

---@param monthId number
---@return nil|number
function BaseRepository:getPrevMonthId(monthId)
    self.dbConnect = sqlite3.open(self.path)

    local p = {}

    for row in self.dbConnect:nrows("SELECT id FROM months WHERE id < " .. monthId .. " ORDER BY id DESC LIMIT 1") do

        p = row.id
    end

    self.dbConnect:close()

    return p
end

---@return number
function BaseRepository:getLastMonthId()
    self.dbConnect = sqlite3.open(self.path)

    local p = nil

    for row in self.dbConnect:nrows("SELECT id FROM months ORDER BY id DESC LIMIT 1") do
        p = row.id
    end

    self.dbConnect:close()

    return p
end

---@return MonthObject
function BaseRepository:getLastMonth()
    self.dbConnect = sqlite3.open(self.path)

    local p = nil

    for row in self.dbConnect:nrows("SELECT * FROM months ORDER BY id DESC LIMIT 1") do
        p = MonthObject:create(
            row.id,
            row.year,
            row.month
        )
    end

    self.dbConnect:close()

    return p
end

---@param yearNumber number
---@param monthNumber number
function BaseRepository:insertMonth(
    yearNumber,
    monthNumber
)
    self.dbConnect = sqlite3.open(self.path)

    local query = [[
        INSERT INTO months
        (year, month, created_at, updated_at)
        VALUES
        (?, ?, DATETIME(), DATETIME())
    ]]

    local stmt = self.dbConnect:prepare(query)

    stmt:bind_values(yearNumber, monthNumber)
    stmt:step()
    stmt:finalize()

    self.dbConnect:close()
end

local function doesFileExist( fname, path )
 
    local results = false
 
    -- Path for the file
    local filePath = system.pathForFile( fname, path )
 
    if ( filePath ) then
        local file, errorString = io.open( filePath, "r" )
 
        if not file then
            -- Error occurred; output the cause
            print( "File error: " .. errorString )
        else
            -- File exists!
            print( "File found: " .. fname )
            results = true
            -- Close the file handle
            file:close()
        end
    end
 
    return results
end

function copyFile( srcName, srcPath, dstName, dstPath, overwrite )
 
    local results = false
 
    local fileExists = doesFileExist( srcName, srcPath )
    if ( fileExists == false ) then
        return nil  -- nil = Source file not found
    end
 
    -- Check to see if destination file already exists
    if not ( overwrite ) then
        if ( doesFileExist( dstName, dstPath ) ) then
            return 1  -- 1 = File already exists (don't overwrite)
        end
    end
 
    -- Copy the source file to the destination file
    local rFilePath = system.pathForFile( srcName, srcPath )
    local wFilePath = system.pathForFile( dstName, dstPath )
 
    local rfh = io.open( rFilePath, "rb" )
    local wfh, errorString = io.open( wFilePath, "wb" )
 
    if not ( wfh ) then
        -- Error occurred; output the cause
        print( "File error: " .. errorString )
        return false
    else
        -- Read the file and write to the destination directory
        local data = rfh:read( "*a" )
        if not ( data ) then
            print( "Read error!" )
            return false
        else
            if not ( wfh:write( data ) ) then
                print( "Write error!" )
                return false
            end
        end
    end

    results = 2  -- 2 = File copied successfully!
 
    -- Close file handles
    rfh:close()
    wfh:close()
 
    return results
end