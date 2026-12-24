# 圣诞来信网页

这是一个纯静态单页项目，入口文件是 `index.html`，不需要安装依赖或运行构建命令。

## 本地预览

在 VS Code 打开项目文件夹，打开 `index.html`，然后用 Live Server 预览；也可以直接用浏览器打开它。

## 发布到 GitHub Pages

1. 登录 GitHub，新建一个仓库，例如 `christmas-letter`。
2. 将本文件夹中的 `index.html` 和 `.nojekyll` 上传到仓库根目录并提交。
3. 打开仓库 **Settings → Pages**。
4. 在 **Build and deployment** 中选择 **Deploy from a branch**；分支选 `main`，目录选 `/(root)`，然后保存。
5. 等待部署完成，GitHub Pages 会显示网站地址。仓库首页文件需要是根目录里的 `index.html`。

以后更新 `index.html` 并推送到 `main`，Pages 会重新发布。

**发布前检查：** GitHub Pages 是公开网站；如果仓库公开，网页内容也会公开。这个网页目前没有后端或密钥，不要把密码、令牌等私密信息写进 HTML。
