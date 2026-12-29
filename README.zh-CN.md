# iStorage

[English](README.md) | 简体中文

给 iOS“设置 > 通用 > iPhone 储存空间”补上存储管理功能的越狱插件，适用于已越狱的 iPhone、iPad，以及 [iDroid](https://github.com/tiann/iDroid)（在 Android 手机上运行的 iOS）。配套插件：[iFile](https://github.com/Arlia-Etoile/iFile)。

## 功能

- 每个应用的页面：卸载并保留数据（Offload / Reinstall）、存储（Storage）、卸载（Uninstall）合并为一张卡片。
- 存储二级页：显示应用图标与名称，提供“清理数据”与“清理缓存”两个按钮，下方展示应用大小、用户数据、缓存与总计。按住“清理缓存”可以自选还要清理的目录。
- 清理配置与 iFile 共用（开启 iCloud 云盘时同步），默认清理应用与系统中的 `cache`/`Caches`、`tmp`、`log`/`logs` 目录，并直接永久删除。清理某个应用时，它会先被关闭，`tmp`、`Library/Caches`、`Library/Logs` 全部清空；应用在别处自建的同名目录里，数据库和一小时内改动过的文件会保留；代码仓库和应用在容器顶层自建的其他文件夹不会进入。
- 列出应用与系统数据的存储位置（支持收起与展开），点按在“文件”中打开，按住拷贝路径。
- 系统数据：列出由哪些部分组成，可以清理旧日志、崩溃报告、系统缓存、临时文件以及清理配置中的系统路径。
- Apple 智能：显示模型的存放位置，可以删除已下载的模型。

点按路径打开系统目录需要同时安装 iFile。

<!-- demo -->
## 逐项演示

在 iDroid 的 iOS 27.2.1 上测试（Pixel 8），还没有在 iPhone 或 iPad 真机上试过。合成一份文档：[iStorage.pdf](docs/iStorage.pdf)。

### 应用页面

卸载并保留数据、存储、卸载合成一张卡片，下面列出应用用到的每个目录和大小。

<img src="docs/app-page.gif" width="260" alt="应用页面">

### 清理数据与清理缓存

按应用清理，并显示各项大小。两者都会先确认，直接永久删除。

<img src="docs/clear.gif" width="260" alt="清理数据与清理缓存">

### 在“文件”中打开目录

点按位置就在“文件”中打开（需要 iFile），按住拷贝路径。

<img src="docs/locations.gif" width="260" alt="在“文件”中打开目录">

### 系统数据

看清它由什么组成，并可清理旧日志、崩溃报告、缓存和临时文件。

<img src="docs/system-data.gif" width="260" alt="系统数据">

<!-- /demo -->

## 注意

清除数据会永久删除该应用的文稿、设置和应用组，无法恢复。选择连同共用的应用组一起清除时，共用它们的其他应用也会被关闭。钥匙串里的密码会保留。

## 安装

从 [Releases](https://github.com/Arlia-Etoile/iStorage/releases) 下载，或按下面的“编译”自己生成。用包管理器（Sileo、Zebra 等）安装对应的软件包，然后重启 SpringBoard：

| 越狱类型 | 软件包 |
|---|---|
| rootless（Dopamine、palera1n rootless、iDroid 等） | `istorage_版本_rootless.deb` |
| roothide | `istorage_版本_roothide.deb` |
| rootful（palera1n rootful 等） | `istorage_版本_rootful.deb` |

需要 iOS 15 或更新的系统，以及 ElleKit 或其他能加载插件的环境。库里同时带有 arm64 和 arm64e 两种架构，越狱目录在运行时确定，不写死路径。

也可以手动安装：把 `build/` 中的 `.dylib` 和同名 `.plist` 放进越狱环境的插件目录（iDroid 是 `/var/jb/usr/lib/TweakInject/`），权限分别为 755 和 644。

**目前在 iDroid 的 iOS 27.2.1 上测试（Pixel 8），没有在 iPhone 或 iPad 真机上试过。** 其他系统版本上，系统内部的名称可能不同，个别功能可能不出现；应用页面里缺少所需的接口时，保持苹果原来的样子。

## 编译

需要 Linux 或 WSL、Python 3 和 Android NDK（用过 29.0.14206865），不需要苹果的 SDK：

```sh
ANDROID_NDK_HOME=/path/to/ndk ./build.sh        # 只编译
ANDROID_NDK_HOME=/path/to/ndk ./build.sh deb    # 同时生成三种软件包
```

清理规则的测试在 iFile 仓库里（`tests/test_clean.c`），两边的 `cleanlist.h` 相同。

`include/` 里是编译用的最小声明，不是苹果的头文件。

## 许可

Copyright (C) 2026 Arlia-Etoile。采用 [PolyForm Noncommercial License 1.0.0](LICENSE)：

- **个人使用和其他非商业用途免费。** 可以修改，也可以按同样的条款分享，请保留 `LICENSE` 和 `NOTICE`。
- **商业使用需要付费授权。** 请[提交 issue](https://github.com/Arlia-Etoile/iStorage/issues) 联系。

源代码公开，但这不是开源许可证。2026 年 12 月 30 日之前发布的版本仍按 GPL-3.0-or-later 授权。
