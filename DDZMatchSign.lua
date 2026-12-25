-- @Author: ZhuL
-- @Date:   2017-02-25 14:47:46
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2017-04-06 15:23:28

local UIer = require_ex("ui.common.UIer")
local M = class("DDZMatchSign", UIer)


function M:ctor(ctrler, curType)
    UIer.ctor(self)

    self._root = nil

    self._ctrler = ctrler

    self._typeLst = {3 , 6 , 7 , 8}

    self._widget = {}

    self:init()
end

function M:init()
    self:initWidget()
    self:initView()
end

function M:initWidget()
    self._root = createCsbNode("subgame/ddz/DDZMatchView.csb")
    self:addChild(self._root)
    local tab = {
        ["panel/lvContent"] = {key = "lvContent"},
        ["item"] = {key = "item"},
        ["CommonTitle"] = {key = "CommonTitle"},
    }
    bindWidgetList(self._root, tab, self._widget)

    require_ex("ui.common.CommonTitle").new(self, {ruleKey = "BiSai"})
end

function M:initView()
    local widget = self._widget
    widget.lvContent:removeAllItems()
    for __, type in ipairs(self._typeLst) do
        Game.DDZNetCom:req16014(type)
    end
end

function M:initContent(roomLst)
    table.sort(roomLst, function(v1 , v2)
        return v1.roomid < v2.roomid
    end)

    local widget = self._widget
    for __ , val in ipairs(roomLst) do
        if val.is_open == 1 then
            local item = widget.item:clone()
            item = self:initItem(item, val)
            if item then
                widget.lvContent:pushBackCustomItem(item)
            end
        end
    end
end

function M:initItem(item, data)
    local id = data.roomid
    local rewardList = RoomConfig.reward_list(id)

    local enterCondt = RoomConfig.game_condition(id)[1]

    local curType = RoomConfig.type(id)

    local reward = rewardList[1][2][1]

    local nums = Game.DDZPlayDB:getMatchNumList()

    local imgReward = item:getChildByName("imgReward")
    local txtReward = item:getChildByName("txtReward")
    local txtPeopleNum = item:getChildByName("txtPeopleNum")
    local txtStartCondition = item:getChildByName("txtStartCondition")
    local txtStartCondition1 = item:getChildByName("txtStartCondition1")
    local txtSignNum = item:getChildByName("txtSignNum")
    local btn = item:getChildByName("btn")
    local btnEnter = item:getChildByName("btnEnter")
    btnEnter:setVisible(false)
    btn:setZoomScale(0)
    btnEnter:setZoomScale(0)
    txtPeopleNum:setString(nums[id].num)

    local goodsId = reward[1]
    if not Game:funcIsOpen(GAME_OPEN_FUNC_CFG.MATCH_TEL_RCG) then
        if goodsId == 800010001 then
            return nil
        end
    end
    local num = reward[2]
    imgReward:loadTexture(GoodsConfig.chip_icon(goodsId))
    local numStr
    if num == 1 then
        numStr = ""
    else
        numStr = common_util.checkToTenThousand(num)
    end
    txtReward:setString(numStr .. GoodsConfig.name(goodsId))
    txtSignNum:setString(data.num)
    txtStartCondition:setString(RoomConfig.number(id))
    txtStartCondition1:setString(RoomConfig.number(id))

    if curType == 3 then
        txtStartCondition1:setVisible(true)
        txtStartCondition:setVisible(false)
        btnEnter:setVisible(data.is_enroll == 1)
        btn:setVisible(data.is_enroll ~= 1)
    else
        txtStartCondition1:setVisible(false)
        txtStartCondition:setVisible(true)
    end

    if enterCondt then
        btn:getChildByName("txtNum"):handleGoods(enterCondt[1] , enterCondt[2])
        btn:setTitleString("报名")
    else
        btn:getChildByName("txtNum"):setVisible(false)
        btn:getChildByName("txt"):moveVec2(0 , -20)
        btn:setTitleString("免费报名")
    end

    bindClickFunc(btn, handler(self , self.onSignClicked))
    bindClickFunc(btnEnter, handler(self , self.onEnterClicked))
    btn:setXData(id)
    btnEnter:setXData(id)

    item:setOpacity(0)
    local action = cc.FadeIn:create(1.0)
    item:runAction(action)

    return item
end

function M:onEnterClicked(sender , event)
    local id = sender:getXData()
    self._ctrler:backToMatchWait(id)
end

function M:onSignClicked(sender , event)
    local id = sender:getXData()
    self._ctrler:openMatchWait(id)
end

return M