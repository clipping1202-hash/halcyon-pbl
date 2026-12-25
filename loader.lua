local P=game:GetService("Players")
local R=game:GetService("RunService")
local C=game:GetService("CoreGui")
local U=game:GetService("UserInputService")
local H=game:GetService("HttpService")
local L=P.LocalPlayer
local K=workspace.CurrentCamera

local CFG,KEY="halcyon_pbl_cfg.json","1234"
local s={paid=false,trial=false,tL=0,box=false,bH=0.5,sk=false,sH=0.15,nm=false,nH=0.55,hp=false,hH=0.33,tr=false,tH=0.8,soft=false,aB="Q",aHeld=false,aF=250,aS=0.25,aHue=0.55,hb=false,hC=false,hBH=0,hS=1,uH=0.5}
if isfile and isfile(CFG) then local ok,d=pcall(function() return H:JSONDecode(readfile(CFG)) end); if ok and type(d)=="table" then for k,v in pairs(d) do if s[k]~=nil then s[k]=v end end end end
local function sv() if writefile then pcall(function() writefile(CFG,H:JSONEncode(s)) end) end end
local function col(x) return Color3.fromHSV(math.clamp(x,0,1),1,1) end
local function ok() return s.paid or s.trial end

local G=Instance.new("ScreenGui",C)
G.Name="Halcyon";G.ResetOnSpawn=false;G.IgnoreGuiInset=true

local F=Instance.new("Frame",G)
F.Size=UDim2.new(0,390,0,430)
F.Position=UDim2.new(0.5,-195,0.5,-215)
F.BackgroundColor3=Color3.fromRGB(12,12,15)
F.BorderSizePixel=0;F.Active=true;F.Draggable=true
Instance.new("UICorner",F).CornerRadius=UDim.new(0,4)
local B=Instance.new("UIStroke",F);B.Color=col(s.uH);B.Thickness=1

local TB=Instance.new("Frame",F)
TB.Size=UDim2.new(1,0,0,26);TB.BackgroundColor3=Color3.fromRGB(17,17,21);TB.BorderSizePixel=0
local TL=Instance.new("TextLabel",TB)
TL.Size=UDim2.new(1,-80,1,0);TL.Position=UDim2.new(0,10,0,0);TL.BackgroundTransparency=1
TL.Text="HALCYON // PBL";TL.TextColor3=col(s.uH);TL.Font=Enum.Font.GothamBold;TL.TextSize=12;TL.TextXAlignment=Enum.TextXAlignment.Left
local BG=Instance.new("TextLabel",TB)
BG.Size=UDim2.new(0,52,0,18);BG.Position=UDim2.new(1,-78,0,4);BG.BackgroundColor3=Color3.fromRGB(25,25,31);BG.BorderSizePixel=0
BG.Text=s.paid and "PAID" or (s.trial and "TRIAL" or "FREE");BG.TextColor3=col(s.uH);BG.Font=Enum.Font.GothamBold;BG.TextSize=10
local X=Instance.new("TextButton",TB)
X.Size=UDim2.new(0,22,0,22);X.Position=UDim2.new(1,-24,0,2);X.BackgroundColor3=Color3.fromRGB(25,25,31);X.BorderSizePixel=0
X.Text="×";X.TextColor3=Color3.fromRGB(200,200,210);X.Font=Enum.Font.GothamBold;X.TextSize=14

local E={}
local function dl(id) if E[id] then for _,o in pairs(E[id]) do if o.Parent then o:Destroy() end end E[id]=nil end end
local function wipe() for id in pairs(E) do dl(id) end; s.box=false;s.sk=false;s.nm=false;s.hp=false;s.tr=false;s.soft=false;s.hb=false;s.hC=false end
X.MouseButton1Click:Connect(function() F.Visible=false; wipe(); sv() end)

local tabs,pages,T={},{},{}
local function reg(e) table.insert(T,e); return e end
local RF=Instance.new("Frame",F)
RF.Size=UDim2.new(1,-16,0,26);RF.Position=UDim2.new(0,8,0,28);RF.BackgroundTransparency=1
local RL=Instance.new("UIListLayout",RF)
RL.FillDirection=Enum.FillDirection.Horizontal;RL.Padding=UDim.new(0,4)
local BD=Instance.new("Frame",F)
BD.Size=UDim2.new(1,-16,1,-58);BD.Position=UDim2.new(0,8,0,56)
BD.BackgroundTransparency=1;BD.ClipsDescendants=true

