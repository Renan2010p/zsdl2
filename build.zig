const std: type = @import("std");
const builtin: type = std.builtin;
const Builder: type = std.Build;
const ResolvedTarget: type = Builder.ResolvedTarget;

const core_srcs = [_][]const u8{
    "src/SDL.c",
    "src/SDL_assert.c",
    "src/SDL_dataqueue.c",
    "src/SDL_error.c",
    "src/SDL_guid.c",
    "src/SDL_hints.c",
    "src/SDL_list.c",
    "src/SDL_log.c",
    "src/SDL_utils.c",
    "src/atomic/SDL_atomic.c",
    "src/atomic/SDL_spinlock.c",
    "src/audio/SDL_audio.c",
    "src/audio/SDL_audiocvt.c",
    "src/audio/SDL_audiodev.c",
    "src/audio/SDL_audiotypecvt.c",
    "src/audio/SDL_mixer.c",
    "src/audio/SDL_wave.c",
    "src/cpuinfo/SDL_cpuinfo.c",
    "src/dynapi/SDL_dynapi.c",
    "src/events/SDL_clipboardevents.c",
    "src/events/SDL_displayevents.c",
    "src/events/SDL_dropevents.c",
    "src/events/SDL_events.c",
    "src/events/SDL_gesture.c",
    "src/events/SDL_keyboard.c",
    "src/events/SDL_keysym_to_scancode.c",
    "src/events/SDL_mouse.c",
    "src/events/SDL_quit.c",
    "src/events/SDL_scancode_tables.c",
    "src/events/SDL_touch.c",
    "src/events/SDL_windowevents.c",
    "src/events/imKStoUCS.c",
    "src/file/SDL_rwops.c",
    "src/joystick/SDL_gamecontroller.c",
    "src/joystick/SDL_joystick.c",
    "src/joystick/SDL_steam_virtual_gamepad.c",
    "src/joystick/controller_type.c",
    "src/haptic/SDL_haptic.c",
    "src/hidapi/SDL_hidapi.c",
    "src/libm/e_atan2.c",
    "src/libm/e_exp.c",
    "src/libm/e_fmod.c",
    "src/libm/e_log.c",
    "src/libm/e_log10.c",
    "src/libm/e_pow.c",
    "src/libm/e_rem_pio2.c",
    "src/libm/e_sqrt.c",
    "src/libm/k_cos.c",
    "src/libm/k_rem_pio2.c",
    "src/libm/k_sin.c",
    "src/libm/k_tan.c",
    "src/libm/s_atan.c",
    "src/libm/s_copysign.c",
    "src/libm/s_cos.c",
    "src/libm/s_fabs.c",
    "src/libm/s_floor.c",
    "src/libm/s_scalbn.c",
    "src/libm/s_sin.c",
    "src/libm/s_tan.c",
    "src/locale/SDL_locale.c",
    "src/misc/SDL_url.c",
    "src/power/SDL_power.c",
    "src/sensor/SDL_sensor.c",
    "src/stdlib/SDL_crc16.c",
    "src/stdlib/SDL_crc32.c",
    "src/stdlib/SDL_getenv.c",
    "src/stdlib/SDL_iconv.c",
    "src/stdlib/SDL_malloc.c",
    "src/stdlib/SDL_mslibc.c",
    "src/stdlib/SDL_qsort.c",
    "src/stdlib/SDL_stdlib.c",
    "src/stdlib/SDL_string.c",
    "src/stdlib/SDL_strtokr.c",
    "src/thread/SDL_thread.c",
    "src/timer/SDL_timer.c",
    "src/video/SDL_RLEaccel.c",
    "src/video/SDL_blit.c",
    "src/video/SDL_blit_0.c",
    "src/video/SDL_blit_1.c",
    "src/video/SDL_blit_A.c",
    "src/video/SDL_blit_N.c",
    "src/video/SDL_blit_auto.c",
    "src/video/SDL_blit_copy.c",
    "src/video/SDL_blit_slow.c",
    "src/video/SDL_bmp.c",
    "src/video/SDL_clipboard.c",
    "src/video/SDL_egl.c",
    "src/video/SDL_fillrect.c",
    "src/video/SDL_pixels.c",
    "src/video/SDL_rect.c",
    "src/video/SDL_shape.c",
    "src/video/SDL_stretch.c",
    "src/video/SDL_surface.c",
    "src/video/SDL_video.c",
    "src/video/SDL_vulkan_utils.c",
    "src/video/SDL_yuv.c",
    "src/render/SDL_d3dmath.c",
    "src/render/SDL_render.c",
    "src/render/SDL_yuv_sw.c",
    "src/render/software/SDL_blendfillrect.c",
    "src/render/software/SDL_blendline.c",
    "src/render/software/SDL_blendpoint.c",
    "src/render/software/SDL_drawline.c",
    "src/render/software/SDL_drawpoint.c",
    "src/render/software/SDL_render_sw.c",
    "src/render/software/SDL_rotate.c",
    "src/render/software/SDL_triangle.c",
    "src/video/yuv2rgb/yuv_rgb_lsx.c",
    "src/video/yuv2rgb/yuv_rgb_sse.c",
    "src/video/yuv2rgb/yuv_rgb_std.c",
};

