loadstring(exports.dgs:dgsImportFunction())()

local customizationWindow = nil

local shopPed = createPed(7, 204.3740234375, -157.830078125, 1000.5234375, 180)
setElementInterior(shopPed, 14)
setElementDimension(shopPed, 1770)

local arrowLeft, arrowRight = nil, nil
local rotateLeftButton, rotateRightButton = nil, nil
local window, buyButton, closeButton
local savedSkin = nil
local gender = nil
local skinCounter = 1

addEventHandler ("onClientClick", root, function(button, state, absoluteX, absoluteY, worldX, worldY, worldZ, clickedElement)
    if button == "left" and state == "up" then 
        if clickedElement == shopPed then
            local x, y, z = getElementPosition(localPlayer)
            local x1, y1, z1 = getElementPosition(shopPed)
            if getDistanceBetweenPoints3D ( x, y, z, x1, y1, z1 ) <= 3 then 
                if exports.global:hasMoney(localPlayer, 2500) then
                    savedSkin = getElementModel(localPlayer)
                    guiSetInputEnabled(true)
                    showChat(false)
                    setCameraMatrix(204.28869628906,-165.08689880371,1001.4290771484,204.29107116699,-164.09870910645,1001.2763671875)
                    setElementPosition(localPlayer, 204.30078125, -161.4609375, 1000.5234375)
                    setElementDimension(localPlayer, tonumber(getElementData(localPlayer, "account:id")) + 999)
                    gender = getElementData(localPlayer, "gender") or 0
                    if gender == 0 then
                        setElementModel(localPlayer, customizableSkins["male"][1])
                    else
                        setElementModel(localPlayer, customizableSkins["female"][1])                        
                    end
                    exports.customization:renderCharacterCustomization(localPlayer, tonumber(getElementModel(localPlayer)))
                    setElementRotation(localPlayer, 0, 0, 180)
                    createShopWindow()
                    createArrows()
                else
                    outputChatBox("You lack 2500$ to customize your character!", 255, 0, 0)
                end
            end
        end
    end
end)

function createArrows()
    -- Screen dimensions
    local screenWidth, screenHeight = guiGetScreenSize()

    -- Left arrow
    arrowLeft = dgsCreateImage(screenWidth/2 - 250, screenHeight / 2 , 150, 150, "img/arrow.png", false)
    dgsSetClickingSound(arrowLeft,"sounds/sound3.mp3")
    dgsSetProperty(arrowLeft, "color", tocolor(255, 255, 255)) -- Default color
    addEventHandler("onDgsMouseEnter", arrowLeft, function()
        dgsSetProperty(arrowLeft, "color", tocolor(24, 114, 255)) -- Hover color
    end, false)
    addEventHandler("onDgsMouseLeave", arrowLeft, function()
        dgsSetProperty(arrowLeft, "color", tocolor(255, 255, 255)) -- Default color
    end, false)

    addEventHandler("onDgsMouseClickUp", arrowLeft, function(button)
        if button == "left" then
            if skinCounter > 1 then 
                skinCounter = skinCounter - 1
                if gender == 0 then 
                    setElementModel(localPlayer, customizableSkins["male"][skinCounter])
                else
                    setElementModel(localPlayer, customizableSkins["female"][skinCounter])
                end
                resetCharacterCustomization(localPlayer)
                exports.customization:renderCharacterCustomization(localPlayer, tonumber(getElementModel(localPlayer)))
                setElementRotation(localPlayer, 0, 0, 180)
            end
        end
    end, false)

    -- Right arrow
    arrowRight = dgsCreateImage(screenWidth/2 + 100, screenHeight / 2 , 150, 150, "img/arrow2.png", false)
    dgsSetClickingSound(arrowRight,"sounds/sound3.mp3")
    dgsSetProperty(arrowRight, "color", tocolor(255, 255, 255)) -- Default color
    addEventHandler("onDgsMouseEnter", arrowRight, function()
        dgsSetProperty(arrowRight, "color", tocolor(24, 114, 255)) -- Hover color
    end, false)
    addEventHandler("onDgsMouseLeave", arrowRight, function()
        dgsSetProperty(arrowRight, "color", tocolor(255, 255, 255)) -- Default color
    end, false)

    addEventHandler("onDgsMouseClickUp", arrowRight, function(button)
        if button == "left" then
            local selectedGender = "male"
            if gender == 0 then 
                selectedGender = "male"
            else
                selectedGender = "female"
            end
            if skinCounter < #customizableSkins[selectedGender] then 
                skinCounter = skinCounter + 1
                if gender == 0 then 
                    setElementModel(localPlayer, customizableSkins["male"][skinCounter])
                else
                    setElementModel(localPlayer, customizableSkins["female"][skinCounter])
                end
                resetCharacterCustomization(localPlayer)
                exports.customization:renderCharacterCustomization(localPlayer, tonumber(getElementModel(localPlayer)))
            end
        end
    end, false)