local function ref()
  local c=col(s.uH);B.Color=c;BG.TextColor3=c
  for _,e in ipairs(T) do if e.Parent then e.TextColor3=c end end
end

local function mT(n,o)
  local b=reg(Instance.new("TextButton",RF))
  b.Size=UDim2.new(0,110,1,0);b.LayoutOrder=o
  b.BackgroundColor3=Color3.fromRGB(22,22,26);b.BorderSizePixel=0
  b.Text=n;b.TextColor3=col(s.uH);b.Font=Enum.Font.GothamMedium;b.TextSize=11
  Instance.new("UICorner",b).CornerRadius=UDim.new(0,2)
  local p=Instance.new("ScrollingFrame",BD)
  p.Size=UDim2.new(1,0,1,0);p.BackgroundTransparency=1;p.BorderSizePixel=0
  p.ScrollBarThickness=2;p.AutomaticCanvasSize=Enum.AutomaticSize.Y;p.Visible=false
  local l=Instance.new("UIListLayout",p);l.Padding=UDim.new(0,4)
  tabs[n]=b;pages[n]=p
  b.MouseButton1Click:Connect(function()
    for k,pg in pairs(pages) do pg.Visible=(k==n) end
    for k,bb in pairs(tabs) do bb.BackgroundColor3=(k==n) and Color3.fromRGB(32,32,40) or Color3.fromRGB(22,22,26) end
  end)
  return p
end

local function aH(parent,k,o)
  local w=Instance.new("Frame",parent)
  w.Size=UDim2.new(1,0,0,18);w.LayoutOrder=o;w.BackgroundColor3=Color3.fromRGB(16,16,20);w.BorderSizePixel=0
  local p=Instance.new("UIPadding",w)
  p.PaddingLeft=UDim.new(0,6);p.PaddingRight=UDim.new(0,6);p.PaddingTop=UDim.new(0,3);p.PaddingBottom=UDim.new(0,3)
  local t=Instance.new("Frame",w);t.Size=UDim2.new(1,0,1,0);t.BorderSizePixel=0
  Instance.new("UICorner",t).CornerRadius=UDim.new(1,0)
  local g=Instance.new("UIGradient",t);local ks={}
  for i=0,6 do table.insert(ks,ColorSequenceKeypoint.new(i/6,Color3.fromHSV(i/6,1,1))) end
  g.Color=ColorSequence.new(ks)
  local kb=Instance.new("Frame",t)
  kb.Size=UDim2.new(0,10,0,10);kb.AnchorPoint=Vector2.new(0.5,0.5)
  kb.Position=UDim2.new(s[k],0,0.5,0);kb.BackgroundColor3=col(s[k]);kb.BorderSizePixel=0
  Instance.new("UICorner",kb).CornerRadius=UDim.new(1,0)
  local dg=false
  local function up(px)
    local x=math.clamp((px-t.AbsolutePosition.X)/math.max(t.AbsoluteSize.X,1),0,1)
    s[k]=x;kb.Position=UDim2.new(x,0,0.5,0);kb.BackgroundColor3=col(x)
    if k=="uH" then ref() end
    sv()
  end
  t.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then dg=true;up(i.Position.X) end end)
  U.InputChanged:Connect(function(i) if dg and i.UserInputType==Enum.UserInputType.MouseMovement then up(i.Position.X) end end)
  U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then dg=false end end)
end

local function aF(parent,lb,k,paid,o,c,hk)
  local f=Instance.new("Frame",parent)
  f.Size=UDim2.new(1,0,0,c and 42 or 22);f.LayoutOrder=o;f.BackgroundTransparency=1
  local r=Instance.new("Frame",f)
  r.Size=UDim2.new(1,0,0,20);r.BackgroundColor3=Color3.fromRGB(17,17,21);r.BorderSizePixel=0
  local l=reg(Instance.new("TextLabel",r))
  l.Size=UDim2.new(1,-50,1,0);l.Position=UDim2.new(0,8,0,0);l.BackgroundTransparency=1
  l.Text=lb..(paid and " [PAID]" or "");l.TextColor3=col(s.uH);l.Font=Enum.Font.Gotham;l.TextSize=11;l.TextXAlignment=Enum.TextXAlignment.Left
  local b=reg(Instance.new("TextButton",r))
  b.Size=UDim2.new(0,38,0,14);b.Position=UDim2.new(1,-44,0.5,-7)
  b.BackgroundColor3=Color3.fromRGB(26,26,32);b.BorderSizePixel=0
  b.Text=s[k] and "ON" or "OFF";b.TextColor3=col(s.uH);b.Font=Enum.Font.GothamBold;b.TextSize=9
  b.MouseButton1Click:Connect(function()
    if paid and not ok() then return end
    s[k]=not s[k];b.Text=s[k] and "ON" or "OFF";sv()
  end)
  if c then local hb=aH(f,hk,1);hb.Position=UDim2.new(0,0,0,20);hb.Size=UDim2.new(1,0,0,20) end
