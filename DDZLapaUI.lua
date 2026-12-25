--[[
癞子牌拉霸
@params:
    params :    参数列表  number/table/nil
                number -- 癞子牌数字（1--13）
                table -- {num=number, duration=number}
    callback :  结束回调（参数回传获奖 Item）
]]
local UIer = require_ex("ui.common.UIer")
local DDZLapaUI = class("DDZLapaUI", UIer)

function DDZLapaUI:ctor(_, params, callback)
    UIer.ctor(self)
    self._callback = callback
    self:init(params)
end

function DDZLapaUI:init(params)
    self._BindWidget = {
        -- ["panel_touch"] = {handle = handler(self, self.onClose)},
        ["panel_container"] = {},
        ["panel_container/lv_item"] = {key = "lv_item"},
        ["template_poke"] = {}
    }

    self._widgets = {}
    self._stopCardNum = math.random(1, 13)
    self._stopIdx = 0
    self._duration = 3
    self._touch = false

    if type(params) == "number" then
        self._stopCardNum = params
        
    elseif type(params) == "table" then
        self._stopCardNum = params.num or self._stopCardNum
        self._duration = params.duration or self._duration
        self._touch = params.touch or false
    end

    self:initViews()
    self:setSwallowsTouches(true)
end

function DDZLapaUI:initViews()
    local uiNode = createCsbNode("subgame/ddz/ddz_lapa.csb")
    self:addChild(uiNode, 1)

    bindWidgetList(uiNode, self._BindWidget, self._widgets)

    self:initLapaList()

    local args = {
        duration = self._duration,
        from = 12,
        to = self._stopIdx,
    }
    self._widgets.lv_item:setTouchEnabled(false)
    self:createEffect("LapaList", self._widgets.lv_item, args, handler(self, self.onDrawFinish)):run()
end

function DDZLapaUI:initLapaList()
    local imgPath, imgStr = "gameres/general/poke/"
    local list = common_util.shuffle(13)
    for idx, i in ipairs(list) do
        local poke = self._widgets.template_poke:clone()
        local imgNum = poke:getChildByName("card_num")
        imgStr = imgPath.."r"..i..".png"
        fitIconSize(imgNum, imgStr)
        poke.num = i
        self._widgets.lv_item:pushBackCustomItem(poke)
        if i == self._stopCardNum then
            self._stopIdx = idx - 1
        end
    end
    self._widgets.lv_item:jumpToBottom()
end

function DDZLapaUI:onDrawFinish(rewardItem)
    if self._callback then
        self._callback(rewardItem)
    end
    self:destroy()
end

function DDZLapaUI:onClose()
    if not self._touch then
        return
    end
    if self._widgets.lv_item then
        local rewardItem = self._widgets.lv_item:getItem(self._stopIdx)
        self:onDrawFinish(rewardItem)
    end
end

return DDZLapaUI
