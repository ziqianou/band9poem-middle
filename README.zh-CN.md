# 初中古诗词 / Band 9 Poems

[English](README.md) | **简体中文**

一个运行在小米 Vela 智能手表上的初中古诗词快应用，收录七至九年级共 133 首
古诗词，每首包含作者、原文、注释和现代汉语翻译。

> 本项目是非官方社区项目，与小米、Dreamqiu、JIFENG 或任何教材出版方均无关联。

## 功能特性

- 按七上、七下、八上、八下、九上、九下六个分册组织，共 133 首诗词。
- 诗词阅读页：作者、逐行排版和实时时钟。
- 注释与翻译页。
- 滑动翻页，适配 336px 设计宽度的手表屏幕。
- 完全离线，所有内容内置于应用中。
- 使用 `aiot` 工具链构建的 Vela 快应用页面。

## 兼容性

| 项目 | 值 |
| --- | --- |
| 平台 | 小米 Vela 快应用（`deviceType: watch`） |
| 设计宽度 | 336px |
| 包名 | `com.Dreamqiu.poem.middle.JIFENG` |
| 版本 | 1.0.6 |
| 目标设备 | Vela 智能手表，开发时主要面向小米手环 9 |

不同 Vela 设备的屏幕形态和系统版本存在差异，安装 release 包前请先在自己的
设备上测试。

## 环境要求

- Node.js 与 npm（`manifest.json` 声明 Node.js >= 8.10，建议使用当前 LTS）。
- Vela SDK / 模拟器与 `aiot-toolkit`。
- Linux 下需要可用的 X11 或 Xvfb、Qt xcb 相关库，以及 Noto Sans CJK 等中文字体。

## 开发

```bash
npm install
npm run start
```

`npm run start` 会调用 `scripts/aiot-start-watch.sh`，在启动模拟器前准备 Linux
下的 Qt 环境：

- 设置 `QT_QPA_PLATFORM=xcb`，关闭 xcb GL 集成并使用软件 GL；
- 注入 Vela 模拟器的 Qt 库和插件路径；
- 查找中文字体并检查常见字体目录；
- 检查 `libqxcb.so` 是否有缺失的动态库；
- 默认在 `Xvfb` 中启动，避免宿主桌面环境导致的 Qt 初始化失败。

常用环境变量：

| 变量 | 说明 |
| --- | --- |
| `AIOT_USE_XVFB=0` | 使用本机显示，不启动 Xvfb |
| `AIOT_DEBUG_QT=1` | 输出 Qt 插件诊断日志 |
| `VELA_EMULATOR_ROOT` | 覆盖模拟器安装路径 |
| `AIOT_XVFB_DISPLAY` | 指定 Xvfb 显示号 |

如需跳过封装脚本、直接运行原始 `aiot` 命令：

```bash
npm run start:raw
```

## 构建与发布

```bash
npm run build      # 构建快应用
npm run release    # 使用 JSC 构建 release 包
npm run watch      # 监听模式，打开 NuttX 模拟器
```

生成的 `.rpk` 安装包位于 `dist/`。

## 代码检查与格式化

```bash
npm run lint
npm run lint:fix
```

仓库关联 Git 后，可通过 `sh husky.sh` 启用可选的 Git hooks。

## 项目结构

```text
.
├── src/
│   ├── app.ux                  # 应用入口
│   ├── manifest.json           # Vela 清单与页面路由
│   ├── pages/
│   │   ├── index/              # 分册列表
│   │   ├── detail/             # 诗词列表与内置诗词数据
│   │   ├── poem/               # 诗词阅读页
│   │   ├── annotation/         # 注释与翻译
│   │   ├── about/              # 致谢
│   │   └── more/               # 更多信息
│   ├── common/
│   │   ├── icon/               # 图标与封面
│   │   ├── style/              # 公共样式
│   │   └── utils/page-clock.js # 表盘时钟工具
│   └── i18n/                   # 多语言资源
├── scripts/aiot-start-watch.sh # Linux Qt/Xvfb 启动脚本
├── poem.txt                    # 诗词标题索引
├── ac.txt                      # 整理内容时使用的原始语料
├── build/                      # 构建产物（Git 忽略）
└── dist/                       # 发布包（Git 忽略）
```

诗词原文、作者、注释和翻译位于 `src/pages/detail/detail.ux`。增删内容后重新
构建即可。

## 致谢

- 原作：[Dreamqiucn/poem](https://github.com/Dreamqiucn/poem)，作者 Dreamqiu。
- Vela 初中古诗词改版：
  [jfgege/vela-poem-middle](https://github.com/jfgege/vela-poem-middle)，作者
  JIFENG。
- 本仓库二次开发：[ziqianou](https://github.com/ziqianou)。
- 设计参考：无源流沙。

诗词、注释和翻译为从公开资料整理的教育内容，版权归各自原作者所有。

## 许可证

本仓库**未**对上游代码或诗词内容授予许可证。上游项目均未声明许可证，相关
权利归各自版权所有者所有。详见 [NOTICE](NOTICE)。

如需分发或发布修改版，请先联系上游作者取得授权。

## 联系方式

- Issues：<https://github.com/ziqianou/band9poem-middle/issues>
- 邮箱：<Samuelziqianou@gmail.com>
- GitHub：[@ziqianou](https://github.com/ziqianou)
