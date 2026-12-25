# 搜索引擎收录与排名设置

## 0. README 多语言文件

仓库根目录包含：

- `README.md`：简体中文主 README；
- `README.zh-TW.md`：繁體中文 README；
- `README.en.md`：English README。

三个 README 顶部和底部都有互相切换链接。上传时三个文件都要保留，避免语言链接 404。

## 1. 启用 GitHub Pages

在仓库 `alibabamayun888/ddz-zhajinhua-card-lobby`：

1. 打开 **Settings → Pages**；
2. **Build and deployment → Source** 选择 **Deploy from a branch**；
3. Branch 选择 `main`，目录选择 `/docs`；
4. 保存。等待 1～3 分钟。

上线地址：

```text
https://alibabamayun888.github.io/ddz-zhajinhua-card-lobby/
```

如果仓库使用其他 Pages 地址，需要同步修改：

- `docs/index.html`、`docs/zh-TW.html`、`docs/en.html` 的 canonical、hreflang、og:url、og:image；
- `docs/sitemap.xml`；
- `docs/robots.txt`；
- `docs/INDEXING.md`。

## 2. Google 收录

1. 打开 [Google Search Console](https://search.google.com/search-console/)；
2. 添加资源，推荐使用 **网址前缀**：
   `https://alibabamayun888.github.io/ddz-zhajinhua-card-lobby/`
3. 按提示验证（DNS TXT、HTML 文件或 meta 标签任选其一）；
4. 提交 `sitemap.xml`；
5. 使用 **网址检查** 对首页、`zh-TW.html`、`en.html` 分别点击“请求编入索引”；
6. 等待抓取。Google 收录通常需要几天到数周，不是提交后立即出现。

## 3. Edge / Bing 收录

Microsoft Edge 使用 **Bing 索引**，不是单独的 Edge 搜索索引。

1. 打开 [Bing Webmaster Tools](https://www.bing.com/webmasters/)；
2. 添加站点 `https://alibabamayun888.github.io/ddz-zhajinhua-card-lobby/`；
3. 完成验证；
4. 提交 `sitemap.xml`；
5. 可使用 **URL Submission / IndexNow** 提交首页和两个语言页。

## 4. 提高搜索和排名

技术层面已包含：

- 三种语言的独立 URL 和 hreflang；
- 标题、描述、关键词、canonical；
- Open Graph / Twitter 卡片；
- JSON-LD（WebSite、SoftwareApplication、FAQPage）；
- robots.txt 和 sitemap.xml；
- 语义化标题、功能说明、FAQ 和内部链接；
- 移动端响应式布局；
- 图片 `alt` 和懒加载。

排名还取决于：

- 内容是否持续更新；
- 是否有其他网站自然引用；
- 品牌词和长尾词搜索表现；
- 用户停留、点击和页面速度；
- 站点是否长期可访问。

## 5. 建议的仓库信息

**Description**

```text
斗地主、扎金花、棋牌大厅源码平台：Cocos2d-x Lua + Erlang/OTP + PHP + MySQL。7 款游戏、匹配、机器人、运营后台。支持简体中文、繁體中文、English 在线展示与商业授权。
```

**Topics**

```text
doudizhu
zhajinhua
card-game
multiplayer-game
cocos2dx
lua
erlang
game-server
php
mysql
game-development
game-source
```

## 6. 发布前检查

- [ ] `docs/index.html`、`zh-TW.html`、`en.html` 能正常打开；
- [ ] 三种语言互相切换正常；
- [ ] `sitemap.xml` 与站点地址一致；
- [ ] `robots.txt` 可访问；
- [ ] 图片没有 404；
- [ ] GitHub Pages 已启用；
- [ ] Google Search Console、Bing Webmaster Tools 已提交；
- [ ] 没有把后台密码、服务器 IP、数据库账号写入页面。

## 7. 重要说明

- 提交 sitemap 不等于一定收录；搜索引擎会自行判断质量。
- Google 和 Bing 的索引是独立的；Edge 使用 Bing 索引。
- 站点没有真实外链和新内容时，新站排名可能需要较长时间。
- 不要把“保证收录”“保证排名第一”写入宣传文案。