const linux_srcs = [_][]const u8{
    "src/core/unix/SDL_poll.c",
    "src/core/linux/SDL_threadprio.c",
    "src/core/linux/SDL_sandbox.c",
    "src/core/linux/SDL_evdev_capabilities.c",
    "src/core/linux/SDL_evdev.c",
    "src/core/linux/SDL_evdev_kbd.c",
    "src/audio/dummy/SDL_dummyaudio.c",
    "src/audio/disk/SDL_diskaudio.c",
    "src/video/dummy/SDL_nullevents.c",
    "src/video/dummy/SDL_nullframebuffer.c",
    "src/video/dummy/SDL_nullvideo.c",
    "src/video/offscreen/SDL_offscreenevents.c",
    "src/video/offscreen/SDL_offscreenframebuffer.c",
    "src/video/offscreen/SDL_offscreenopengles.c",
    "src/video/offscreen/SDL_offscreenvideo.c",
    "src/video/offscreen/SDL_offscreenwindow.c",
    "src/filesystem/unix/SDL_sysfilesystem.c",
    "src/loadso/dlopen/SDL_sysloadso.c",
    "src/locale/unix/SDL_syslocale.c",
    "src/misc/unix/SDL_sysurl.c",
    "src/power/linux/SDL_syspower.c",
    "src/thread/pthread/SDL_syscond.c",
    "src/thread/pthread/SDL_sysmutex.c",
    "src/thread/pthread/SDL_syssem.c",
    "src/thread/pthread/SDL_systhread.c",
    "src/thread/pthread/SDL_systls.c",
    "src/timer/unix/SDL_systimer.c",
    "src/joystick/dummy/SDL_sysjoystick.c",
    "src/joystick/virtual/SDL_virtualjoystick.c",
    "src/haptic/dummy/SDL_syshaptic.c",
    "src/sensor/dummy/SDL_dummysensor.c",
    "src/main/dummy/SDL_dummy_main.c",
    "src/render/opengl/SDL_render_gl.c",
    "src/render/opengl/SDL_shaders_gl.c",
    "src/render/opengles2/SDL_render_gles2.c",
    "src/render/opengles2/SDL_shaders_gles2.c",
};

const bsd_srcs = [_][]const u8{
    "src/core/unix/SDL_poll.c",
    "src/audio/dummy/SDL_dummyaudio.c",
    "src/audio/disk/SDL_diskaudio.c",
    "src/video/dummy/SDL_nullevents.c",
    "src/video/dummy/SDL_nullframebuffer.c",
    "src/video/dummy/SDL_nullvideo.c",
    "src/video/offscreen/SDL_offscreenevents.c",
    "src/video/offscreen/SDL_offscreenframebuffer.c",
    "src/video/offscreen/SDL_offscreenopengles.c",
    "src/video/offscreen/SDL_offscreenvideo.c",
    "src/video/offscreen/SDL_offscreenwindow.c",
    "src/filesystem/unix/SDL_sysfilesystem.c",
    "src/loadso/dlopen/SDL_sysloadso.c",
    "src/locale/unix/SDL_syslocale.c",
    "src/misc/unix/SDL_sysurl.c",
    "src/thread/pthread/SDL_syscond.c",
    "src/thread/pthread/SDL_sysmutex.c",
    "src/thread/pthread/SDL_syssem.c",
    "src/thread/pthread/SDL_systhread.c",
    "src/thread/pthread/SDL_systls.c",
    "src/timer/unix/SDL_systimer.c",
    "src/joystick/dummy/SDL_sysjoystick.c",
    "src/joystick/virtual/SDL_virtualjoystick.c",
    "src/haptic/dummy/SDL_syshaptic.c",
    "src/sensor/dummy/SDL_dummysensor.c",
    "src/main/dummy/SDL_dummy_main.c",
};

