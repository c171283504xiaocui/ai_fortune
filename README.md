# 🔮 AI解签 - Flutter 前端项目

> AI命理陪伴者 · "纠结时刻，问问AI"

## 📁 项目结构

```
ai_fortune/
├── pubspec.yaml                              # 项目配置 & 依赖
├── lib/
│   ├── main.dart                             # 入口文件
│   ├── app.dart                              # App根组件
│   │
│   ├── core/constants/
│   │   ├── app_theme.dart                    # 🎨 设计系统
│   │   └── api_constants.dart                # 🔗 API地址 & 错误码
│   │
│   ├── features/
│   │   ├── auth/presentation/
│   │   │   ├── welcome_page.dart             # 欢迎页
│   │   │   └── birth_info_page.dart          # 生辰录入页
│   │   │
│   │   ├── fortune/
│   │   │   ├── presentation/fortune_page.dart      # 今日运势主页
│   │   │   └── widgets/
│   │   │       ├── fortune_score_ring.dart          # 运势评分圆环
│   │   │       ├── fortune_dimension_card.dart      # 四维运势卡片
│   │   │       ├── daily_sign_card.dart             # 每日一签
│   │   │       └── quick_entry_grid.dart            # 快速入口+播报+趋势+锦囊
│   │   │
│   │   ├── divination/
│   │   │   ├── presentation/
│   │   │   │   ├── divination_page.dart             # AI对话占卜页
│   │   │   │   └── divination_result_page.dart      # 占卜结果页
│   │   │   └── widgets/chat_bubble.dart             # 聊天气泡组件
│   │   │
│   │   └── profile/presentation/
│   │       ├── profile_page.dart                    # 个人中心
│   │       ├── membership_page.dart                 # 会员中心
│   │       └── history_page.dart                    # 历史记录
│   │
│   ├── shared/widgets/
│   │   ├── common_widgets.dart               # 通用组件库
│   │   └── main_shell.dart                   # 底部Tab导航
│   │
│   └── routes/app_router.dart                # 路由配置
```

## 🎨 设计系统

### 色彩体系
| 用途 | 色值 | 说明 |
|---|---|---|
| 主色（神秘紫） | `#6C5CE7` | 主按钮、标题、AI气泡 |
| 金色 | `#FFD700` | 会员标识、评分、CTA按钮 |
| 背景渐变 | `#0D0D1A → #16213E` | 深邃星空 |
| 卡片背景 | `#1E1E38` | 玻璃质感卡片 |
| 主文字 | `#FFFFFF` | 正文内容 |
| 次文字 | `#B8B8D1` | 说明文字 |
| 运势·大吉 | `#FFD700` | 评分 90+ |
| 运势·吉 | `#2ED573` | 评分 75-89 |
| 运势·平 | `#3498DB` | 评分 50-74 |
| 运势·凶 | `#FFA502` | 评分 25-49 |
| 运势·大凶 | `#FF4757` | 评分 0-24 |

### 字体规范
| 类型 | 字号 | 用途 |
|---|---|---|
| displayLarge | 48px | 运势评分数字 |
| headlineLarge | 28px | 页面大标题 |
| headlineMedium | 22px | 模块标题 |
| headlineSmall | 18px | 卡片标题 |
| bodyLarge | 16px | 正文内容 |
| bodyMedium | 14px | 辅助说明 |
| bodySmall | 12px | 时间戳/小字 |

## ✅ 已实现的页面（共9页）

| # | 页面 | 文件 | 对应PRD |
|---|---|---|---|
| 1 | 欢迎页 | `welcome_page.dart` | 5.1 新用户首次体验·步骤1 |
| 2 | 生辰录入页 | `birth_info_page.dart` | 5.1 步骤2·输入生日 |
| 3 | 今日运势页 | `fortune_page.dart` | 4.1 今日运势页布局 |
| 4 | AI对话占卜页 | `divination_page.dart` | 4.2 占卜对话页布局 |
| 5 | 占卜结果页 | `divination_result_page.dart` | 4.3 占卜结果页布局 |
| 6 | 个人中心页 | `profile_page.dart` | 2.2 我的Tab |
| 7 | 会员中心页 | `membership_page.dart` | 4.4 会员中心页布局 |
| 8 | 历史记录页 | `history_page.dart` | 4.5 历史记录页布局 |
| 9 | 底部Tab导航 | `main_shell.dart` | 2.1 极简三Tab设计 |

