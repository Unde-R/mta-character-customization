local ClothesInUsing = {}

function UpdatePlayerClothes(element, clothes)
    ClothesInUsing[element] = clothes
    local elementSkin = getElementModel(element)
    triggerClientEvent(root, "setPlayerClothe", root, element, elementSkin, clothes)
    triggerClientEvent(element, "setPlayersClothes", element, ClothesInUsing)
end

function refreshPlayerClothes(element)
    return ClothesInUsing[element]
end

function restorePlayerClothes(element, elementSkin)
    setElementModel(element, elementSkin)
    triggerClientEvent(element, "setPlayerClothe", element, element, elementSkin, ClothesInUsing[element])
end
addEvent("customization:restorePlayerClothes", true)
addEventHandler("customization:restorePlayerClothes", getRootElement(), restorePlayerClothes)

function saveCustomization(element, elementSkin, clothes)
    outputChatBox("You've successfuly customized your character!", element, 0, 255, 0)
    exports.global:takeMoney(element, 2500)
    setElementModel(element, elementSkin)
    UpdatePlayerClothes(element, clothes)
    dbExec ( exports.mysql:getConn('mta') , "UPDATE characters SET skin=?, clothes=? WHERE id=?", elementSkin, toJSON(clothes), getElementData( element, "dbid" ) )
end
addEvent("customization:saveCustomization", true)
addEventHandler("customization:saveCustomization", getRootElement(), saveCustomization)

addEventHandler("onPlayerQuit", root, 
    function()
        ClothesInUsing[source] = nil
    end
)

function loadCharacter(element, clothes)
    ClothesInUsing[element] = clothes
    UpdatePlayerClothes(element, clothes)
end

addEventHandler("account:character:select", getRootElement(), function()
    triggerClientEvent(root, "clearPlayerShaderClothe", root, source, ClothesInUsing[source])
    ClothesInUsing[source] = nil
end)