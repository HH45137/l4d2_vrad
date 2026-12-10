# L4D2 VRAD

将整个项目目录复制到任意位置即可构建。CMake 从目录内的源码编译 VRAD、Source 公共库、文件系统、纹理解码、VMPI 和 zlib。Windows SDK 和 MSVC 提供系统库与 C/C++ 运行库。

## 构建

安装 CMake 3.21 或更新版本、Visual Studio 2022 的 C++ 桌面开发工具和 Windows SDK。

支持两条构建路径，输出可互相对比：

### 32 位，MSVC（原有路径）

```powershell
cmake -S . -B build-x86 -G "Visual Studio 17 2022" -A Win32
cmake --build build-x86 --config Release
ctest --test-dir build-x86 -C Release --output-on-failure
```

输出为 `build-x86/Release/vrad.exe`。

### 64 位，Clang

需要 clang-cl 和 Ninja。在 `x64 Native Tools Command Prompt` 中运行，或自行设置好 MSVC 环境：

```powershell
cmake -S . -B build-x64 -G Ninja `
    -DCMAKE_C_COMPILER=clang-cl -DCMAKE_CXX_COMPILER=clang-cl
cmake --build build-x64
ctest --test-dir build-x64 --output-on-failure
```

输出为 `build-x64/vrad.exe`。

源码中的内联汇编已全部改写为可移植的 C++ 或编译器内建函数，因此两条路径共用同一份代码。`/arch:SSE2` 和 `/MP` 只对 32 位 MSVC 生效。

## 编图

通过 `-game` 指定含有 `gameinfo.txt` 的游戏目录。VRAD 会原地写回 BSP。

```powershell
& .\build-x86\Release\vrad.exe -both -game 'D:\Left 4 Dead 2\left4dead2' 'D:\maps\test.bsp'
```

`-both` 按 LDR、HDR 的顺序各启动一个独立进程。

默认构建使用模型的渲染网格计算静态道具阴影，因为仓库没有 VPhysics 的实现。要使用原版碰撞网格，可以通过 `-DVRAD_USE_VPHYSICS=ON` 启用兼容的 32 位 VPhysics DLL；该选项仅适用于 32 位构建。渲染网格和碰撞网格的几何形状可能不同，因此静态道具阴影可能不同。

纹理支持范围包括 VTF 读取和解码以及 TGA 输出。块压缩纹理编码不在此工具的功能范围内。
