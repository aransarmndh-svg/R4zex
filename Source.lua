local isFlying = false
local isSpeedOn = false
local isJumpOn = false

local player = entities.GetLocalPlayer()
local originalSpeed = player:GetSpeed()
local originalJumpHeight = player:GetJumpHeight()

local object = entities.GetLocalPlayer()
local originalMaterial = object:GetMaterial()

local guiWindow = gui.CreateWindow("Delta Script - Funciones y Shaders", 400, 400)

local flyButton = gui.CreateButton("Activar/Desactivar Vuelo", 20, 50, 200, 30)
local speedButton = gui.CreateButton("Activar/Desactivar Speed", 20, 100, 200, 30)
local jumpButton = gui.CreateButton("Activar/Desactivar Salto", 20, 150, 200, 30)

local speedSlider = gui.CreateSlider("Ajuste de velocidad", 20, 200, 200, 30, 1, 10)
local jumpSlider = gui.CreateSlider("Ajuste de salto", 20, 250, 200, 30, 1, 10)
local brightnessSlider = gui.CreateSlider("Brillo", 20, 300, 200, 30, 0, 5)
local transparencySlider = gui.CreateSlider("Transparencia", 20, 350, 200, 30, 0, 100)

local flyCheckBox = gui.CreateCheckBox("Activar Vuelo", 240, 50, 200, 30)
local speedCheckBox = gui.CreateCheckBox("Activar Speed", 240, 100, 200, 30)
local jumpCheckBox = gui.CreateCheckBox("Activar Salto", 240, 150, 200, 30)

local colorButton = gui.CreateButton("Cambiar Color", 240, 200, 200, 30)

flyButton.OnClick = function()
    isFlying = not isFlying
    if isFlying then
        print("Vuelo activado")
        player:SetVelocity(Vector(0, 0, 0))
    else
        print("Vuelo desactivado")
        player:SetVelocity(Vector(0, 0, 500))
    end
end

speedButton.OnClick = function()
    isSpeedOn = not isSpeedOn
    if isSpeedOn then
        print("Velocidad activada")
        player:SetSpeed(originalSpeed * 2)
    else
        print("Velocidad desactivada")
        player:SetSpeed(originalSpeed)
    end
end

jumpButton.OnClick = function()
    isJumpOn = not isJumpOn
    if isJumpOn then
        print("Salto activado")
        player:SetJumpHeight(originalJumpHeight * 2)
    else
        print("Salto desactivado")
        player:SetJumpHeight(originalJumpHeight)
    end
end

flyCheckBox.OnCheck = function(isChecked)
    if isChecked then
        print("Vuelo activado (checkbox)")
        player:SetVelocity(Vector(0, 0, 0))
    else
        print("Vuelo desactivado (checkbox)")
        player:SetVelocity(Vector(0, 0, 500))
    end
end

speedCheckBox.OnCheck = function(isChecked)
    if isChecked then
        print("Velocidad activada (checkbox)")
        player:SetSpeed(originalSpeed * 2)
    else
        print("Velocidad desactivada (checkbox)")
        player:SetSpeed(originalSpeed)
    end
end

jumpCheckBox.OnCheck = function(isChecked)
    if isChecked then
        print("Salto activado (checkbox)")
        player:SetJumpHeight(originalJumpHeight * 2)
    else
        print("Salto desactivado (checkbox)")
        player:SetJumpHeight(originalJumpHeight)
    end
end

speedSlider.OnChange = function(value)
    print("Nuevo valor de velocidad: " .. value)
    player:SetSpeed(originalSpeed * value)
end

jumpSlider.OnChange = function(value)
    print("Nuevo valor de salto: " .. value)
    player:SetJumpHeight(originalJumpHeight * value)
end

brightnessSlider.OnChange = function(value)
    print("Brillo ajustado a: " .. value)
    object:SetShaderParam("glow", value)
end

transparencySlider.OnChange = function(value)
    local alpha = 255 - value
    print("Transparencia ajustada a: " .. alpha)
    object:SetAlpha(alpha)
end

colorButton.OnClick = function()
    local randomColor = Color(math.random(0, 255), math.random(0, 255), math.random(0, 255))
    object:SetColor(randomColor)
    print("Color cambiado a: " .. tostring(randomColor))
end

guiWindow.Show()

