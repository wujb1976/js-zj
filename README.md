# TVBox 自用 JS 接口（GitHub Pages 版）

drpy 规则源 + drpy 运行时打包成 TVBox 单仓接口，托管在 GitHub Pages 上用。

## 结论先说

- ✅ **GitHub Pages 可以用**：`https://用户名.github.io/仓库名/api.json`，js 以 `application/javascript` 返回，drpy 的 ESM 模块能正常加载。
- ❌ **不要用 raw 链接**（`raw.githubusercontent.com/...`）：返回的 Content-Type 是 `text/plain`，`import` 会被拒；国内也经常超时/被墙。
- 相对路径 `./js/xxx.js` 在 Pages 上能正确解析，但这里的 `api.json` 已统一写成**绝对地址**，避免个别客户端拼接相对路径出错。

## 目录

```
tvbox-api-github/
├─ .nojekyll      ← 必须有，否则 Pages 的 Jekyll 会吞掉下划线开头的文件
├─ api.json       ← 接口配置，改里面的「你的用户名」「仓库名」
└─ js/
   ├─ drpymin2.js      drpy 运行时
   ├─ 模板.js          ← 运行时 import 它，中文名不能改（import 路径写死了）
   ├─ cheerio.min.js / crypto-js.js / gbk.js   运行时依赖
   ├─ 360ys.js / a8yy.js / bkts.js / qtfm.js / djyy.js   5 个规则源（已改 ASCII 名）
```

## 发布步骤

1. 在 GitHub 新建**公开**仓库（免费账号的 Pages 只支持公开仓库），例如 `tvbox`。
2. 把本目录内容推到仓库根目录：

```
cd tvbox-api-github
git init
git add .
git commit -m "tvbox api"
git branch -M main
git remote add origin https://github.com/用户名/tvbox.git
git push -u origin main
```

3. 仓库 → Settings → Pages → Source 选 `Deploy from a branch`，Branch 选 `main` / `(root)`，保存。
4. 等 1~2 分钟，访问 `https://用户名.github.io/tvbox/api.json` 能看到 JSON 就成功了。
5. 把 `api.json` 里的 `你的用户名` 和 `仓库名` 全部替换成实际值（可用本目录的 `设置地址.ps1` 一键改）。
6. TVBox/影视仓 → 配置地址填 `https://用户名.github.io/tvbox/api.json`。

## 国内访问慢怎么办

`*.github.io` 在国内不稳定，按需换镜像，效果从好到一般：

| 方式 | 地址写法 | 备注 |
|---|---|---|
| jsDelivr（推荐） | `https://cdn.jsdelivr.net/gh/用户名/仓库名@main/api.json` | 自动带正确 MIME，国内速度较好；缓存久，改配置后可加 `@版本号` 或等缓存刷新 |
| Cloudflare Pages | `https://仓库名.pages.dev/api.json` | 支持私有仓库、自定义域名，速度看线路 |
| GitHub Pages + 代理前缀 | `https://gh-proxy.com/https://用户名.github.io/...` | 应急用，公共代理稳定性不保证 |

用 jsDelivr 时 `api.json` 里的 js 绝对地址也要一起换成 `https://cdn.jsdelivr.net/gh/用户名/仓库名@main/js/...`。

## 注意

- 客户端需支持 JS 爬虫（新版影视仓、OK影视、猫影视），原版只认 jar 的 TVBox 加载不出源。
- 仓库是公开的，规则原文（含各站抓取逻辑）别人也能看到；介意就改用 Cloudflare Pages + 私有仓库。
- 公开的爬虫规则仓库偶尔会因版权投诉被处理，重要的话自己在本地留一份（`tvbox-api` 那套局域网版就是备份）。
