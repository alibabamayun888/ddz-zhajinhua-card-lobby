local UIer = require_ex("ui.common.UIer")
local M = class("DDZFastUI", UIer)

function M:init()
    self:initViews()
end

function M:ctor()
    UIer.ctor(self)

    self:init()
end

function M:enterGameWithRoomId(id)
    Game.DDZPlayDB:setRoomType(DDZRoomType.WITHOUT_WASH)
    Game.DDZPlayCom:enterRoom(id)
end

function M:onBtnNew()
    Game.DDZPlayCom:onEnterSelectRoom(DDZRoomType.WITHOUT_WASH, 1101)
end

function M:onBtnOrdinary()
    Game.DDZPlayCom:onEnterSelectRoom(DDZRoomType.WITHOUT_WASH, 1102)
end

function M:onBtnHigh()
    Game.DDZPlayCom:onEnterSelectRoom(DDZRoomType.WITHOUT_WASH, 1103)
end

function M:onBtnTop()
    Game.DDZPlayCom:onEnterSelectRoom(DDZRoomType.WITHOUT_WASH, 1104)
end

function M:createSpine()
    local widget = self._widget
    local path = "gameres/general/effect/xzdt/ksks/zjm_ksks"
    local actor = require_ex("ui.common.Actor"):new(path)
    widget.pointAnim:addChild(actor)
    actor:changeAnimation(1, true)
end

function M:onQuickStart()
    Game.recommendCom:onRoomFastStart(DDZRoomType.WITHOUT_WASH)
end

function M:initViews()
    local uiNode = createCsbNode("subgame/ddz/ddz_mode_laizi.csb")
    self:addChild(uiNode, 1)

    self._BindWidget = {
        ["golden_mode"] = {key="golden_mode"},
        ["golden_mode/panTop"] = {key="panTop"},
        ["golden_mode/panTop/panCoin"] = {key="panCoin",handle=function()
            Game.rechargeCom:openRechargeView("Coin")
        end},
        ["golden_mode/panTop/panHead"] = {key="panHead",handle=function()
            Game.shopCom:openPerInforUI()
        end},
        ["golden_mode/btn_new"] = {key="btn_new", handle=handler(self, self.onBtnNew)},
        ["golden_mode/btn_ordinary"] = {key="btn_ordinary", handle=handler(self, self.onBtnOrdinary)},
        ["golden_mode/btn_high"] = {key="btn_high",handle = handler(self, self.onBtnHigh)},
        ["golden_mode/btn_top"] = {key="btn_top",handle = handler(self, self.onBtnTop)},
        ["btn_quick"] = {key="btn_quick", handle=handler(self, self.onQuickStart)},
        ["btn_quick/pointAnim"] = {key="pointAnim"},
    }
    self._widget = {}
    bindWidgetList(uiNode, self._BindWidget, self._widget)
    local roleInfo = require_ex("ui.common.RoleInfo").new(self)
    uiNode:addChild(roleInfo)
    self:initText()
    self:createSpine()

    self._widget.btn_quick:setVisible(false)
end

function M:initText()
    local widget = self._widget

    local btnTab = {
        {widget.btn_new, 1101},
        {widget.btn_ordinary, 1102},
        {widget.btn_high, 1103},
        {widget.btn_top, 1104},
    }

    local coin = Game.DDZPlayDB:getPlayerCoin()
    for __, val in ipairs(btnTab) do
        local btn = val[1]
        local roomId = val[2]
        local enterCoin = checknumber(Game.DDZPlayDB:getDDZLimitMin(roomId))
        local maxCoin = checknumber(Game.DDZPlayDB:getDDZLimitMax(roomId))
        local showText = string.format("%s-%s", common_util.getShortString(enterCoin, nil, 0), common_util.getShortString(maxCoin, nil, 0))
        if maxCoin == 0 then
            showText = string.format("%s-%s", common_util.getShortString(enterCoin, nil, 0), "无上限")
        end

        btn:getChildByName("txt_ante"):setString(RoomConfig.antes(roomId))
        btn:getChildByName("txt_limit"):setString(showText)
        local taskAwardId = RoomConfig.taskawardid(roomId)
        local award_list = Game.misnCom:getTaskRewardList(taskAwardId)
        local reward = award_list[1] or {}
        local goodsId = reward[1]
        local goodsNum = reward[2]
        local needTimes = TaskAwardConfig.need_times(taskAwardId)
        btn:getChildByName("txt_desc"):setString(string.format("连玩%d局送%d张红包",needTimes,goodsNum))
        local img_reward = btn:getChildByName("img_reward")
        local str = GoodsConfig.icon(goodsId)
        img_reward:loadTexture(str)

        local onlineCount = Game.onlineDB:getOnlineCount(502, roomId % 100)
        btn:getChildByName("txt_player"):setString(onlineCount)
    end
end

return M