const x11_srcs = [_][]const u8{
    "src/video/x11/SDL_x11clipboard.c",
    "src/video/x11/SDL_x11dyn.c",
    "src/video/x11/SDL_x11events.c",
    "src/video/x11/SDL_x11framebuffer.c",
    "src/video/x11/SDL_x11keyboard.c",
    "src/video/x11/SDL_x11messagebox.c",
    "src/video/x11/SDL_x11modes.c",
    "src/video/x11/SDL_x11mouse.c",
    "src/video/x11/SDL_x11opengl.c",
    "src/video/x11/SDL_x11opengles.c",
    "src/video/x11/SDL_x11shape.c",
    "src/video/x11/SDL_x11touch.c",
    "src/video/x11/SDL_x11video.c",
    "src/video/x11/SDL_x11vulkan.c",
    "src/video/x11/SDL_x11window.c",
    "src/video/x11/SDL_x11xfixes.c",
    "src/video/x11/SDL_x11xinput2.c",
    "src/video/x11/edid-parse.c",
};

const windows_srcs = [_][]const u8{
    "src/core/windows/SDL_hid.c",
    "src/core/windows/SDL_immdevice.c",
    "src/core/windows/SDL_windows.c",
    "src/core/windows/SDL_xinput.c",
    "src/audio/winmm/SDL_winmm.c",
    "src/audio/wasapi/SDL_wasapi.c",
    "src/audio/wasapi/SDL_wasapi_win32.c",
    "src/audio/dummy/SDL_dummyaudio.c",
    "src/audio/disk/SDL_diskaudio.c",
    "src/video/windows/SDL_windowsclipboard.c",
    "src/video/windows/SDL_windowsevents.c",
    "src/video/windows/SDL_windowsframebuffer.c",
    "src/video/windows/SDL_windowskeyboard.c",
    "src/video/windows/SDL_windowsmessagebox.c",
    "src/video/windows/SDL_windowsmodes.c",
    "src/video/windows/SDL_windowsmouse.c",
    "src/video/windows/SDL_windowsopengl.c",
    "src/video/windows/SDL_windowsopengles.c",
    "src/video/windows/SDL_windowsshape.c",
    "src/video/windows/SDL_windowsvideo.c",
    "src/video/windows/SDL_windowsvulkan.c",
    "src/video/windows/SDL_windowswindow.c",
    "src/video/dummy/SDL_nullevents.c",
    "src/video/dummy/SDL_nullframebuffer.c",
    "src/video/dummy/SDL_nullvideo.c",
    "src/filesystem/windows/SDL_sysfilesystem.c",
    "src/loadso/windows/SDL_sysloadso.c",
    "src/locale/windows/SDL_syslocale.c",
    "src/misc/windows/SDL_sysurl.c",
    "src/power/windows/SDL_syspower.c",
    "src/thread/generic/SDL_syscond.c",
    "src/thread/windows/SDL_syscond_cv.c",
    "src/thread/windows/SDL_sysmutex.c",
    "src/thread/windows/SDL_syssem.c",
    "src/thread/windows/SDL_systhread.c",
    "src/thread/windows/SDL_systls.c",
    "src/timer/windows/SDL_systimer.c",
    "src/joystick/dummy/SDL_sysjoystick.c",
    "src/joystick/virtual/SDL_virtualjoystick.c",
    "src/haptic/dummy/SDL_syshaptic.c",
    "src/sensor/dummy/SDL_dummysensor.c",
    "src/main/windows/SDL_windows_main.c",
    "src/render/direct3d/SDL_render_d3d.c",
    "src/render/direct3d/SDL_shaders_d3d.c",
    "src/render/direct3d11/SDL_render_d3d11.c",
    "src/render/direct3d11/SDL_shaders_d3d11.c",
    "src/render/direct3d12/SDL_render_d3d12.c",
    "src/render/direct3d12/SDL_shaders_d3d12.c",
};

