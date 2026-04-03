# Flutter Web Firebase Hosting 部署脚本

Write-Host "🚀 开始部署 Flutter Web 项目到 Firebase Hosting..." -ForegroundColor Green

# 检查 Firebase CLI 是否安装
Write-Host "📦 检查 Firebase CLI..." -ForegroundColor Yellow
$firebaseExists = Get-Command firebase -ErrorAction SilentlyContinue

if (-not $firebaseExists) {
    Write-Host "❌ Firebase CLI 未安装，正在安装..." -ForegroundColor Red
    npm install -g firebase-tools
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Firebase CLI 安装失败，请手动安装: npm install -g firebase-tools" -ForegroundColor Red
        exit 1
    }
}

Write-Host "✅ Firebase CLI 已安装" -ForegroundColor Green

# 检查用户是否登录 Firebase
Write-Host "🔐 检查 Firebase 登录状态..." -ForegroundColor Yellow
firebase login:list 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "🔐 请先登录 Firebase..." -ForegroundColor Yellow
    firebase login
}

# 检查 firebase.json 是否存在
if (-not (Test-Path "firebase.json")) {
    Write-Host "📝 初始化 Firebase 项目..." -ForegroundColor Yellow
    firebase init hosting
}

# 构建 Flutter Web 项目
Write-Host "🔨 构建 Flutter Web 项目..." -ForegroundColor Yellow
flutter build web --release

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Flutter 构建失败" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Flutter 构建成功" -ForegroundColor Green

# 部署到 Firebase
Write-Host "🚀 部署到 Firebase Hosting..." -ForegroundColor Yellow
firebase deploy

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 部署失败" -ForegroundColor Red
    exit 1
}

Write-Host "✅ 部署成功！" -ForegroundColor Green
Write-Host "🌐 访问链接: https://your-project.web.app" -ForegroundColor Cyan
Write-Host "📱 请将链接分享给其他人使用" -ForegroundColor Green

# 询问是否打开浏览器
$openBrowser = Read-Host "🌐 是否打开浏览器查看? (y/n)"
if ($openBrowser -eq "y" -or $openBrowser -eq "Y") {
    Start-Process "https://your-project.web.app"
}
