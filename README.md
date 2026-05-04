该项目为 https://github.com/Dreamqiucn/poem 的二次修改项目

## 快速上手

### 1. 开发

```
npm install
npm run start
```

`npm run start` 已内置 Linux 下常见的 Qt 环境修复：
- `QT_QPA_PLATFORM=xcb`
- `QT_XCB_GL_INTEGRATION=none`、`LIBGL_ALWAYS_SOFTWARE=1`（降低图形驱动兼容问题）
- 自动注入 Vela emulator 的 Qt 库/插件路径（`LD_LIBRARY_PATH`、`QT_PLUGIN_PATH`、`QT_QPA_PLATFORM_PLUGIN_PATH`）
- 自动尝试设置 `QT_QPA_FONTDIR`
- 启动前检查 `libqxcb.so` 的动态库依赖，缺失时直接报错提示
- 默认优先使用 `Xvfb` 虚拟显示启动（可避免部分宿主桌面环境导致的 Qt xcb 初始化失败）
- 如需关闭虚拟显示并使用本机显示：`AIOT_USE_XVFB=0 npm run start`
- 如需 Qt 插件诊断日志：`AIOT_DEBUG_QT=1 npm run start`

如需直接使用原始命令（不注入环境变量）：
```
npm run start:raw
```

### 2. 构建

```
npm run build
npm run release
```

### 3. 调试

```
npm run watch
```
### 4. 代码规范化配置
代码规范化可以帮助开发者在git commit前进行代码校验、格式化、commit信息校验

手动执行代码检查：
```
npm run lint
npm run lint:fix
```

使用前提：必须先关联git

macOS or Linux
```
sh husky.sh
```

windows
```
./husky.sh
```


## 了解更多

你可以通过我们的[官方文档](https://iot.mi.com/vela/quickapp)熟悉和了解快应用。
