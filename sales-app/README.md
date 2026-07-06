# 销售记录统计 - 移动端应用

一个简洁的销售记录与统计手机应用，支持拍照、金额录入、主播管理、多维度统计分析。

## 功能

### 记录销售
- 选择销售地点：陶溪川 / 青年集
- 选择客户类型：游客 / 主播
- 主播管理：选择以往主播或添加新主播
- 录入销售金额
- 从图库上传照片（自动压缩）
- 所有数据本地存储（离线可用）

### 统计查看
- 日统计：选择日期查看当日汇总
- 月统计：月度汇总 + 每日明细 + 主播排行
- 按地点统计：陶溪川 / 青年集 独立分析
- 点击记录查看详情（含照片）

## 使用方式

### 在手机上直接使用（推荐）
1. 将 sales-app 文件夹部署到静态托管服务（GitHub Pages / Netlify / Vercel）
2. 用手机浏览器打开网址
3. 点击浏览器菜单 → 添加到主屏幕，即可像 App 一样使用

### 构建 APK
使用在线工具 PWABuilder:
1. 将 sales-app 部署到公网 URL
2. 访问 https://pwabuilder.com 输入你的 URL
3. 选择 Android → Generate Package → 下载 APK

或用命令行（需 JDK 11+ 和 Node.js）:
cd sales-app
npm install -g @pwabuilder/cli
pwabuilder package android --sign
