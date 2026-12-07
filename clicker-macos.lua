local clicker = _G.keepActiveClicker or {}
_G.keepActiveClicker = clicker

if clicker.timer then
    clicker.timer:stop()
    clicker.timer = nil
end
clicker.running = false
if clicker.menuBar then
    clicker.menuBar:delete()
    clicker.menuBar = nil
end
if clicker.startHotkey then
    clicker.startHotkey:delete()
end
if clicker.stopHotkey then
    clicker.stopHotkey:delete()
end

local function updateMenuBar()
    if clicker.menuBar then
        clicker.menuBar:setTitle(clicker.running and "Clicker: ON" or "Clicker: OFF")
    end
end

local function stopClicker(showNotification)
    local wasRunning = clicker.running or clicker.timer ~= nil
    clicker.running = false
    if clicker.timer then
        clicker.timer:stop()
        clicker.timer = nil
    end
    if showNotification and wasRunning then
        hs.notify.new({ title = "Clicker", informativeText = "Stopped" }):send()
    end
    updateMenuBar()
end

local runCycle

runCycle = function()
    if not clicker.running then
        return
    end

    if tonumber(os.date("%H")) >= 17 then
        stopClicker(true)
        return
    end

    hs.eventtap.leftClick(hs.mouse.absolutePosition())
    hs.eventtap.rightClick(hs.mouse.absolutePosition())
    hs.eventtap.keyStroke({}, "up")

    clicker.timer = hs.timer.doAfter(60, function()
        clicker.timer = nil
        if not clicker.running then
            return
        end
        hs.eventtap.keyStroke({}, "down")
        runCycle()
    end)
end

local function startClicker()
    stopClicker(false)
    clicker.running = true
    updateMenuBar()
    hs.notify.new({ title = "Clicker", informativeText = "Started; stops at 5:00 p.m." }):send()
    runCycle()
end

clicker.menuBar = hs.menubar.new()
if clicker.menuBar then
    clicker.menuBar:setTitle("Clicker: OFF")
    clicker.menuBar:setTooltip("Keep Machine Active clicker")
    clicker.menuBar:setMenu(function()
        return {
            { title = clicker.running and "Status: Running" or "Status: Stopped", disabled = true },
            { title = "-" },
            { title = "Start", fn = startClicker, disabled = clicker.running },
            { title = "Stop", fn = function() stopClicker(true) end, disabled = not clicker.running }
        }
    end)
end

clicker.startHotkey = hs.hotkey.bind({ "ctrl" }, "F3", startClicker)
clicker.stopHotkey = hs.hotkey.bind({ "ctrl", "shift" }, "F3", function()
    stopClicker(true)
end)