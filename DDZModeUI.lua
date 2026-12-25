-- @Author: ZhuL
-- @Date:   2016-12-13 17:48:14
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2016-12-13 19:09:02

-- 用于癞子模式与经典模式选房间界面

local UIer = require_ex("ui.common.UIer")
local M = class("DDZModeUI", UIer)

local roomTab = {
    Classic = {
        roomLst = {
            101,
            102,
            103,
            104
        },
        path = "subgame/ddz/ddz_mode.csb"
    },
    LaiZi = {
        roomLst = {
            201,
            202,
            203,
            204
        },
        path = "subgame/ddz/ddz_mode_laizi.csb"
    }
}

function M:ctor(modeType)
    UIer.ctor(self)

    self._roomLst = roomTab[modeType].roomLst

    self._path = roomTab[modeType].path

    self._root = cc.CSLoader:createNode(self._path)

end

function M:initWidget()
    local tab = {
        ["golden_mode"] = {key = "golden_mode"},
        ["bnt_back"] = {key = "bnt_back", handle = handler(self, self.onBackClicked)},
        ["golden_mode/bnt_new"] = {key = "bnt_new", handle = handler(self, self.onNewer)},
        ["golden_mode/bnt_ordinary"] = {key = "bnt_ordinary", handle = handler(self, self.onOrdinary)},
        ["golden_mode/bnt_high"] = {key = "bnt_high", handle = handler(self, self.onHigher)},
        ["golden_mode/bnt_top"] = {key = "bnt_top", handle = handler(self, self.onToper)},
        ["golden_mode/btn_quick"] = {key = "btn_quick", handle = handler(self, self.onQuickStart)},
    }
end

return M