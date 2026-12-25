local UIer = require_ex("ui.common.UIer")
local M = class("DDZJackpotResultUI",UIer)

function M:ctor(data)
	self.data = data
	self:init()
end

function M:init()
	self:bindWidget()
	self:initView()
end

function M:bindWidget()
	local root = createCsbNode("subgame/ddz/ddz_match_result.csb")
	self:addChild(root)
	local bindList = {
		["panel/pan_award"] = {key = "pan_award"},
		["panel/pan1"] = {key = "pan1"},
		["panel/pan2"]	= {key = "pan2"},
		["panel/btn_get"] = {key = "btn_get"},
		["panel/btn_close"] = {handle=handler(self,self.onClose)},
	}
	self.widgets = {}
	bindWidgetList(root,bindList,self.widgets)
end

function M:initView()
	local data = self.data
	local pan1 = self.widgets.pan1
	local pan2 = self.widgets.pan2
	local pan_award = self.widgets.pan_award
	local btn_get = self.widgets.btn_get
	local reward_list = data.reward_list[1]
	local jackpotInfo = Game.redJackpotDB:getJackpotInfo()
	local period = Game.redJackpotDB:getJackpotPeriod()
	if reward_list then --有奖励
		pan1:setVisible(true)
		pan2:setVisible(false)
		pan_award:setVisible(true)
		pan1:getChildByName("txt_ranking"):setString(string.format("第%d名",data.rank))
		pan1:getChildByName("txt_1_1"):setString(period)
		local goodsId = reward_list.gtid
		local goodsNum = reward_list.num
		local goodsIcon = GoodsConfig.icon(goodsId)
		pan_award:getChildByName("img_award"):loadTexture(goodsIcon)
		local txt = pan_award:getChildByName("txt")
		local name = GoodsConfig.name(goodsId)
		if IS_IOS_TS then
			txt:setString(string.format("%s%s",goodsNum,name))
		else
			if goodsId == 100010002 then --红包
				local value = goodsNum/100
				txt:setString(string.format("%.2f元%s",value,name))
			else
				txt:setString(string.format("%s%s",goodsNum,name))
			end
		end
		--展示领取的物品
		bindClickFunc(btn_get,function()
			local tb = {}
			tb[1] = goodsId
			tb[2] = goodsNum
			common_util.showGotGoods({tb})
			if self and self.destroy then
				self:destroy()
			end
		end)
		btn_get:getChildByName("txt"):setString("确认领取")
	else
		pan1:setVisible(false)
		pan_award:setVisible(false)
		pan2:setVisible(true)
		bindClickFunc(btn_get,handler(self,self.onClose))
		btn_get:getChildByName("txt"):setString("确认")
		pan2:getChildByName("txt_ranking"):setString(string.format("第%d名",data.rank))
		pan2:getChildByName("txt_1_1"):setString(period)
	end
end

return M