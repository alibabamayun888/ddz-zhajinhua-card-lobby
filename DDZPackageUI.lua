
local UIer = require_ex("ui.common.UIer")
local _class = class("DDZPackageUI", UIer)

function _class:ctor()
    UIer.ctor(self)

    self:bindWidgets()
    self:showView()
end

function _class:isDark()
    return true
end

function _class:bindWidgets()
    self.m_root = self:loadCsbNode("res/subgame/ddz/ddz_package.csb")
    self.item = self.m_root:getChildByName("item")

    bindClickFunc(self.btn, function() self:onBuy() end)
end

function _class:showView()
    self.btn:setVisible(true)
    -- local size = self.item:getContentSize()
    -- local res = "res/subgame/ddz/effect/paijulibao/pj_lb"
    -- local actor = require_ex("ui.common.Actor"):new(res)
    -- actor:changeAnimation("1", true)
    -- actor:setPosition(cc.p(size.width/2, size.height/2))
    -- self.item:addChild(actor)

    bindClickFunc(self.item, function() self:onBuy() end)
end

function _class:onBuy()
	local roomID = Game.DDZPlayDB:getRoomId()
	if RoomConfig[roomID] and RoomConfig.gift_id(roomID) > 0 then
		Game.rechargeCom:showRechargeDialog(RoomConfig.gift_id(roomID))
	else
		Game.rechargeCom:showRechargeDialog(1)
	end
end

function _class:addToScene(zOrder)
    zOrder = zOrder or UIZorder.PopWin
    UIer.addToScene(self, zOrder)
end

return _class