end

local function aS(parent,lb,k,mn,mx,paid,o)
  local r=Instance.new("Frame",parent)
  r.Size=UDim2.new(1,0,0,26);r.LayoutOrder=o;r.BackgroundColor3=Color3.fromRGB(17,17,21);r.BorderSizePixel=0
  local l=reg(Instance.new("TextLabel",r))
  l.Size=UDim2.new(1,-60,0,14);l.Position=UDim2.new(0,8,0,0);l.BackgroundTransparency=1
  l.Text=lb..(paid and " [PAID]" or "");l.TextColor3=col(s.uH);l.Font=Enum.Font.Gotham;l.TextSize=11;l.TextXAlignment=Enum.TextXAlignment.Left
  local v=reg(Instance.new("TextLabel",r))
  v.Size=UDim2.new(0,32,0,14);v.Position=UDim2.new(1,-38,0,0);v.BackgroundTransparency=1
  v.Text=string.format("%.1f",s[k]);v.TextColor3=col(s.uH);v.Font=Enum.Font.Gotham;v.TextSize=10
  local b=Instance.new("Frame",r)
  b.Size=UDim2.new(1,-16,0,4);b.Position=UDim2.new(0,8,0,16);b.BackgroundColor3=Color3.fromRGB(30,30,36);b.BorderSizePixel=0
  local fl=Instance.new("Frame",b)
  fl.Size=UDim2.new((s[k]-mn)/(mx-mn),0,1,0);fl.BackgroundColor3=col(s.uH);fl.BorderSizePixel=0
  local dg=false
  b.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then dg=true end end)
  b.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then dg=false end end)
  U.InputChanged:Connect(function(i)
    if dg and i.UserInputType==Enum.UserInputType.MouseMovement then
      if paid and not ok() then return end
      local x=math.clamp((i.Position.X-b.AbsolutePosition.X)/b.AbsoluteSize.X,0,1)
      s[k]=mn+(mx-mn)*x;fl.Size=UDim2.new(x,0,1,0);v.Text=string.format("%.1f",s[k]);sv()
    end
  end)
end

mT("Home",1);mT("Visuals",2);mT("Combat",3)

local tb=reg(Instance.new("TextButton",pages.Home))
tb.Size=UDim2.new(1,0,0,26);tb.LayoutOrder=1
tb.BackgroundColor3=Color3.fromRGB(22,22,26);tb.BorderSizePixel=0
tb.Text="START FREE TRIAL (30s)";tb.TextColor3=col(s.uH);tb.Font=Enum.Font.GothamBold;tb.TextSize=11
tb.MouseButton1Click:Connect(function()
  if s.paid then return end
  s.trial=true;s.tL=30;BG.Text="TRIAL";tb.Text="TRIAL ACTIVE"
end)

local kb=Instance.new("TextBox",pages.Home)
kb.Size=UDim2.new(1,-60,0,24);kb.LayoutOrder=2
kb.BackgroundColor3=Color3.fromRGB(22,22,26);kb.BorderSizePixel=0
kb.PlaceholderText="Key (1234)...";kb.Text="";kb.TextColor3=col(s.uH);kb.Font=Enum.Font.Gotham;kb.TextSize=11
local kbt=reg(Instance.new("TextButton",pages.Home))
kbt.Size=UDim2.new(0,56,0,24);kbt.LayoutOrder=2;kbt.Position=UDim2.new(1,-56,0,30)
kbt.BackgroundColor3=Color3.fromRGB(22,22,26);kbt.BorderSizePixel=0
kbt.Text="Unlock";kbt.TextColor3=col(s.uH);kbt.Font=Enum.Font.GothamBold;kbt.TextSize=10
kbt.MouseButton1Click:Connect(function()
  if kb.Text==KEY then s.paid=true;s.trial=false;BG.Text="PAID";kbt.Text="OK";sv() else kbt.Text="BAD" end
end)