const macos_srcs = [_][]const u8{
    "src/core/unix/SDL_poll.c",
    "src/file/cocoa/SDL_rwopsbundlesupport.m",
    "src/audio/coreaudio/SDL_coreaudio.m",
    "src/audio/dummy/SDL_dummyaudio.c",
    "src/audio/disk/SDL_diskaudio.c",
    "src/video/cocoa/SDL_cocoaclipboard.m",
    "src/video/cocoa/SDL_cocoaevents.m",
    "src/video/cocoa/SDL_cocoakeyboard.m",
    "src/video/cocoa/SDL_cocoamessagebox.m",
    "src/video/cocoa/SDL_cocoametalview.m",
    "src/video/cocoa/SDL_cocoamodes.m",
    "src/video/cocoa/SDL_cocoamouse.m",
    "src/video/cocoa/SDL_cocoaopengl.m",
    "src/video/cocoa/SDL_cocoaopengles.m",
    "src/video/cocoa/SDL_cocoashape.m",
    "src/video/cocoa/SDL_cocoavideo.m",
    "src/video/cocoa/SDL_cocoavulkan.m",
    "src/video/cocoa/SDL_cocoawindow.m",
    "src/video/dummy/SDL_nullevents.c",
    "src/video/dummy/SDL_nullframebuffer.c",
    "src/video/dummy/SDL_nullvideo.c",
    "src/filesystem/cocoa/SDL_sysfilesystem.m",
    "src/loadso/dlopen/SDL_sysloadso.c",
    "src/locale/macosx/SDL_syslocale.m",
    "src/misc/macosx/SDL_sysurl.m",
    "src/power/macosx/SDL_syspower.c",
    "src/thread/pthread/SDL_syscond.c",
    "src/thread/pthread/SDL_sysmutex.c",
    "src/thread/pthread/SDL_syssem.c",
    "src/thread/pthread/SDL_systhread.c",
    "src/thread/pthread/SDL_systls.c",
    "src/timer/unix/SDL_systimer.c",
    "src/joystick/darwin/SDL_iokitjoystick.c",
    "src/haptic/darwin/SDL_syshaptic.c",
    "src/sensor/dummy/SDL_dummysensor.c",
    "src/main/dummy/SDL_dummy_main.c",
    "src/render/opengl/SDL_render_gl.c",
    "src/render/opengl/SDL_shaders_gl.c",
    "src/render/metal/SDL_render_metal.m",
};

/// Options controlling which SDL2 subsystems are built.
pub const Options = struct {
    /// Build the SDL2main library as well (needed on Windows when the
    /// application relies on SDL providing `main`).
    include_sdl2main: bool = false,

    /// Enable the X11 video driver (Linux and the BSDs).  Requires the X11
    /// headers to be available for the target.  Disable when cross-compiling
    /// to a platform whose X11 headers are not installed on the build host;
    /// the offscreen and dummy video drivers are always built instead.
    enable_x11: bool = true,
};

