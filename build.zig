const std = @import("std");

pub fn build(b: *std.Build) void {
    const optimization = std.builtin.OptimizeMode.ReleaseSmall;

    const elf = b.addExecutable(.{
        .name = "hello-ch32v003.elf",
        .root_source_file = b.path("src/main.zig"),
        .target = b.resolveTargetQuery(.{
            .os_tag = .freestanding,
            .abi = .none,

            .cpu_arch = .riscv32,
            .cpu_model = .{ .explicit = &std.Target.riscv.cpu.generic_rv32 },
            .cpu_features_add = std.Target.riscv.featureSet(&.{ .c, .e, .forced_atomics }),
            .cpu_features_sub = std.Target.riscv.featureSet(&.{}),
        }),
        .optimize = optimization,
        .strip = false,
    });
    elf.addAssemblyFile(b.path("src/ch32v003/boot.S"));
    elf.addCSourceFile(.{ .file = b.path("src/ch32v003/interrupt.c"), .flags = &.{} });
    elf.setLinkerScript(b.path("src/ch32v003/linker.ld"));
    b.installArtifact(elf);

    const binary = b.addObjCopy(elf.getEmittedBin(), .{ .format = .bin });
    binary.step.dependOn(&elf.step);

    const install_binary = b.addInstallBinFile(binary.getOutput(), "hello-ch32v003.bin");
    b.default_step.dependOn(&install_binary.step);
}