aF(pages.Visuals,"ESP Box","box",false,1,true,"bH")
aF(pages.Visuals,"ESP Skeleton","sk",true,2,true,"sH")
aF(pages.Visuals,"ESP Name","nm",true,3,true,"nH")
aF(pages.Visuals,"ESP Health","hp",true,4,true,"hH")
aF(pages.Visuals,"ESP Tracer","tr",true,5,true,"tH")

local AH=Instance.new("Frame",pages.Combat)
AH.Size=UDim2.new(1,0,0,96);AH.LayoutOrder=1;AH.BackgroundColor3=Color3.fromRGB(17,17,21);AH.BorderSizePixel=0
local AL=reg(Instance.new("TextLabel",AH))
AL.Size=UDim2.new(0,110,0,20);AL.Position=UDim2.new(0,8,0,2);AL.BackgroundTransparency=1
AL.Text="Soft Aim [PAID]";AL.TextColor3=col(s.uH);AL.Font=Enum.Font.Gotham;AL.TextSize=11;AL.TextXAlignment=Enum.TextXAlignment.Left
local AB=reg(Instance.new("TextButton",AH))
AB.Size=UDim2.new(0,38,0,14);AB.Position=UDim2.new(1,-44,0,4)
AB.BackgroundColor3=Color3.fromRGB(26,26,32);AB.BorderSizePixel=0
AB.Text=s.soft and "ON" or "OFF";AB.TextColor3=col(s.uH);AB.Font=Enum.Font.GothamBold;AB.TextSize=9
AB.MouseButton1Click:Connect(function() if not ok() then return end s.soft=not s.soft;AB.Text=s.soft and "ON" or "OFF";sv() end)
local BB=reg(Instance.new("TextButton",AH))
BB.Size=UDim2.new(0,108,0,16);BB.Position=UDim2.new(1,-112,0,22)
BB.BackgroundColor3=Color3.fromRGB(26,26,32);BB.BorderSizePixel=0
BB.Text="Bind: "..s.aB;BB.TextColor3=col(s.uH);BB.Font=Enum.Font.GothamBold;BB.TextSize=9
local ls=false
BB.MouseButton1Click:Connect(function() if not ok() then return end ls=true;BB.Text="Press key..." end)
U.InputBegan:Connect(function(i,gp)
  if gp then return end
  if ls and i.UserInputType==Enum.UserInputType.Keyboard then
    s.aB=i.KeyCode.Name;ls=false;BB.Text="Bind: "..s.aB;sv()
  end
  if ok() and i.UserInputType==Enum.UserInputType.Keyboard and i.KeyCode.Name==s.aB then s.aHeld=true end
end)
U.InputEnded:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.Keyboard and i.KeyCode.Name==s.aB then s.aHeld=false end
end)
aS(pages.Combat,"Soft Aim FOV","aF",50,600,true,2)
aS(pages.Combat,"Soft Aim Smooth","aS",0.05,1,true,3)
local shb=aH(AH,"aHue",4);shb.Position=UDim2.new(0,0,0,72);shb.Size=UDim2.new(1,0,0,18)

aF(pages.Combat,"Hitbox Expander","hb",true,4,false,nil)
aF(pages.Combat,"Show Hitbox Circles","hC",true,5,true,"hBH")
aS(pages.Combat,"Hitbox Size","hS",0.5,15,true,6)

