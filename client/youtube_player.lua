local smallPlayer = nil
local largePlayer = nil

-- Fonction pour extraire l'ID YouTube de l'URL
local function GetYoutubeID(url)
    local videoId = url:match("v=([%w-_]+)")
    if not videoId then
        videoId = url:match("youtu.be/([%w-_]+)")
    end
    return videoId
end

-- Commande pour jouer en petit format
RegisterCommand("playsmall", function(source, args)
    if #args < 1 then
        TriggerEvent("chat:addMessage", {
            color = {255, 0, 0},
            args = {"Système", "Utilisation: /playsmall [url youtube]"}
        })
        return
    end

    local videoId = GetYoutubeID(args[1])
    if videoId then
        if smallPlayer then
            SetNuiFocus(false, false)
            SendNUIMessage({
                type = "destroySmall"
            })
        end

        SendNUIMessage({
            type = "playSmall",
            videoId = videoId
        })
        smallPlayer = true
    end
end)

-- Commande pour jouer en plein écran
RegisterCommand("playlarge", function(source, args)
    if #args < 1 then
        TriggerEvent("chat:addMessage", {
            color = {255, 0, 0},
            args = {"Système", "Utilisation: /playlarge [url youtube]"}
        })
        return
    end

    local videoId = GetYoutubeID(args[1])
    if videoId then
        if largePlayer then
            SetNuiFocus(false, false)
            SendNUIMessage({
                type = "destroyLarge"
            })
        end

        SetNuiFocus(true, true)
        SendNUIMessage({
            type = "playLarge",
            videoId = videoId
        })
        largePlayer = true
    end
end)

-- Commande pour fermer les lecteurs
RegisterCommand("stopvideo", function()
    if smallPlayer or largePlayer then
        SetNuiFocus(false, false)
        SendNUIMessage({
            type = "destroyAll"
        })
        smallPlayer = nil
        largePlayer = nil
        TriggerEvent("chat:addMessage", {
            color = {0, 255, 0},
            args = {"Système", "Vidéo arrêtée avec succès"}
        })
    end
end)

