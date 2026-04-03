# 安卓应用部署指南

## 🔧 准备工作

### 1. 环境配置
- **Flutter**：确保安装了最新版本的Flutter
- **Android SDK**：确保安装了Android SDK 28+ 
- **Java**：确保安装了JDK 17
- **网络**：确保网络连接稳定，建议使用国内镜像源

### 2. 项目配置

#### 2.1 修改Gradle配置（已完成）
- 已添加阿里云镜像源到 `android/build.gradle.kts`
- 已配置Gradle代理设置

#### 2.2 应用签名配置
在 `android/app/build.gradle.kts` 中添加签名配置：

```kotlin
buildTypes {
    release {
        signingConfig = signingConfigs.create("release") {
            storeFile = file("pet_social_app.keystore")
            storePassword = "your-store-password"
            keyAlias = "pet_social_app"
            keyPassword = "your-key-password"
        }
    }
}
```

## 📱 构建APK

### 1. 生成签名密钥
```bash
keytool -genkey -v -keystore pet_social_app.keystore -alias pet_social_app -keyalg RSA -keysize 2048 -validity 10000
```

### 2. 构建APK
```bash
# 构建发布版本
flutter build apk --release

# 构建调试版本
flutter build apk --debug

# 构建拆分APK（针对不同架构）
flutter build apk --split-per-abi
```

### 3. 构建AAB（推荐用于Google Play）
```bash
flutter build appbundle
```

## 🚀 部署方式

### 1. 直接安装
- 找到生成的APK文件：`build/app/outputs/flutter-apk/app-release.apk`
- 通过USB连接手机，使用ADB安装：
  ```bash
  adb install build/app/outputs/flutter-apk/app-release.apk
  ```
- 或通过邮件、云存储等方式分享APK文件

### 2. Google Play发布
1. 注册Google Play开发者账号
2. 创建应用
3. 上传AAB文件
4. 填写应用信息
5. 发布应用

### 3. 其他应用商店
- 华为应用商店
- 小米应用商店
- 应用宝
- 360手机助手

## 🔐 数据存储与用户认证

### 1. 数据存储
- **本地存储**：使用SharedPreferences和SQLite
- **云存储**：使用Firebase Firestore和Storage

### 2. 用户认证
- **邮箱/密码**：Firebase Authentication
- **手机号**：Firebase Authentication
- **微信登录**：集成wechat_kit
- **QQ登录**：集成tencent_kit

## 🌐 让所有人访问

### 1. 服务器配置
- 部署后端API到云服务器
- 配置数据库
- 确保API可以被公网访问

### 2. 应用分发
- 提供下载链接
- 生成二维码
- 发布到应用商店

## ❌ 常见问题及解决方案

### 1. 网络问题
- **问题**：无法连接到services.gradle.org
- **解决方案**：
  - 使用国内镜像源（已配置）
  - 配置Gradle代理
  - 确保网络连接稳定

### 2. 构建失败
- **问题**：Gradle任务失败
- **解决方案**：
  - 清理Gradle缓存：`flutter clean`
  - 重新获取依赖：`flutter pub get`
  - 检查依赖版本冲突

### 3. 签名问题
- **问题**：应用签名失败
- **解决方案**：
  - 确保签名密钥正确
  - 检查签名配置

### 4. 权限问题
- **问题**：应用缺少权限
- **解决方案**：
  - 在 `AndroidManifest.xml` 中添加必要的权限
  - 在运行时请求权限

## 📁 生成的文件位置

- **APK文件**：`build/app/outputs/flutter-apk/`
- **AAB文件**：`build/app/outputs/bundle/release/`
- **签名密钥**：`android/pet_social_app.keystore`

## 🎯 部署流程

1. **开发完成**：确保应用功能完整
2. **测试**：在设备上测试应用
3. **构建**：生成APK或AAB
4. **签名**：使用签名密钥签名应用
5. **部署**：上传到应用商店或分享APK
6. **推广**：让更多人知道和使用应用

## 📞 技术支持

如果遇到问题，可以参考：
- [Flutter官方文档](https://flutter.dev/docs)
- [Flutter中文网](https://flutterchina.club/)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)

---

**注意**：首次构建可能需要较长时间，因为需要下载依赖和构建工具。请确保网络连接稳定，并耐心等待构建完成。
