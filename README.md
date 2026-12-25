# hero-ddz-multigame-platform|斗地主·扎金花·棋牌大厅源码平台

**多人在线棋牌大厅：Cocos2d-x Lua 客户端 + Erlang/OTP 多节点服务端 + PHP 运营后台 + MySQL。**

简体中文 | [繁體中文](#繁體中文) | [English](#english)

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


<table>
  <tr>
    <td><img src="docs/Assets/screenshots/1111.png" alt="斗地主大厅" width="380"><br/><sub>游戏大厅（1x / 30x / 300x）</sub></td>
    <td><img src="docs/Assets/screenshots/2323" alt="斗地主选房间" width="380"><br/><sub>房间选择</sub></td>
  </tr>
  <tr>
    <td><img src="docs/Assets/screenshots/3333" alt="斗地主打牌页面" width="380"><br/><sub>斗地主打牌页面</sub></td>
    <td><img src="docs/Assets/screenshots/66666" alt="电玩城捕鱼BOSS实战场景：章鱼厨师BOSS、鲸鲨与黄金鲨" width="380"><br/><sub>BOSS 出场 · 章鱼厨师与鲸鲨鱼潮</sub></td>
  </tr>
  <tr>
    <td><img src="docs/Assets/screenshots/77777" alt="" width="380"><br/><sub></sub></td>
    <td><img src="docs/Assets/screenshots/55555" alt="" width="380"><br/><sub></sub></td>
  </tr>
  <tr>
    <td><img src="docs/Assets/screenshots/44444" alt="" width="380"><br/><sub></sub></td>
    <td><img src="docs/Assets/screenshots/88888.png" alt="" width="380"><br/><sub></sub></td>
  </tr>
  <tr>
    <td><img src="docs/Assets/screenshots/9999.png" alt="" width="380"><br/><sub></sub></td>
    <td><img src="docs/Assets/screenshots/9001.png" alt="" width="380"><br/><sub></sub></td>
  </tr>

</table>


## 联系方式与商业合作

- Telegram：[@alibabama401](https://t.me/alibabama401)
- Email：<ttpoker40@gmail.com>

## 合规

不提供赌博、私服、外挂、破解或平台审核规避服务。商用需自行取得资质并遵守当地法律与平台规则。未成年人请勿使用。

## 搜索关键词

斗地主源码 · 扎金花源码 · 拼三张源码 · 棋牌大厅源码 · 牛牛源码 · 红黑大战源码 · 龙虎斗源码 · 捕鱼源码 · 多人在线棋牌 · Cocos2d-x · Erlang 游戏服务端 · 匹配系统 · 机器人玩家 · 运营后台

---

## 繁體中文

想找鬥地主源碼、扎金花（拼三張）源碼、棋牌大廳源碼？這套平台七款遊戲共用一個大廳、一套帳號、一套運營後台。

含大廳、房間、匹配、機器人、結算、續局、模擬儲值、活動、公告、排行榜、轉盤、金豬。技術棧：Cocos2d-x Lua + Erlang/OTP 多節點 + PHP/Kohana + MySQL。

演示 APK 與測試帳號見 Releases；完整源碼包與商業授權請聯繫 Telegram @fox_lovemyself。演示使用模擬儲值，不涉及真實貨幣。

關鍵詞：鬥地主源碼 · 扎金花源碼 · 棋牌大廳源碼 · 多人在線棋牌 · Erlang 遊戲服務端

---

## English

Looking for Dou Dizhu source, Zha Jin Hua (Pai San Zhang) source, or a full card game lobby source? This platform ships seven games sharing one lobby, one account system and one operations backend.

Includes lobby, rooms, matchmaking, robot players, settlement, continue-game, simulated recharge, activities, notices, rankings, reward wheel and gold-pig rewards. Stack: Cocos2d-x Lua + Erlang/OTP multi-node + PHP/Kohana + MySQL.

Demo APK and test accounts: see [Releases](../../releases). Full source package and commercial license: Telegram @fox_lovemyself. Demo uses simulated recharge only.

Keywords: Dou Dizhu source, Zha Jin Hua source, card game lobby source, multiplayer card game, Erlang game server, matchmaking, robot players, operations backend
