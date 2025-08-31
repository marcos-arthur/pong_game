if os.getenv "LOCAL_LUA_DEBUGGER_VSCODE" == "1" then
    local lldebugger = require "lldebugger"
    lldebugger.start()
    local run = love.run
    function love.run(...)
        local f = lldebugger.call(run, false, ...)
        return function(...) return lldebugger.call(f, false, ...) end
    end
end

local viewport_width
local viewport_height

local position_text

local input
local position

local SPEED = 300

---@param text string # A string or number.
---@return number width # The width of the text.
local function get_total_font_width(text)
    return love.graphics.getFont():getWidth(text)
end

---@return number height # The width of the text.
local function get_font_height()
    return love.graphics.getFont():getHeight()
end

---@param width number # The canvas width.
---@param text string # A string or number.
---@return number x_position # The width of the text.
local function centered_text_position_x(width, text)
    return width/2 - get_total_font_width(text)/2
end

---@param height number # The canvas height.
---@return number x_position # The width of the text.
local function centered_text_position_y(height)
    return height/2 - get_font_height()/2
end

function love.load()
    viewport_width = love.graphics.getWidth()
    viewport_height = love.graphics.getHeight()

    input = {['w'] = 0, ['a'] = 0, ['s'] = 0, ['d'] = 0}
    position = {['x'] = 0, ['y'] = 0}
    position_text = "(0w0)"

    print()
end

function love.update(dt)
    local direction_x = (input['d'] - input['a'])
    local direction_y = (input['s'] - input['w'])

    local magnitude = math.sqrt(direction_x^2 + direction_y^2)
    if(magnitude ~= 0) then
        direction_x = direction_x / magnitude
        direction_y = direction_y / magnitude
    end

    position['x'] = position['x'] + direction_x * dt * SPEED
    position['y'] = position['y'] + direction_y * dt * SPEED
end

function love.draw()
    love.graphics.setColor(0, 255, 0)
    love.graphics.print(position_text, position['x'] + centered_text_position_x(viewport_width, position_text), position['y'] +  centered_text_position_y(viewport_height))
end

function love.keypressed(key)
    input[key] = 1
end

function love.keyreleased(key)
    input[key] = 0
end