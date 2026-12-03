# 四时 · 3.98 寸四色墨水屏固件

ESP32-C3 + 768×552 四色墨水屏（华为 nova14/15 手机壳屏）的固件工程。
浏览器端合成画面，设备只负责收图、落盘、刷屏。

## 硬件

| 项 | 值 |
|---|---|
| MCU | ESP32-C3，4MB flash，无 PSRAM |
| 屏 | 3.98 寸 768×552 四色（黑/白/黄/红） |
| 驱动 IC | JD79665 系列 |
| 像素格式 | 2bpp，`0=黑 1=白 2=黄 3=红`，每字节 4 像素 |
| 板 | 嘉立创开源 [moink](https://oshwhub.com/atunverse/project_yfvvbhsl) 板 |

引脚定义见 `docs/硬件.md`。**注意：本板引脚与 panyihang 参考板不同，不可直接套用其 `epd_config.h`。**

## 目录

```
docs/            方案、功能清单、硬件说明、开发日志
firmware/        manifest.json（固件指纹台账）+ releases/（不入库，见下）
src/             设备端源码（待建）
web/             浏览器端页面（起点为 recovered-ui.html）
upstream/        上游项目版本锁定
tools/           环境与辅助脚本
```

## 版本与记录规则（强制）

1. **每次可刷写的构建都必须打 tag**：`v主.次.修`（语义化版本）。tag 只打在能刷的提交上。
2. **每次调试必须写日志**：`docs/开发日志/YYYY-MM-DD-主题.md`，用 `_模板.md`。日志必须包含：目标、改动、执行命令、结果、固件 sha256、回滚方法。
3. **刷机前必须先备份**：dump 当前 flash 并存 sha256 到 `firmware/manifest.json`。没有备份不许刷。
4. **提交信息用 Conventional Commits**：`feat:` `fix:` `docs:` `refactor:` `build:` `chore:`。
5. **二进制不入库**：`.bin` 走 GitHub Releases 附件，仓库只留 `manifest.json` 里的 sha256 与对应 commit。

## 版本历史

见 [CHANGELOG.md](CHANGELOG.md)。

## 上游

本工程融合了两个上游项目，版本锁定见 [upstream/README.md](upstream/README.md)。
