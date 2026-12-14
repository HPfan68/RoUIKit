local UI = require(game:GetService('ReplicatedStorage'):WaitForChild('RoUIKit'))
local gui = UI.mount(game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui'))
local panel = UI.panel(gui,'RoUIKit Demo')
local value = 0
local _,setProgress = UI.progress(panel,value)
UI.button(panel,'Add progress',function()
 value = (value + .1) % 1.1
 setProgress(value)
 UI.toast(gui,('Progress: %d%%'):format(math.round(value*100)))
end)
