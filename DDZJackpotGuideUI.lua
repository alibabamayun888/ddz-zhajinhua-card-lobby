local UIer = require_ex("ui.common.UIer")
local M = class("DDZJackpotGuideUI",UIer)

local scaleConst = 1.5

function M:ctor()
	self:init()
	self:setDark(false)
	self:setModal(true)
	self:registerScriptHandler(function (event)
        if event == "enter" then
            self:onEnter()
        elseif event == "exit" then
            self:onExit()
        end
    end)
end

function M:init()
	--self.step = 1			--初始步骤为1
	self:bindWidget()
	self:initView()
end

function M:onEnter()
	Game.redJackpotDB:setJackpotGuide(true)
end

function M:onExit()
	Game.redJackpotDB:setJackpotGuide(false)
end

function M:bindWidget()
	local root = createCsbNode("subgame/ddz/JackpotGuide.csb")
	self:addChild(root)
	local bindList = {
		["pan_step_1"] = {tag=1,key="pan_step_1",handle = handler(self,self.onNextStep)},
		["pan_step_2"] = {tag=2,key="pan_step_2",handle = handler(self,self.onNextStep)},
		["pan_step_3"] = {tag=3,key="pan_step_3",handle = handler(self,self.onNextStep)},
		["pan_step_4"] = {tag=4,key="pan_step_4",handle = handler(self,self.onNextStep)},
		["pan_step_5"] = {tag=5,key="pan_step_5",handle = handler(self,self.onNextStep)},
		["pan_step_6"] = {tag=6,key="pan_step_6",handle = handler(self,self.onNextStep)},
	}
	self.widgets = {}
	bindWidgetList(root,bindList,self.widgets)
	self._root = root
end

function M:initView()
	for i=1,6 do
		self.widgets[("pan_step_"..i)]:setVisible(false)
	end
	self.widgets.pan_step_1:setVisible(true)
end

function M:setOneNodeVisible(node,showFingerAni)
	for i=1,6 do
		self.widgets[("pan_step_"..i)]:setVisible(false)
	end
	node:setVisible(true)
	if self._anim then
        self._anim:removeFromParent()
        self._anim = nil
    end
	if showFingerAni then
		local node_center = node:getChildByName("node_center")
		self:addFingerAni(node_center)
	end
end

--下一步
function M:onNextStep(sender)
	local tag = sender:getTag()
	if tag == 1 then
		self:setOneNodeVisible(self.widgets.pan_step_2,true)
	elseif tag == 2 then
		self:setOneNodeVisible(self.widgets.pan_step_3,true)
	elseif tag == 3 then
		self:setOneNodeVisible(self.widgets.pan_step_4,true)
	elseif tag == 4 then
		self:setOneNodeVisible(self.widgets.pan_step_5,true)
	elseif tag == 5 then
		self:setOneNodeVisible(self.widgets.pan_step_6)
		if Game.DDZPlayCom then
			local playUi = Game.DDZPlayCom:getPlayUi()
			if playUi then
				playUi:showNewbieLimit()
			end
		end
	elseif tag == 6 then
		if Game.DDZPlayCom then
			local playUi = Game.DDZPlayCom:getPlayUi()
			if playUi then
				playUi:onBeginClicked()
			end
		end
		self:destroy()
	end
end

function M:addFingerAni(node)
	local res = "gameres/general/effect/xinshouyingdao/shouzhi/doudizhu_xinshouyindao_shouzhi"
    if self._anim then
        self._anim:removeFromParent()
        self._anim = nil
    end
    local Actor = require_ex("ui.common.Actor")
    self._anim = Actor:new(res, {ani="animation"})
    self._root:addChild(self._anim , 50)
    local x,y = node:getPosition()
    self._anim:setPosition(cc.p(x+10,y+10))
    self._anim:setRotation(-10)
    self._anim:changeAnimation("shouzhi", true)
end

return M