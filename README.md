# zsdl2

A Zig build package that compiles [SDL2](https://www.libsdl.org/) from source
and produces a statically-linked library.  It supports cross-compilation to
Windows, Linux, and the BSDs using Zig's built-in C compiler — no system SDL2
development packages required.

This repository vendors the SDL2 2.32.10 source tree in `src/` and `include/`
with per-platform `SDL_config.h` files tuned for static builds.

## Usage

Add it to your `build.zig.zon`:

```zon
.{
    .name = .myapp,
    .version = "0.1.0",
    .fingerprint = 0x0000000000000000,
    .minimum_zig_version = "0.16.0",
    .dependencies = .{
        .zsdl2 = .{
            .url = "https://git.disroot.org/Renan2010/zsdl2/archive/....tar.gz",
            .hash = "...",
        },
    },
}
```

Then in `build.zig`:

```zig
const zsdl2 = b.dependency("zsdl2", .{
    .target = target,
    .optimize = optimize,
});
const sdl2 = zsdl2.artifact("SDL2");

// link SDL2 into your module
my_mod.linkLibrary(sdl2);

// make the SDL2 headers available to your C code
my_mod.addIncludePath(zsdl2.namedLazyPath("sdl2_include"));
```

That's it — `zig build` will compile SDL2 from source, statically link it, and
cross-compile when you pass `-Dtarget=...`.

## Building standalone

```
zig build            # builds libSDL2.a into zig-out/lib/
zig build smoke      # builds the smoke test binary
zig build run        # runs the smoke test (needs a display for SDL_Init)
```

For BSD cross-compilation the X11 video driver needs the target's X11 headers.
If they are not installed on the build host, disable it:

```
zig build -Dtarget=x86_64-freebsd -Dx11=false
```

The offscreen and dummy video drivers are always built, so SDL still works for
headless/software-rendered applications without X11.

## What gets built

- Video drivers: Windows (Windows), X11 + offscreen + dummy (Linux/BSDs),
  Cocoa (macOS), dummy everywhere.
- Renderer: software renderer.
- Audio drivers: WASAPI + WinMM (Windows), CoreAudio (macOS),
  disk + dummy (Linux/BSDs).
- Joystick/haptic/sensor: dummy backends (no gamepad support).
- HIDAPI is disabled to avoid libudev/libusb dependencies.

The shipped `include/SDL_config.h` dispatcher routes Windows/macOS to their
upstream configs and Linux/BSDs to the `SDL_config_linux.h`/`SDL_config_bsd.h`
provided here.

## License

SDL2 is licensed under the zlib license; see `LICENSE.txt`.