end

function createShopWindow()
    -- Avoid creating multiple windows
    if isElement(window) then return end

    -- Screen dimensions
    local screenWidth, screenHeight = guiGetScreenSize()
    local windowWidth, windowHeight = 200, 120
    local posX = screenWidth * 0.1 -- Right side with 10px margin
    local posY = screenHeight / 2 - windowHeight / 2 -- Centered vertically

    -- Create DGS window
    window = dgsCreateWindow(posX, posY, windowWidth, windowHeight, "Shop Options", false)
    dgsWindowSetCloseButtonEnabled(window, false)

    -- Prevent dragging or closing from the title bar
    dgsWindowSetMovable(window, false)
    dgsWindowSetSizable(window, false)

    -- Create "Buy" button
    buyButton = dgsCreateButton(10, 10, 180, 30, "Save Customization", false, window)
    dgsSetProperty(buyButton, "color", {tocolor(36, 36, 36, 255), tocolor(24, 114, 255), tocolor(24, 114, 255)})
    dgsSetProperty(buyButton, "textSize", {1.2, 1.2})
    addEventHandler("onDgsMouseClickUp", buyButton, function()
        if not exports.global:hasMoney(localPlayer, 2500) then
            return outputChatBox("You lack 2500$ to finish the customization", 255, 0, 0)
        end
        triggerServerEvent("customization:saveCustomization", localPlayer, localPlayer, getElementModel(localPlayer), getCreationClothes())
        if isElement(window) then
            dgsCloseWindow(window)
            window = nil
            -- Destroy arrows
            if isElement(arrowLeft) then destroyElement(arrowLeft) end
            if isElement(arrowRight) then destroyElement(arrowRight) end
            if isElement(rotateLeftButton) then destroyElement(rotateLeftButton) end
            if isElement(rotateRightButton) then destroyElement(rotateRightButton) end
            showChat(true)
            showCursor(false)
            guiSetInputEnabled(false)
            setCameraTarget(localPlayer)
            setElementDimension(localPlayer, 1770)
            setElementPosition(localPlayer, 203.34765625, -159.54296875, 1000.5234375)
            savedSkin = nil
            gender = nil
            skinCounter = 1
            if isElement(customizationWindow) then 
                destroyElement(customizationWindow)
            end
        end
    end, false)

    -- Create "Close" button
    closeButton = dgsCreateButton(10, 55, 180, 30, "Cancel", false, window)
    dgsSetProperty(closeButton, "color", {tocolor(36, 36, 36, 255), tocolor(255, 0, 0), tocolor(255, 0, 0)})
    dgsSetProperty(closeButton, "textSize", {1.2, 1.2})
    addEventHandler("onDgsMouseClickUp", closeButton, destroyShopWindow, false)
end

function destroyShopWindow()
    if isElement(window) then
        dgsCloseWindow(window)
        window = nil
        -- Destroy arrows
        if isElement(arrowLeft) then destroyElement(arrowLeft) end
        if isElement(arrowRight) then destroyElement(arrowRight) end
        showChat(true)
        showCursor(false)
        guiSetInputEnabled(false)
        setCameraTarget(localPlayer)
        setElementDimension(localPlayer, 1770)
        setElementPosition(localPlayer, 203.34765625, -159.54296875, 1000.5234375)
            resetCharacterCustomization(localPlayer)
            setElementModel(localPlayer, savedSkin)
            triggerServerEvent("customization:restorePlayerClothes", localPlayer, localPlayer, savedSkin)
        savedSkin = nil
        gender = nil
        skinCounter = 1
        if isElement(customizationWindow) then 
            destroyElement(customizationWindow)
        end
        if isElement(rotateLeftButton) then destroyElement(rotateLeftButton) end
        if isElement(rotateRightButton) then destroyElement(rotateRightButton) end
    end
end

local texture = {}
local myShader = {}
local mycharacter = {}

-- UI Infos

local options = {
    {"Face", "Shirt"},
    {"Pants", "Shoes"},
    {"Gloves"}
}

local playerOptions = {}
local clothesLabels = {}

--

local myShader_raw_data = [[
	texture tex;
	technique replace {
		pass P0 {
			Texture[0] = tex;
		}
	}
]]

createEvent = function(eventname, ...)
	addEvent(eventname, true)
	addEventHandler(eventname, ...)
end

