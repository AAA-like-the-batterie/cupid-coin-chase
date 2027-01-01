-- Coin Chase
local cupid = require("cupid")
local WIDTH, HEIGHT = 800, 600
local player = {x = 400, y = 250, w = 32, h = 32, speed = 200}
local walls = {

  {x=0, y= 0, w = WIDTH, h = 40},
  {x = 0, y = HEIGHT - 40, w= WIDTH, h = 40 },
  {x = 0, y = 0, w = 40, h = HEIGHT},
  {x = WIDTH - 40, y = 0, w = 40, h = HEIGHT},

  --interior walls
  {x = 120, y = 120, w = 200, h = 40},
  {x = 480, y = 120, w = 200, h = 40},
  {x = 120, y = 440, w = 200, h = 40},
  {x = 480, y = 440, w = 200, h = 40},
  {x = 200, y = 240, w = 40, h = 120},
  {x = 560, y = 240, w = 40, h = 120},
  {x = 300, y = 280, w = 180, h = 40},
}

local coin
local score = 0
local images = {}
local font
local function drawSprite(image, box) -- scale and draw an image to fit inside a box
  local scaleX = box.w / image:getWidth()
  local scaleY = box.h / image:getHeight()
  love.graphics.draw(image, box.x, box.y, 0, scaleX, scaleY)
end

local function freeSpot(w, h) -- find a random open spot that doesn't overlap any wall
  while true do
    local box = {
      x = love.math.random ( 0, WIDTH - w),
      y = love.math.random(0, HEIGHT - h),
      w = w,
      h = h,
    }
    local free = true
    for _, wall in ipairs(walls) do
      if cupid.overlaps(box, wall) then
        free = false
      end
    end
    if free then
      return box
    end
  end
end

local function placeCoin()
    repeat
      coin = freeSpot(32, 32)
    until not cupid.overlaps(coin, player)
  end

function love.load()
  love.graphics.setDefaultFilter("nearest", "nearest")

  images.player = love.graphics.newImage("sprites/Player.png")
end

local function drawSprite(image, box)
  local scaleX = box.w / image:getWidth()
  local scaleY = box.h / image:getHeight()
  love.graphics.draw(image, box.x, box.y, 0, scaleX, scaleY)
end




function love.update(dt)
 cupid.update(dt)

  local dx = cupid.input.axis("left","right") * player.speed * dt
  local dy = cupid.input.axis("up", "down") * player.speed * dt
  cupid.move(player,dx, dy, walls)
end


function love.draw()
  -- clear fills the whole screen with one color.
  love.graphics.clear(0.55, 0.5,0.7)

  -- draw the walls
    love.graphics.setColor(0.25, 0.2, 0.35)
  for _, wall in ipairs(walls) do
    love.graphics.rectangle("fill", wall.x, wall.y, wall.w, wall.h)
  end
  love.graphics.setColor(1, 1, 1)
  drawSprite(images.player, player)
end



