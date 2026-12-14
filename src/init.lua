-- RoUIKit: lightweight Roblox UI helpers
local TweenService = game:GetService('TweenService')
local UI = {}
local function create(class, parent, props)
 local obj = Instance.new(class)
 for k,v in pairs(props or {}) do obj[k] = v end
 obj.Parent = parent
 return obj
end
local function round(obj)
 create('UICorner', obj, {CornerRadius = UDim.new(0,10)})
end
function UI.mount(parent)
 local gui = create('ScreenGui',parent,{Name='RoUIKit',ResetOnSpawn=false})
 return gui
end
function UI.panel(parent, title)
 local frame = create('Frame',parent,{Size=UDim2.fromScale(.8,.6),Position=UDim2.fromScale(.5,.5),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=Color3.fromRGB(28,30,38)})
 round(frame)
 create('UISizeConstraint',frame,{MaxSize=Vector2.new(480,420)})
 create('UIPadding',frame,{PaddingTop=UDim.new(0,12),PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12),PaddingBottom=UDim.new(0,12)})
 create('UIListLayout',frame,{Padding=UDim.new(0,10),SortOrder=Enum.SortOrder.LayoutOrder})
 create('TextLabel',frame,{Size=UDim2.new(1,0,0,40),BackgroundTransparency=1,Text=title,TextColor3=Color3.new(1,1,1),TextSize=24,Font=Enum.Font.GothamBold,LayoutOrder=-1})
 return frame
end
function UI.button(parent,label,callback)
 local b=create('TextButton',parent,{Size=UDim2.new(1,0,0,44),Text=label,TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(66,91,190),TextSize=16,Font=Enum.Font.Gotham,Selectable=true})
 round(b)
 b.Activated:Connect(callback)
 return b
end
function UI.progress(parent, initial)
 local track=create('Frame',parent,{Size=UDim2.new(1,0,0,16),BackgroundColor3=Color3.fromRGB(55,58,70),ClipsDescendants=true})
 round(track)
 local fill=create('Frame',track,{Size=UDim2.fromScale(0,1),BackgroundColor3=Color3.fromRGB(80,200,145),BorderSizePixel=0})
 round(fill)
 local tween
 local function set(value)
  if tween then tween:Cancel() end
  tween=TweenService:Create(fill,TweenInfo.new(.2),{Size=UDim2.fromScale(math.clamp(value,0,1),1)})
  tween:Play()
 end
 set(initial or 0)
 return track,set
end
function UI.toast(gui,message,seconds)
 local label=create('TextLabel',gui,{AnchorPoint=Vector2.new(.5,1),Position=UDim2.fromScale(.5,.95),Size=UDim2.new(.8,0,0,50),BackgroundColor3=Color3.fromRGB(28,30,38),TextColor3=Color3.new(1,1,1),TextWrapped=true,TextSize=16,Text=message,ZIndex=10})
 round(label)
 task.delay(seconds or 3,function() label:Destroy() end)
 return label
end
return UI
