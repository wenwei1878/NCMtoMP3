# 第三方组件声明 / Third-Party Notices

本仓库中的**原创代码、打包脚本与文档**以 [MIT](LICENSE) 协议发布。

但 `runtime/` 目录下打包的第三方组件**不属于 MIT 协议范围**，仍遵循各自的许可证。再分发本软件包时，请完整保留本文件与 `runtime/licenses/` 目录。

| 组件 | 版本 | 许可证 | 许可证文本 |
| --- | --- | --- | --- |
| FFmpeg（`runtime/ffmpeg.exe`） | 7.1 essentials build | GPL v3 | `runtime/licenses/FFmpeg-GPLv3.txt` |
| Python | 3.12.10 | PSF License | `runtime/licenses/Python.txt` |
| Tcl | 8.6.15 | BSD-style | `runtime/licenses/Tcl.txt` |
| Tk | 8.6.15 | BSD-style | `runtime/licenses/Tk.txt` |
| PyInstaller | 6.15.0 | GPL v2 + bootloader exception | https://pyinstaller.org/en/v6.15.0/license.html |

## 源码获取 / Source Availability

- Python 3.12.10 — https://github.com/python/cpython/tree/v3.12.10
- Tcl — https://github.com/tcltk/tcl/tree/core-8-6-15
- Tk — https://github.com/tcltk/tk/tree/core-8-6-15
- FFmpeg 7.1 — https://ffmpeg.org/releases/ffmpeg-7.1.tar.xz （Windows 构建：https://www.gyan.dev/ffmpeg/builds/）
- PyInstaller 6.15.0 — https://github.com/pyinstaller/pyinstaller/tree/v6.15.0

> 说明：本项目分发的 `ffmpeg.exe` 为 GPL v3 构建。按 GPL v3 要求，上述源码获取地址已一并给出。
