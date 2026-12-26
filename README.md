# iStorage

给 iOS“设置 > 通用 > iPhone 储存空间”补上存储管理功能的越狱插件，为 iDroid 而做。

## 功能

- 每个应用的页面：卸载、清除数据、清除缓存并排显示。按住“清除缓存”可以自选还要清除的目录。
- 列出应用的文件存放位置，点按在“文件”中打开，按住拷贝路径。
- 系统数据：列出由哪些部分组成，可以清理旧日志、崩溃报告、缓存和临时文件。
- Apple 智能：显示模型的存放位置，可以删除已下载的模型。

点按路径打开系统目录需要同时安装 iFile。

## 注意

清除数据会永久删除该应用的文稿、设置和应用组，无法恢复。钥匙串里的密码会保留。

## 安装

装有越狱环境的 iDroid（tiann/iDroid）里，把 `build/` 中的 `.dylib` 和同名 `.plist` 放进 `/var/jb/usr/lib/TweakInject/`，所有者和权限与该目录里的其他插件一致（`.dylib` 为 755，`.plist` 为 644），然后重启 iDroid。删掉这些文件并重启即可卸载。

只在 iDroid 上使用和测试过，没有在真 iPhone 上试过。

## 编译

需要 Linux 或 WSL、Python 3 和 Android NDK（用过 29.0.14206865），不需要苹果的 SDK：

```sh
ANDROID_NDK_HOME=/path/to/ndk ./build.sh
```

`include/` 里是编译用的最小声明，不是苹果的头文件。

## 许可

GPL-3.0-or-later，见 `LICENSE`。
