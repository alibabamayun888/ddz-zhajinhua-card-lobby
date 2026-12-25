# 英雄斗地主 hero-ddz-multigame-platform｜斗地主·扎金花·棋牌大厅源码平台

**多人在线棋牌大厅：Cocos2d-x Lua 客户端 + Erlang/OTP 多节点服务端 + PHP 运营后台 + MySQL。**

[简体中文](README.md) | [繁體中文](README.zh-TW.md) | [English](README.en.md)

**在线展示 / Live site：** [简体中文](https://alibabamayun888.github.io/ddz-zhajinhua-card-lobby/) · [繁體中文](https://alibabamayun888.github.io/ddz-zhajinhua-card-lobby/zh-TW.html) · [English](https://alibabamayun888.github.io/ddz-zhajinhua-card-lobby/en.html)

---

## 你想找的是不是这些

- 斗地主源码，能跑完整对局、结算、续局
- 扎金花（拼三张）源码，带房间、匹配、机器人
- 棋牌大厅源码，多游戏共用账号和后台
- 牛牛、红黑大战、龙虎斗、捕鱼，一套大厅全带
- 运营后台，能看实时数据、玩家、充值、活动
- 部署文档 + 演示 APK，不是只有几张截图

## 七款游戏

斗地主 · 扎金花（拼三张）· 拼十 · 百人牛牛 · 千炮捕鱼 · 龙虎斗 · 红黑大战

## 大厅里有什么

账号登录 → 大厅选游戏 → 房间/匹配 → 机器人补位 → 对局 → 结算 → 续局/离开 → 模拟充值 → 活动/公告/排行榜/转盘/金猪。

运营后台：服务器配置、实时在线、玩家查询、充值记录、活动公告、菜单权限。

## 技术底座

| 层 | 技术 |
|---|---|
| 客户端 | Cocos2d-x 3.12 + Lua，Android |
| 服务端 | Erlang/OTP 18.3，center / gateway / game / AI 四节点 |
| 协议 | 自定义 TCP 二进制协议，带版本 |
| 数据库 | MySQL 5.7 |
| 后台 | PHP + Kohana + Apache |

## 为什么不是 Demo

- 玩家进程隔离：充值和房间操作失败不拖垮整个玩家进程
- 协议兼容：旧客户端遇到新字段有保护分支
- 断线重连：房间状态快照，重连可恢复
- 后台能用：实时统计、玩家管理、活动配置不是摆设

## 界面预览

<table>
  <tr>
    <td><img src="docs/assets/Screenshots/1111.png" alt="英雄斗地主大厅"><br/></td>
    <td><img src="docs/assets/Screenshots/2323.png" alt="斗地主牌局"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/3333.png" alt="棋牌小游戏大厅"><br/></td>
    <td><img src="docs/assets/Screenshots/66666.png" alt="游戏界面"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/77777.png" alt="活动界面"><br/></td>
    <td><img src="docs/assets/Screenshots/55555.png" alt="游戏大厅"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/444444.png" alt="结算与活动"><br/></td>
    <td><img src="docs/assets/Screenshots/88888.png" alt="游戏界面"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/9999.png" alt="游戏桌面"><br/></td>
    <td><img src="docs/assets/Screenshots/9001.png" alt="游戏画面"><br/></td>
  </tr>
</table>

## 演示、源码与商业合作

- Releases / 演示 APK：<https://github.com/alibabamayun888/ddz-zhajinhua-card-lobby/releases>
- 公开仓库是项目展示页；完整客户端、服务端、运营后台、数据库和部署文档按商业授权方式交付。
- 支持品牌替换、界面调整、玩法定制、后台扩展和部署协助。
- Telegram：[@alibabama401](https://t.me/alibabama401)
- Email：<ttpoker40@gmail.com>

## 合规

不提供赌博、私服、外挂、破解或平台审核规避服务。商用需自行取得资质并遵守当地法律与平台规则。演示环境使用模拟充值，不涉及真实货币。未成年人请勿使用。

## 搜索关键词

斗地主源码 · 扎金花源码 · 拼三张源码 · 棋牌大厅源码 · 牛牛源码 · 红黑大战源码 · 龙虎斗源码 · 捕鱼源码 · 多人在线棋牌 · Cocos2d-x · Erlang 游戏服务端 · 匹配系统 · 机器人玩家 · 运营后台

---

## 其他语言 / Other languages

- [繁體中文 README](README.zh-TW.md)
- [English README](README.en.md)