function applyTexture(element, shader, dir)
	texture[element] = dxCreateTexture(dir, "dxt5")
	dxSetShaderValue(shader, "tex", texture[element])
	destroyElement(texture[element])
end

function clearShaderClothe(element, clotheType, clotheIndex)
    if not myShader[element] then
        myShader[element] = {}
        texture[element] = {}
    end
    
    if not myShader[element][clotheType] then
        myShader[element][clotheType] = {}
    end

    if isElement(myShader[element][clotheType]) then
        destroyElement(myShader[element][clotheType])
    end

    if clotheIndex then
        if clotheIndex ~= 0 then 
            local layerPriority = 0
            if clotheType == "Gloves" or clotheType == "Shirt" then 
                layerPriority = 5  
            end
            if getElementModel(element) == 12 and clotheType == "Pants" then 
                layerPriority = 5
            end
            myShader[element][clotheType] = dxCreateShader(myShader_raw_data, {}, layerPriority, 0, true, "ped")
            local textures = engineGetModelTextureNames(getElementModel(element))
            for _, textureName in ipairs(textures) do
                engineApplyShaderToWorldTexture(myShader[element][clotheType], textureName, element)
            end
        end
    end
end
function clearPlayerShaderClothe(element, clothes)
    if clothes then 
        for i, v in pairs(clothes) do
            clearShaderClothe(element, i) 
        end
    end
end
createEvent("clearPlayerShaderClothe", getRootElement(),clearPlayerShaderClothe)

function setClothe(element, skin, clotheType, clotheIndex)

	if clothesTable[skin][clotheType] then
		clearShaderClothe(element, clotheType, clotheIndex)
        if clotheIndex ~= 0 then 
            applyTexture(element, myShader[element][clotheType], "textures/"..skin.."/"..clothesTable[skin][clotheType][clotheIndex])
        end
	end						
end

function setPlayerClothe(element, skin, clothes)
	if clothes then
		for i, v in pairs(clothes) do
			setClothe(element, skin, i, tonumber(v))
		end
	end
end
createEvent("setPlayerClothe", getRootElement(),setPlayerClothe)

createEvent("setPlayersClothes", getRootElement(), 
	function(clothe)
		local inTable = {}
		inTable = clothe
		for i, player in ipairs(getElementsByType("player")) do
			if inTable[player] then
                local playerSkin = getElementModel(player)
                if clothesTable[playerSkin] then 
                    setPlayerClothe(player, playerSkin, inTable[player])
                end
			end
		end
	end
)

function getCreationClothes()
    return playerOptions
end

addEventHandler("onClientPlayerQuit", getRootElement(), 
	function()
		if myShader[source] then 
			for i, v in pairs(myShader[source]) do 
				if isElement(v) then 
					destroyElement(v)
				end
			end 
			myShader[source] = nil
		end
	end
)

