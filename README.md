# 穿越火线网页版 · Android APK（WebView 离线封装）

本仓库是「穿越火线 · 网页版」HTML5 游戏的 Android WebView 离线 APK 工程，使用 **GitHub Actions 云端构建**。

## APK 特性
- 完全离线：原版与修改器版两个单文件网页全部内置在 APK 的 `assets/` 中
- 全屏沉浸式横屏（`sensorLandscape`），常亮屏幕，隐藏状态栏 / 导航栏
- 启动页可选择进入「原版游戏」或「修改器版」
- 支持触屏摇杆、自定义按键布局、陀螺仪瞄准
- 返回键可在游戏内返回启动页，再按一次退出

## 构建（GitHub Actions 自动）
推送到 `main` 分支或手动触发 workflow 后：
1. 安装 JDK 17 / Android SDK 34 / Gradle 8.7
2. 执行 `gradle assembleDebug`
3. 上传 APK 为 Actions Artifact，并自动创建一个 Release，APK 在 Release 附件中

## 本地结构
```
app/src/main/assets/launcher.html   启动页（原版 / 修改器版 选择）
app/src/main/assets/game.html       原版单文件网页
app/src/main/assets/game-mod.html   修改器版单文件网页
app/src/main/java/com/cfweb/game/MainActivity.java   WebView 容器
.github/workflows/build-apk.yml     云构建脚本
```

## 说明
- debug 签名 APK 可直接安装（需要允许「安装未知来源应用」）
- 网页内容仅用于本地单机娱乐，修改器功能对手均为 AI
