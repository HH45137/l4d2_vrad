# L4D2 VRAD

将整个项目目录复制到任意位置即可构建。CMake 从目录内的源码编译 VRAD、Source 公共库、文件系统、纹理解码、VMPI 和 zlib。Windows SDK 和 MSVC 提供系统库与 C/C++ 运行库。

## 构建

安装 CMake 3.21 或更新版本、Visual Studio 2022 的 C++ 桌面开发工具和 Windows SDK。在本目录运行：

```powershell
cmake -S . -B build -G "Visual Studio 17 2022" -A Win32
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
```

输出为 `build/Release/vrad.exe`。`-both` 按 LDR、HDR 的顺序各启动一个独立进程。

## 编图

通过 `-game` 指定含有 `gameinfo.txt` 的游戏目录。VRAD 会原地写回 BSP。

```powershell
& .\build\Release\vrad.exe -both -game 'D:\Left 4 Dead 2\left4dead2' 'D:\maps\test.bsp'
```

默认构建使用模型的渲染网格计算静态道具阴影，因为仓库没有 VPhysics 的实现。要使用原版碰撞网格，可以通过 `-DVRAD_USE_VPHYSICS=ON` 启用兼容的 32 位 VPhysics DLL。渲染网格和碰撞网格的几何形状可能不同，因此静态道具阴影可能不同。

纹理支持范围包括 VTF 读取和解码以及 TGA 输出。块压缩纹理编码不在此工具的功能范围内。