function renderCharacterCustomization(thePed, elementModel)
    local pedSkin = elementModel

    if isElement(customizationWindow) then
        destroyElement(customizationWindow)
        customizationWindow = nil
        return
    end

    local screenW, screenH = guiGetScreenSize()

    local labelWidth = 120
    local arrowWidth, arrowHeight = 30, 30
    local spacingX = 10
    local spacingY = 10

    local totalRowWidth = (#options[1] * (labelWidth + 2 * arrowWidth + spacingX)) - spacingX
    local windowWidth = totalRowWidth + 40
    local windowHeight = (#options * (arrowHeight + spacingY)) + 50

    local posX, posY = (screenW - windowWidth) / 2, 50

    customizationWindow = dgsCreateWindow(posX, posY, windowWidth, windowHeight, "Customization Window", false, tocolor(255, 255, 255, 255))
    dgsWindowSetSizable(customizationWindow, false)
    dgsWindowSetMovable(customizationWindow, false)
    dgsWindowSetCloseButtonEnabled(customizationWindow, false)

    local startX = (windowWidth - totalRowWidth) / 2
    local startY = 15

    for rowIndex, rowOptions in ipairs(options) do
        for colIndex, option in ipairs(rowOptions) do
            local x = startX + (labelWidth + 2 * arrowWidth + spacingX) * (colIndex - 1)
            local y = startY + (arrowHeight + spacingY) * (rowIndex - 1)

            local maxClothes = 0

            if clothesTable[pedSkin] then 
                maxClothes = #clothesTable[pedSkin][option] 
            end          
            if maxClothes > 0 then 
                if not playerOptions[option] then
                    playerOptions[option] = 0 
                end
                local leftArrow = dgsCreateButton(x, y, arrowWidth, arrowHeight, "<", false, customizationWindow)
                dgsSetClickingSound(leftArrow, "sounds/sound3.mp3")
                dgsSetProperty(leftArrow, "alignment", {"center", "center"})
                dgsSetProperty(leftArrow,"color",{tocolor(36,36,36,255),tocolor(24, 114, 255),tocolor(24, 114, 255)})
                dgsSetProperty(leftArrow,"textSize",{1.2,1.2})
                dgsSetEnabled(leftArrow, maxClothes > 0)
    
                clothesLabels[option] = dgsCreateLabel(x + arrowWidth, y - 1, labelWidth, arrowHeight, option.." ("..playerOptions[option].."/"..maxClothes..")", false, customizationWindow)
                dgsSetProperty(clothesLabels[option], "alignment", {"center", "center"})
    
                local rightArrow = dgsCreateButton(x + arrowWidth + labelWidth, y, arrowWidth, arrowHeight, ">", false, customizationWindow)
                dgsSetClickingSound(rightArrow, "sounds/sound3.mp3")
                dgsSetProperty(rightArrow, "alignment", {"center", "center"})
                dgsSetProperty(rightArrow,"color",{tocolor(36,36,36,255),tocolor(24, 114, 255),tocolor(24, 114, 255)})
                dgsSetProperty(rightArrow,"textSize",{1.2,1.2})
                dgsSetEnabled(rightArrow, maxClothes > 0)
    
                addEventHandler("onDgsMouseClick", leftArrow, function(button, state)
                    if button == "left" and state == "down" then
                        if playerOptions[option] > 0 then
                            playerOptions[option] = playerOptions[option] - 1
                            dgsSetText(clothesLabels[option], option.." ("..playerOptions[option].."/"..maxClothes..")")
                            setClothe(thePed, pedSkin, option, playerOptions[option]) 
                        end
                    end
                end, false)
    
                addEventHandler("onDgsMouseClick", rightArrow, function(button, state)
                    if button == "left" and state == "down" then
                        if playerOptions[option] < maxClothes then
                            playerOptions[option] = playerOptions[option] + 1
                            dgsSetText(clothesLabels[option], option.." ("..playerOptions[option].."/"..maxClothes..")")
                            setClothe(thePed, pedSkin, option, playerOptions[option]) 
                        end
                    end
                end, false)
            end
        end
    end

    dgsSetProperty(customizationWindow, "color", tocolor(15, 15, 15, 230))

    -- Add rotation buttons at the bottom of the screen
    local buttonMargin = 30
    local buttonWidth = 100
    local buttonHeight = 30
    local buttonY = screenH - buttonHeight - buttonMargin -- Position the buttons at the bottom of the screen

    rotateLeftButton = dgsCreateButton(posX + (windowWidth / 2) - buttonWidth - 80, buttonY, buttonWidth, buttonHeight, "Rotate Left", false)
    dgsSetProperty(rotateLeftButton, "color", {tocolor(36, 36, 36, 255), tocolor(24, 114, 255), tocolor(24, 114, 255)})
    dgsSetProperty(rotateLeftButton, "textSize", {1.2, 1.2})

    rotateRightButton = dgsCreateButton(posX + (windowWidth / 2) + 90, buttonY, buttonWidth, buttonHeight, "Rotate Right", false)
    dgsSetProperty(rotateRightButton, "color", {tocolor(36, 36, 36, 255), tocolor(24, 114, 255), tocolor(24, 114, 255)})
    dgsSetProperty(rotateRightButton, "textSize", {1.2, 1.2})

    -- Add rotation functionality for left button
    addEventHandler("onDgsMouseClick", rotateLeftButton, function(button, state)
        if button == "left" and state == "down" then
            local rx, ry, rz = getElementRotation(thePed)
            setElementRotation(thePed, 0, 0, rz - 15)
        end
    end, false)

    -- Add rotation functionality for right button
    addEventHandler("onDgsMouseClick", rotateRightButton, function(button, state)
        if button == "left" and state == "down" then
            local rx, ry, rz = getElementRotation(thePed)
            setElementRotation(thePed, 0, 0, rz + 15)
        end
    end, false)
end


function resetCharacterCustomization(thePed)
    if customizationWindow and isElement(customizationWindow) then 
        if isElement(rotateLeftButton) then destroyElement(rotateLeftButton) end
        if isElement(rotateRightButton) then destroyElement(rotateRightButton) end
        destroyElement(customizationWindow)
        playerOptions = {}
        clothesLabels = {}
        for rowIndex, rowOptions in ipairs(options) do
            for colIndex, option in ipairs(rowOptions) do
                clearShaderClothe(thePed, option)
            end
        end
    end
end