/// Create a static SDL2 library compiled from source for the given target.
///
/// The returned step is a `*std.Build.Step.Compile` with `.kind == .lib` and
/// `.linkage == .static`.  Its include path (`include`) is registered as the
/// named lazy path "sdl2_include" so consumers can do
/// `exe.root_module.addIncludePath(zsdl2.namedLazyPath("sdl2_include"))`.
pub fn createSdl2(
    b: *Builder,
    target: ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    options: Options,
) *Builder.Step.Compile {
    const os = target.result.os.tag;

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    const lib = b.addLibrary(.{
        .name = "SDL2",
        .root_module = mod,
        .linkage = .static,
        .version = .{ .major = 2, .minor = 32, .patch = 10 },
    });

    const flags = [_][]const u8{
        "-std=gnu11",
        "-O2",
        "-fno-strict-aliasing",
        "-fno-fast-math",
        "-Wno-unused-parameter",
        "-Wno-sign-conversion",
        "-Wno-conversion",
    };

    // SDL2 sources are relative to the package root.
    var sources = std.ArrayListUnmanaged([]const u8).empty;
    defer sources.deinit(b.allocator);

    const append = struct {
        fn f(owner: *Builder, list: *std.ArrayListUnmanaged([]const u8), files: []const []const u8) void {
            for (files) |s| {
                list.append(owner.allocator, s) catch @panic("OOM");
            }
        }
    }.f;

    append(b, &sources, &core_srcs);
    switch (os) {
        .linux => append(b, &sources, &linux_srcs),
        .freebsd, .netbsd, .openbsd, .dragonfly => append(b, &sources, &bsd_srcs),
        .windows => append(b, &sources, &windows_srcs),
        .macos => append(b, &sources, &macos_srcs),
        else => {
            std.debug.panic("zsdl2: unsupported target OS: {s}", .{@tagName(os)});
        },
    }
    if (options.enable_x11 and (os == .linux or os == .freebsd or
        os == .netbsd or os == .openbsd or os == .dragonfly))
    {
        append(b, &sources, &x11_srcs);
    } else if (os == .linux or os == .freebsd or os == .netbsd or
        os == .openbsd or os == .dragonfly)
    {
        mod.addCMacro("ZSDL2_NO_X11", "1");
    }

    mod.addCSourceFiles(.{
        .files = sources.items,
        .flags = &flags,
    });

    mod.addIncludePath(b.path("include"));

    // On the BSDs, X11 headers live in /usr/local/include rather than
    // /usr/include.
    if (options.enable_x11 and (os == .freebsd or os == .netbsd or
        os == .openbsd or os == .dragonfly))
    {
        mod.addIncludePath(.{ .cwd_relative = "/usr/local/include" });
    }

    // System libraries / frameworks per platform.
    switch (os) {
        .linux => {
            mod.linkSystemLibrary("m", .{});
            mod.linkSystemLibrary("pthread", .{});
            mod.linkSystemLibrary("dl", .{});
        },
        .freebsd, .netbsd, .openbsd, .dragonfly => {
            mod.linkSystemLibrary("m", .{});
            mod.linkSystemLibrary("pthread", .{});
        },
        .windows => {
            mod.linkSystemLibrary("kernel32", .{});
            mod.linkSystemLibrary("user32", .{});
            mod.linkSystemLibrary("gdi32", .{});
            mod.linkSystemLibrary("winmm", .{});
            mod.linkSystemLibrary("imm32", .{});
            mod.linkSystemLibrary("ole32", .{});
            mod.linkSystemLibrary("oleaut32", .{});
            mod.linkSystemLibrary("version", .{});
            mod.linkSystemLibrary("uuid", .{});
            mod.linkSystemLibrary("advapi32", .{});
            mod.linkSystemLibrary("setupapi", .{});
            mod.linkSystemLibrary("shell32", .{});
        },
        .macos => {
            mod.linkFramework("Cocoa", .{});
            mod.linkFramework("Carbon", .{});
            mod.linkFramework("IOKit", .{});
            mod.linkFramework("ForceFeedback", .{});
            mod.linkFramework("CoreVideo", .{});
            mod.linkFramework("CoreAudio", .{});
            mod.linkFramework("AudioToolbox", .{});
            mod.linkFramework("AVFoundation", .{});
            mod.linkFramework("Foundation", .{});
        },
        else => {},
    }

    // Expose the include directory as a named lazy path for consumers.
    b.addNamedLazyPath("sdl2_include", b.path("include"));

    return lib;
}

pub fn build(b: *Builder) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const enable_x11 = b.option(bool, "x11", "Enable the X11 video driver") orelse true;

    const lib = createSdl2(b, target, optimize, .{ .enable_x11 = enable_x11 });
    b.installArtifact(lib);

    // Smoke test: only built when explicitly requested via `zig build smoke`.
    const smoke_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    smoke_mod.addCSourceFiles(.{
        .files = &.{"test/smoke.c"},
        .flags = &.{ "-std=gnu11", "-O2" },
    });
    smoke_mod.addIncludePath(b.path("include"));
    smoke_mod.linkLibrary(lib);

    const smoke_exe = b.addExecutable(.{
        .name = "sdl2-smoke",
        .root_module = smoke_mod,
    });
    const install_smoke = b.addInstallArtifact(smoke_exe, .{});
    const smoke_step = b.step("smoke", "Build the SDL2 smoke test");
    smoke_step.dependOn(&install_smoke.step);

    const run_cmd = b.addRunArtifact(smoke_exe);
    run_cmd.step.dependOn(&install_smoke.step);
    const run_step = b.step("run", "Run the SDL2 smoke test");
    run_step.dependOn(&run_cmd.step);
}
