# 矿大助 · 流畅版

基于矿小助 FlyingKxz 的非官方 Android 衍生版，由 [changan0617](https://github.com/changan0617) 维护。学校和原工作室未参与本分支的发布。遇到本版问题，请在本仓库反馈，截图请先遮挡学号、密码、验证码和个人记录。

## 1.6.35 有哪些改动

- 课表支持跨天框选、周次连选、节次预览和按周删除自定义课程块。
- 柔光玻璃默认开启，可在个性化设置中关闭。调整了底栏手势和课程重叠时的显示。
- 改进教务导入、成绩翻页和校园服务配置。教务登录会过滤疑似误存的密文，可能需要重新输入一次密码。

[变更与来源](CHANGES.md) · [原版说明](README.upstream.md) · [向工作室提交的独立修复](https://github.com/cumtflyingstudio/FlyingKxz-1.4.10/pull/1)

## 本地构建

验证环境为 Flutter 3.24.5、Dart 3.5.4、JDK 17 和 Android SDK 35。安装 Git 和 Flutter，配置 Android SDK 后，在仓库根目录运行以下命令。首次解析依赖需要访问 GitHub、Pub 和 Gradle 依赖源。

~~~sh
flutter pub get
flutter test --no-pub
node test/jw_login_web.cjs
flutter build apk --release --no-pub
~~~

Node.js 仅用于模拟教务网页事件。APK 位于 build/app/outputs/flutter-apk/app-release.apk。仓库默认使用开发调试签名，正式分发前请自行配置独立签名，勿提交密钥。

## 使用边界

本仓库提供源码，未附带校园服务账号或服务端授权。部分功能依赖校内网络和第三方站点。旧版教务入口使用 HTTP，记住密码功能使用本地偏好存储，请在评估风险前避免保存密码。测试不代表真实账号登录验证。历史界面中的备案信息、隐私政策和反馈渠道属于原项目，不能作为本分支的备案或运营授权。

## 开源许可

代码按 [Apache License 2.0](LICENSE) 分发，保留原项目版权、作者说明及第三方许可。修改使用了 AI 辅助。学校、工作室和第三方的商标、图片及其他素材未因本仓库发布而取得额外授权。再分发请保留相应声明，并标注对文件的修改。
