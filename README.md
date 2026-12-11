# 网易云音乐 NCM 转 MP3 · 一键解密转换工具（Windows 免安装）

> 把网易云音乐下载的 `.ncm` 加密文件，一键还原成可以到处播放的 MP3。
> 绿色免安装、全程离线、不需要管理员权限。

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Windows%2010%20%2F%2011%20x64-0078D6.svg)
![No Install](https://img.shields.io/badge/install-%E5%85%8D%E5%AE%89%E8%A3%85-brightgreen.svg)
![Offline](https://img.shields.io/badge/network-%E7%A6%BB%E7%BA%BF%E5%8F%AF%E7%94%A8-success.svg)
![Stars](https://img.shields.io/github/stars/wenwei1878/NCMtoMP3?style=social)

---

## 这是什么

网易云音乐 VIP 下载下来的歌曲是 `.ncm` 私有加密格式，只能在它自己的客户端里播。拷到车机、MP3 播放器、剪辑软件里全都打不开。

这个小工具做的事情很单纯：**读入 `.ncm`，解出原始音频，用内置的 FFmpeg 转成标准 MP3，曲名和歌手信息一并带上。** 双击 `启动.bat` 就能用，界面上点一下「开始转换」即可。

## 功能特性

- **一键转换** — 图形界面，选好目录点按钮就行，不用敲命令
- **批量处理** — 整目录扫描，一次转完所有 `.ncm`
- **元数据保留** — 自动写入歌曲名、歌手、专辑等标签信息，不会变成一堆 `未知歌曲.mp3`
- **同名文件保护** — 遇到已存在的 MP3 会让你选「跳过」还是「覆盖」，不会手滑清掉旧文件
- **完全离线** — 转换全在本机完成，不传任何文件到服务器，不联网也能跑
- **绿色便携** — 自带 Python 运行环境，解压即用，不写注册表，不装依赖，不需要管理员权限

## 快速开始

### 1. 获取

```bash
git clone https://github.com/wenwei1878/NCMtoMP3.git
```

或者在本页右上角点 **Code → Download ZIP**，下载后解压到桌面等**可写目录**（不要放在 `C:\Program Files` 这类需要管理员权限的位置）。

### 2. 放入待转换的歌曲

有两种方式，任选其一：

- 在网易云音乐 **设置 → 下载设置** 里，把下载目录改成本仓库里的 `inputmusic` 文件夹；
- 或者直接把已经下载好的 `.ncm` 文件复制到 `inputmusic\VipSongsDownload\`。

### 3. 转换

双击 **`启动.bat`**，在窗口里点击「开始转换」。转换完成的 MP3 会出现在 **`outputmusic`** 文件夹里。

> 关闭窗口会中断正在进行的转换。已经生成好的 MP3 不受影响，可以正常使用。

## 目录结构

```
NCMtoMP3/
├── 启动.bat                  # 双击启动
├── 使用说明.txt              # 简要说明
├── inputmusic/               # 放 .ncm 的地方
│   └── VipSongsDownload/     # 网易云音乐默认下载子目录
├── outputmusic/              # 转换出的 .mp3
└── runtime/                  # 便携运行环境（已打包，无需安装）
    ├── NcmToMp3.exe          # 主程序
    ├── ffmpeg.exe            # 音频转码
    ├── _internal/            # Python 3.12 运行时与依赖
    └── licenses/             # 第三方组件许可证
```

## 常见问题

**转出来的 MP3 没有歌曲信息？**
部分早期 `.ncm` 文件本身就没有写入标签信息，程序只能按文件名输出。可以用 Mp3tag、foobar2000 之类的工具，按文件名批量回填歌曲名和歌手。

**杀毒软件报毒 / 提示未知发布者？**
主程序由 PyInstaller 打包，这类自解压程序容易被启发式引擎误判。程序全程离线、不联网、不写注册表，可以自行核对源码行为或加入信任名单。介意的话建议在虚拟机里先跑一遍。

**提示「运行环境不完整」？**
`启动.bat` 会检查 `runtime\NcmToMp3.exe`、`runtime\ffmpeg.exe`、`runtime\_internal\python312.dll` 三个文件。缺哪个就是解压不完整或被杀软隔离了，重新完整解压一次即可。**`runtime` 文件夹必须和 `启动.bat` 放在同一层。**

**支持 macOS / Linux 吗？**
当前发布的是 Windows x64 版本。Linux 和 macOS 用户可以用 FFmpeg 加开源 ncmdump 自行处理，或提 Issue 让作者考虑跨平台构建。

**能转无损（FLAC）吗？**
`.ncm` 里如果是无损音源，解出来本身就是 FLAC，直接改后缀或用 FFmpeg 无损封装即可，不必再转成有损 MP3。

**转换很慢？**
耗时主要在 FFmpeg 转码。一首 4 分钟的 320kbps 歌曲通常几秒钟内完成；如果一次性丢进去几千首，请耐心等它跑完，转换期间不要关闭窗口。

## 免责声明

- 本工具**仅用于格式转换**，不提供任何音乐下载能力，也不包含任何音频内容。
- 请在**合法合规**的前提下使用：仅处理你已购买 / 已获得授权、且所在地区法律允许转换的音乐。**请勿用于传播盗版或商业分发。**
- 使用本工具产生的一切后果由使用者自行承担，作者不对任何版权纠纷或数据损失负责。
- 与网易云音乐及其关联公司无任何关系，未获其授权或背书。
- 如果本项目影响到你的权益，请提 Issue 联系，会尽快处理。

## 第三方组件与许可

本仓库中的原创代码、打包脚本与文档以 **MIT** 协议开源，详见 [LICENSE](LICENSE)。

但 `runtime/` 里打包的第三方组件遵循各自的协议，**不适用 MIT**，完整声明见 [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)：

| 组件 | 版本 | 许可证 |
| --- | --- | --- |
| FFmpeg（`ffmpeg.exe`） | 7.1 essentials | GPL v3 · [许可证](runtime/licenses/FFmpeg-GPLv3.txt) |
| Python | 3.12.10 | PSF License · [许可证](runtime/licenses/Python.txt) |
| Tcl / Tk | 8.6.15 | BSD-style · [许可证](runtime/licenses/Tcl.txt) |
| PyInstaller | 6.15.0 | GPL v2 + bootloader 例外 |

各组件源码地址与构建信息见 [`runtime/licenses/README.md`](runtime/licenses/README.md)。由于分发的 FFmpeg 采用 GPL v3，**再分发本软件包时请一并保留 `runtime/licenses/` 目录**，并遵守 GPL v3 关于源码可获取性的要求（源码链接已在上述文件中给出）。

## 求个 Star ⭐

如果你觉得这个工具省了你几分钟，或者帮你把几百首歌从客户端里解放了出来——**点一下右上角的 Star 就是最好的支持**。

Star 不只是虚荣心，它是这个项目被更多人搜到的唯一途径。你的一颗星，可能正好让另一个被 `.ncm` 卡住的人少折腾一晚上。

也欢迎：

- 提 [Issue](https://github.com/wenwei1878/NCMtoMP3/issues) 反馈 bug 或提需求
- Fork 后提 PR 一起改进
- 把项目分享给同样需要它的朋友

[![Star History Chart](https://api.star-history.com/svg?repos=wenwei1878/NCMtoMP3&type=Date)](https://star-history.com/#wenwei1878/NCMtoMP3&Date)

---

如果这个项目帮到了你，请点个 ⭐ Star 支持一下。
