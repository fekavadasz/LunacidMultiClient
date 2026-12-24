These three files turn Direct3D 11 into OpenGL. They are WineD3D from Wine 11.0 (https://www.winehq.org), Copyright (c) 1993-2026 the Wine project authors,
GNU Lesser General Public License 2.1 or later: see LICENSE.txt and COPYING.LIB.txt. You may swap them for your own build of the same files
(then put its SHA-256 into LunacidLua/src/Gfx.cs and LunacidLua/patcher/Vulkan.cs).

Source: https://github.com/wine-mirror/wine, tag wine-11.0. Two things are changed in it. One: in dlls/wined3d/cs.c, wined3d_cs_create(), the block
that looks up NtAlertThreadByThreadId and NtWaitForAlertByThreadId is taken out, so its thread sleeps on an event instead (24 December 2026).
Two: D3D11CreateDevice, D3D11CreateDeviceAndSwapChain (dlls/d3d11/d3d11_main.c) and CreateDXGIFactory, 1 and 2 (dlls/dxgi/dxgi_main.c) return DXGI_ERROR_UNSUPPORTED
when they are called on the thread described as "wined3d_cs" (GetThreadDescription). A recorder that hooks wglSwapBuffers does that, and both would wait forever.
Built on Ubuntu 24.04 with mingw-w64:
  configure --enable-archs=x86_64 --without-x --without-freetype --disable-tests CROSSCFLAGS="-O2 -msse4.2"
  make dlls/d3d11/x86_64-windows/d3d11.dll dlls/dxgi/x86_64-windows/dxgi.dll dlls/wined3d/x86_64-windows/wined3d.dll
  x86_64-w64-mingw32-strip on all three. The mark "Wine builtin DLL" at byte 0x40 of each file reads "WineD3D 11.0 GL " instead.
