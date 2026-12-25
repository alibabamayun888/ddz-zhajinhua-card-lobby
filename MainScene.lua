
local MainScene = class("MainScene", cc.load("mvc").ViewBase)

function MainScene:onCreate()
    self.m_play_ui = require_ex("games.ddz.views.DDZPlayUI"):new()
    self:addChild(self.m_play_ui)

    Game.DDZPlayCom:setPlayUi(self.m_play_ui)

    maskScene(self)

    Game.chatCom:clearDisplay()
end

function MainScene:exitScene()
end

function MainScene:getPlayUI()
	return self.m_play_ui
end

function MainScene:toString()
    Log(LOG.TAG.DDZ, LOG.LV.INFO, "DDZ Main scene")
end

return MainScene
