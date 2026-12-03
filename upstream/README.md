# 上游项目版本锁定

融合来源两个上游。**锁定 commit，不跟 HEAD 漂移**；升级上游必须单独提交并在开发日志里记录原因。

## 1. atunverse/moink —— 硬件参考 + 屏驱/功耗参考

- 仓库：https://github.com/atunverse/moink
- 锁定 commit：`bedf3469df2101edccfa4058a95b1972cd81c980`（2026-11-29，R1.4.1）
- 用途：**本板引脚定义以它为准**、JD79665 全刷时序、深睡与电源策略、OTA 双槽方案
- 构建：PlatformIO + ESP-IDF 6.1.0
- 许可证：见上游仓库

## 2. panyihang/3.98Inch-ESP32C3-EPD —— 代码底座

- 仓库：https://github.com/panyihang/3.98Inch-ESP32C3-EPD
- 锁定 commit：`44eea5e930d9df303e90711abe9b049edd0f7a2a`（2026-12-02）
- 用途：**设备端底座**、R27 局刷波形、双 bank 图片槽、字体分区、BLE 协议与安卓 App、QWeather 天气
- 构建：ESP-IDF 6.0.2（`idf.py`）
- 许可证：见上游仓库

### 注意：两块板引脚不同

| 信号 | moink / 本板 | panyihang 板 |
|---|---|---|
| SCK | GPIO4 | GPIO4 |
| MOSI | GPIO6 | GPIO3 |
| CS | GPIO7 | GPIO5 |
| DC | GPIO1 | GPIO6 |
| RST | GPIO3 | GPIO7 |
| BUSY | GPIO10 | GPIO10 |

**合并 panyihang 代码时，`epd_config.h` 必须改回本板定义**，否则黑屏。

## 3. epd_frame（本项目前身，已丢失）

- 无仓库。基线二进制见 `firmware/manifest.json`
- 版本串 `3c940dc-dirty`（git 短哈希，原仓库不可寻）
- 唯一幸存产物：`web/recovered-ui.html`（17KB，浏览器端四页合成）
