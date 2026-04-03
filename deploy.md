# Flutter Web 项目部署指南

## 方案一：Firebase Hosting（推荐）

### 1. 安装 Firebase CLI
```bash
npm install -g firebase-tools
```

### 2. 登录 Firebase
```bash
firebase login
```

### 3. 初始化 Firebase 项目
```bash
firebase init hosting
```
按照提示选择：
- 选择你的 Firebase 项目（或创建新项目）
- 设置 public directory 为 `build/web`
- 选择单页应用（SPA）模式

### 4. 构建项目
```bash
flutter build web --release
```

### 5. 部署到 Firebase
```bash
firebase deploy
```

部署成功后，会显示访问链接，例如：`https://your-project.web.app`

---

## 方案二：GitHub Pages

### 1. 创建 GitHub 仓库
在 GitHub 上创建一个新仓库，并将代码推送到仓库。

### 2. 修改 `pubspec.yaml`
添加以下配置：
```yaml
flutter:
  assets:
    - assets/images/
```

### 3. 构建项目
```bash
flutter build web --release --base-href /your-repo-name/
```

### 4. 部署到 GitHub Pages
将 `build/web` 目录的内容推送到 `gh-pages` 分支，或使用 GitHub Actions 自动部署。

---

## 方案三：Vercel

### 1. 安装 Vercel CLI
```bash
npm install -g vercel
```

### 2. 登录 Vercel
```bash
vercel login
```

### 3. 部署项目
```bash
vercel
```

按照提示完成配置，Vercel 会自动构建和部署项目。

---

## 方案四：Netlify

### 1. 安装 Netlify CLI
```bash
npm install -g netlify-cli
```

### 2. 登录 Netlify
```bash
netlify login
```

### 3. 初始化项目
```bash
netlify init
```

### 4. 构建并部署
```bash
flutter build web --release
netlify deploy --prod --dir=build/web
```

---

## 重要注意事项

### 1. 微信/QQ登录在Web平台的限制
由于微信和QQ SDK主要针对移动平台，在Web浏览器中无法正常使用。建议：
- 在Web版本中使用邮箱/手机号登录
- 为移动平台单独构建应用

### 2. 环境变量配置
生产环境需要配置正确的：
- Firebase API密钥
- 微信/QQ AppID（仅移动端）
- 后端API地址

### 3. 构建优化
```bash
# 发布构建（优化性能）
flutter build web --release

# 使用 canvaskit 渲染器（更好的性能）
flutter build web --release --web-renderer canvaskit

# 使用 html 渲染器（更小的包体积）
flutter build web --release --web-renderer html
```

### 4. 自定义域名
所有平台都支持自定义域名，可以在各自的管理后台配置。

---

## 快速部署脚本

创建了 `deploy.sh` 脚本，可以一键部署到 Firebase：

```bash
# Windows PowerShell
.\deploy.ps1

# Mac/Linux
./deploy.sh
```

脚本会自动：
1. 检查 Firebase CLI 是否安装
2. 构建 Flutter Web 项目
3. 部署到 Firebase Hosting
4. 显示访问链接
