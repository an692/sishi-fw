# 更新记录

格式遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)，
版本号遵循 [语义化版本](https://semver.org/lang/zh-CN/)。

## [未发布]

### 计划
- 以 panyihang 工程为底座重建设备端
- 接入恢复出的浏览器端页面（四页合成）
- 引脚改回 moink 板定义
- 重排分区表：fonts / photos / storage

## [0.1.0] - 2026-12-03

### 新增
- 仓库初始化，建立版本、调试日志、备份三项规范
- 设备现状取证：从 flash 完整取出 4MB 固件镜像（0 字节缺失）
- 从固件中恢复浏览器端页面 `web/recovered-ui.html`（17KB，四页合成逻辑完整）
- 输出《功能空间清单》与《融合方案》

### 说明
- 基线固件：`epd_frame`，IDF v5.3.5-dirty，构建于 2026-11-29 00:15:45
- 该版本的 C 源码已丢失，仅存二进制；本 tag 记录的是**取证基线**，不可由源码重建
- 固件指纹见 `firmware/manifest.json`
