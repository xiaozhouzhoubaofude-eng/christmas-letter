# 圣诞来信网页

入口文件是 `index.html`。页面静态部分不需要构建；匿名愿望墙使用 Supabase 保存愿望并读取公开愿望。

## 本地预览

在 VS Code 打开项目文件夹，打开 `index.html`，然后用 Live Server 预览；也可以直接用浏览器打开它。

## 发布到 GitHub Pages

1. 登录 GitHub，新建一个仓库，例如 `christmas-letter`。
2. 将本文件夹中的 `index.html`、`wish-config.js` 和 `.nojekyll` 上传到仓库根目录并提交。
3. 打开仓库 **Settings → Pages**。
4. 在 **Build and deployment** 中选择 **Deploy from a branch**；分支选 `main`，目录选 `/(root)`，然后保存。
5. 等待部署完成，GitHub Pages 会显示网站地址。仓库首页文件需要是根目录里的 `index.html`。

以后更新网页文件并推送到 `main`，Pages 会重新发布。

## 配置匿名许愿墙

1. 在 Supabase 创建项目，进入 **SQL Editor**，运行 `wish-schema.sql`。
2. 在 Supabase 项目设置中复制 Project URL 和 **publishable key**（旧项目可能显示为 anon key）。
3. 把这两个值填入 `wish-config.js` 的 `WISH_DB_URL` 和 `WISH_DB_ANON_KEY`。
4. 把 `wish-config.js` 一起提交到 GitHub Pages。前端只使用 publishable/anon key；**不要**使用 `service_role` 或 secret key。

许愿内容不收集姓名，访客可以匿名提交和查看，最近的愿望会在树周围轮流闪烁。所有愿望会保留在 Supabase 表 `christmas_wishes`；管理者可在 Supabase 的 Table Editor 查看和删除内容。数据库策略允许公开读取和新增，禁止网页访客更新或删除。由于内容会公开展示，请勿写入姓名、联系方式或其他个人信息。

GitHub Pages 本身仍是公开网站。数据库公开访问使用行级安全策略限制为读取和新增；不要把密码或服务端密钥放到网页文件中。