local stTab=reg(Instance.new("TextButton",RF))
stTab.Size=UDim2.new(0,110,1,0);stTab.LayoutOrder=4
stTab.BackgroundColor3=Color3.fromRGB(22,22,26);stTab.BorderSizePixel=0
stTab.Text="Settings";stTab.TextColor3=col(s.uH);stTab.Font=Enum.Font.GothamMedium;stTab.TextSize=11
Instance.new("UICorner",stTab).CornerRadius=UDim.new(0,2)
local stPg=Instance.new("ScrollingFrame",BD)
stPg.Size=UDim2.new(1,0,1,0);stPg.BackgroundTransparency=1;stPg.BorderSizePixel=0
stPg.ScrollBarThickness=2;stPg.AutomaticCanvasSize=Enum.AutomaticSize.Y;stPg.Visible=false
Instance.new("UIListLayout",stPg).Padding=UDim.new(0,4)
tabs.Settings=stTab;pages.Settings=stPg
stTab.MouseButton1Click:Connect(function()
  for k,pg in pairs(pages) do pg.Visible=(k=="Settings") end
  for k,bb in pairs(tabs) do bb.BackgroundColor3=(k=="Settings") and Color3.fromRGB(32,32,40) or Color3.fromRGB(22,22,26) end
end)
local UR=Instance.new("Frame",stPg)
UR.Size=UDim2.new(1,0,0,36);UR.LayoutOrder=1;UR.BackgroundColor3=Color3.fromRGB(17,17,21);UR.BorderSizePixel=0
local UL=reg(Instance.new("TextLabel",UR))
UL.Size=UDim2.new(1,-12,0,14);UL.Position=UDim2.new(0,6,0,2);UL.BackgroundTransparency=1
UL.Text="UI Color";UL.TextColor3=col(s.uH);UL.Font=Enum.Font.GothamBold;UL.TextSize=11
local UHB=Instance.new("Frame",UR)
UHB.Size=UDim2.new(1,0,0,18);UHB.Position=UDim2.new(0,0,0,16);UHB.BackgroundColor3=Color3.fromRGB(16,16,20);UHB.BorderSizePixel=0
local up=Instance.new("UIPadding",UHB)
up.PaddingLeft=UDim.new(0,6);up.PaddingRight=UDim.new(0,6);up.PaddingTop=UDim.new(0,3);up.PaddingBottom=UDim.new(0,3)
local ut=Instance.new("Frame",UHB);ut.Size=UDim2.new(1,0,1,0);ut.BorderSizePixel=0
Instance.new("UICorner",ut).CornerRadius=UDim.new(1,0)
local ug=Instance.new("UIGradient",ut);local uks={}
for i=0,6 do table.insert(uks,ColorSequenceKeypoint.new(i/6,Color3.fromHSV(i/6,1,1))) end
ug.Color=ColorSequence.new(uks)
local uk=Instance.new("Frame",ut)
uk.Size=UDim2.new(0,10,0,10);uk.AnchorPoint=Vector2.new(0.5,0.5)
uk.Position=UDim2.new(s.uH,0,0.5,0);uk.BackgroundColor3=col(s.uH);uk.BorderSizePixel=0
Instance.new("UICorner",uk).CornerRadius=UDim.new(1,0)
local ud=false
ut.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then ud=true;local x=math.clamp((i.Position.X-ut.AbsolutePosition.X)/math.max(ut.AbsoluteSize.X,1),0,1);s.uH=x;uk.Position=UDim2.new(x,0,0.5,0);uk.BackgroundColor3=col(x);ref();sv() end end)
U.InputChanged:Connect(function(i) if ud and i.UserInputType==Enum.UserInputType.MouseMovement then local x=math.clamp((i.Position.X-ut.AbsolutePosition.X)/math.max(ut.AbsoluteSize.X,1),0,1);s.uH=x;uk.Position=UDim2.new(x,0,0.5,0);uk.BackgroundColor3=col(x);ref() end end)
U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then ud=false end end)

pages.Home.Visible=true
tabs.Home.BackgroundColor3=Color3.fromRGB(32,32,40)
ref()

local baseSz={}

local function targets()
  local out={}
  for _,m in ipairs(workspace:GetDescendants()) do
    if m:IsA("Model") then
      local hum=m:FindFirstChildOfClass("Humanoid")
      if hum and hum.Health>0 then
        local root=m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
        local head=m:FindFirstChild("Head")
        if root and head then
          local plr=P:GetPlayerFromCharacter(m)
          if plr~=L then table.insert(out,{m=m,hum=hum,root=root,head=head,plr=plr}) end
        end
      end
    end
  end
  return out
end

