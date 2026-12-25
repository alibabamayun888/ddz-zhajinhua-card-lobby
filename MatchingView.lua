-- @Author: ZhuL
-- @Date:   2017-03-28 17:08:03
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2017-04-17 10:38:17

local SpineHL = {path="gameres/general/effect/paiweisai/pipei/ddz_bsc_pp", ani="1", isLoop=true , x = 35 , y = 35}

local UIer = require_ex("ui.common.UIer")
local M = class("MatchingView", UIer)

function M:ctor(ctrler, preView)
    UIer.ctor(self)

    self._ctrler = ctrler

    self._root = nil

    self._widget = {}

    self:init()
end

function M:initWidget()
    self._root = createCsbNode("subgame/ddz/MatchingView.csb")
    self:addChild(self._root)
    local tab = {
        ["panel"] = {key = "panel"},
        ["panel/lv"] = {key = "lv"},
        ["panel/txt1"] = {key = "txt1"},
        ["panel/txt2"] = {key = "txt2"},
        ["panel/btnClose"] = {key = "btnClose" , handle = handler(self , self.onClose)},

        ["item"] = {key = "item"},
    }
    bindWidgetList(self._root , tab , self._widget)
    -- dump(self._widget)
end

function M:initView()
    local widget = self._widget
    widget.lv:removeAllItems()
    local item = widget.item
    for i = 1 , 3 do
        item = self:initItem(widget.item:clone())
        widget.lv:pushBackCustomItem(item)
    end

end

function M:initItem(item)
    local cell = item:getChildByName("cell")
    local cbEnter = item:getChildByName("panel"):getChildByName("cb")
    bindClickFunc(cbEnter , function()

    end)

    cbEnter:addSelectedAnim(SpineHL)

    local function initCell(cell)

    end

    for i = 1 , 3 do
        if i ~= 1 then
            cell = cell:clone()
            item:addChild(cell)
            cell:moveVec2(80 , 0)
        end
        initCell(cell)
    end
    return item
end

function M:addToScene(zOrder)
    zOrder = zOrder or UIZorder.Dialog
    return UIer.addToScene(self , zOrder)
end

function M:init()
    self:initWidget()
    self:initView()
end

function M:closeView()
    self:onClose()
end

return M