## ⭐ 已实现的动画 & 视觉效果

- 🌌 **星空粒子背景** — 全局浮动星星，带呼吸闪烁效果
- 💫 **运势评分圆环** — 数值递增 + 弧形进度 + 端点发光
- 📊 **四维运势交错入场** — 每行依次从右侧滑入
- 🎋 **摇签动画** — 竹签左右抖动 + 签文弹出缩放
- 💬 **聊天气泡入场** — 从底部渐入上移
- ⌨️ **AI输入指示器** — 三点呼吸脉动
- 🃏 **塔罗牌展示** — 三张牌依次弹出缩放
- ✨ **金色CTA按钮** — 流光扫过效果 (shimmer)
- 🔒 **付费遮罩** — 半透明模糊 + 锁定图标

## 🧩 通用组件库

| 组件 | 用途 |
|---|---|
| `StarryBackground` | 星空粒子漂浮背景，包裹整个页面 |
| `GlassCard` | 玻璃质感暗色卡片，支持自定义边框颜色 |
| `GoldButton` | 金色CTA按钮，带流光动画 |
| `PrimaryButton` | 紫色渐变主按钮 |
| `StarRating` | 1-5星评分，支持自定义颜色 |
| `PaywallBadge` | 🔒 会员标记徽章 |
| `GlowDivider` | 发光渐变分割线 |

## 🚀 运行方式

```bash
# 1. 安装依赖
flutter pub get

# 2. 运行（iOS）
flutter run -d ios

# 3. 运行（Android）
flutter run -d android

# 4. 运行（Web 预览）
flutter run -d chrome
```

## 📦 核心依赖

| 库 | 版本 | 用途 |
|---|---|---|
| flutter_riverpod | ^2.4.9 | 状态管理 |
| dio | ^5.4.0 | 网络请求 |
| go_router | ^13.0.0 | 路由导航 |
| hive / hive_flutter | ^2.2.3 | 本地轻量存储 |
| flutter_screenutil | ^5.9.0 | 屏幕适配 |
| lottie | ^3.0.0 | JSON动画播放 |
| flip_card | ^0.7.0 | 翻牌动画 |
| animate_do | ^3.1.2 | 快捷入场动画 |
| just_audio | ^0.9.36 | 语音播报 |
| fl_chart | ^0.66.0 | 运势趋势图表 |
| google_fonts | ^6.1.0 | 字体加载 |

## 🔜 待接入（后续开发）

以下是已预留接口但需要后端联调的功能：

| 功能 | 状态 | 说明 |
|---|---|---|
| API网络层 (Dio封装) | 📋 预留 | `core/network/` 目录已创建 |
| Riverpod状态管理 | 📋 预留 | 当前使用StatefulWidget演示 |
| 手机号/微信登录 | 📋 预留 | API地址已配置 |
| AI对话真实接口 | 📋 预留 | 当前为模拟数据 |
| 运势数据接口 | 📋 预留 | 当前为Mock数据 |
| 支付集成 | 📋 预留 | 微信/支付宝SDK已在依赖中 |
| Push推送 | 📋 预留 | 极光推送已在依赖中 |
| ScreenUtil适配 | 📋 预留 | 已添加依赖，需在main中初始化 |

## 📐 设计风格说明

本项目遵循PRD中的视觉设计规范，采用**神秘科技·深邃星空**风格：

- ✅ 现代感（符合年轻人审美）
- ✅ 科技感（体现AI属性）
- ✅ 一点神秘感（塔罗牌、星空元素）
- ❌ 不使用太传统的中国风元素
- ❌ 不使用太玄学的神秘符号
- ❌ 不使用过度装饰

---

> **版本**: V1.0  
> **对应PRD**: AI解签_产品需求文档V2.0  
> **对应技术方案**: AI解签_V1_技术方案V1.1