R.RenderStepped:Connect(function(dt)
  if s.trial then
    s.tL=s.tL-dt
    if s.tL<=0 then s.trial=false;BG.Text=s.paid and "PAID" or "FREE";tb.Text="START FREE TRIAL (30s)" end
  end

  local tg=targets()
  local active={}
  for _,t in ipairs(tg) do
    active[t.m]=true
    if not E[t.m] then
      local bx=Instance.new("Frame",G)
      bx.BackgroundTransparency=1;bx.BorderSizePixel=0;bx.Visible=false;bx.ZIndex=2
      Instance.new("UIStroke",bx).Thickness=1.5
      local nm=reg(Instance.new("TextLabel",G))
      nm.BackgroundTransparency=1;nm.Visible=false;nm.Font=Enum.Font.GothamBold;nm.TextSize=12
      nm.TextStrokeTransparency=0;nm.ZIndex=3
      local hp=Instance.new("Frame",G)
      hp.BackgroundColor3=Color3.fromRGB(30,30,30);hp.BorderSizePixel=0;hp.Visible=false;hp.ZIndex=2
      local hf=Instance.new("Frame",hp)
      hf.BackgroundColor3=Color3.fromRGB(0,255,100);hf.BorderSizePixel=0;hf.Size=UDim2.new(1,0,1,0)
      local tr=Instance.new("Frame",G)
      tr.BorderSizePixel=0;tr.Visible=false;tr.ZIndex=2
      E[t.m]={bx=bx,nm=nm,hp=hp,hf=hf,tr=tr}
    end
    local d=E[t.m]
    local top,o1=K:WorldToViewportPoint(t.head.Position+Vector3.new(0,1,0))
    local bot,o2=K:WorldToViewportPoint(t.root.Position-Vector3.new(0,3,0))
    local vis=o1 and o2 and top.Z>0 and bot.Z>0
    local hh=math.abs(bot.Y-top.Y);local ww=hh*0.55
    d.bx.Visible=vis and s.box
    d.nm.Visible=vis and s.nm and ok()
    d.hp.Visible=vis and s.hp and ok()
    d.tr.Visible=vis and s.tr and ok()
    if vis then
      d.bx.Position=UDim2.new(0,top.X-ww/2,0,top.Y)
      d.bx.Size=UDim2.new(0,ww,0,hh)
      local stt=d.bx:FindFirstChildOfClass("UIStroke")
      if stt then stt.Color=col(s.bH) end
      if d.nm.Visible then
        d.nm.Text=t.plr and t.plr.Name or t.m.Name
        d.nm.TextColor3=col(s.nH)
        d.nm.Position=UDim2.new(0,top.X-60,0,top.Y-16)
        d.nm.Size=UDim2.new(0,120,0,14)
      end
      if d.hp.Visible then
        d.hp.Position=UDim2.new(0,top.X-ww/2-5,0,top.Y)
        d.hp.Size=UDim2.new(0,3,0,hh)
        local r=math.clamp(t.hum.Health/math.max(t.hum.MaxHealth,1),0,1)
        d.hf.Size=UDim2.new(1,0,r,0);d.hf.Position=UDim2.new(0,0,1-r,0)
        d.hf.BackgroundColor3=col(s.hH)
      end
      if d.tr.Visible then
        local org=Vector2.new(K.ViewportSize.X/2,K.ViewportSize.Y)
        local tgt=Vector2.new(top.X,bot.Y)
        local del=tgt-org
        d.tr.AnchorPoint=Vector2.new(0.5,0.5)
        d.tr.Position=UDim2.new(0,(org.X+tgt.X)/2,0,(org.Y+tgt.Y)/2)
        d.tr.Size=UDim2.new(0,del.Magnitude,0,1)
        d.tr.Rotation=math.deg(math.atan2(del.Y,del.X))
        d.tr.BackgroundColor3=col(s.tH)
      end
    end
    if s.hb and ok() then
      for _,pt in ipairs(t.m:GetChildren()) do
        if pt:IsA("BasePart") then
          if not baseSz[pt] then baseSz[pt]=pt.Size end
          pt.Size=baseSz[pt]*s.hS;pt.Transparency=0.75
        end
      end
    else
      for pt,bs in pairs(baseSz) do if pt.Parent then pt.Size=bs;pt.Transparency=0 end end
    end
  end
  for m in pairs(E) do if not active[m] then dl(m) end end

  if s.soft and s.aHeld and ok() then
    local c=L.Character;local my=c and c:FindFirstChild("HumanoidRootPart")
    if my then
      local best,bd=nil,s.aF
      for _,t in ipairs(tg) do
        local sp,on=K:WorldToViewportPoint(t.root.Position)
        if on and sp.Z>0 then
          local cn=Vector2.new(K.ViewportSize.X/2,K.ViewportSize.Y/2)
          local di=(Vector2.new(sp.X,sp.Y)-cn).Magnitude
          local d3=(t.root.Position-my.Position).Magnitude
          if di<=s.aF and d3<bd then best,bd=t.root,d3 end
        end
      end
      if best then
        local want=(best.Position-K.CFrame.Position).Unit
        local nw=K.CFrame.LookVector:Lerp(want,math.clamp(s.aS,0.05,1))
        K.CFrame=CFrame.lookAt(K.CFrame.Position,K.CFrame.Position+nw)
      end
    end
  end
end)

print("Halcyon PBL loaded")
