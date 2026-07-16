const std = @import("std");

pub fn Register(comptime ADDR: usize, comptime I: type, comptime R: type) type {
    comptime {
        const assert = @import("std").debug.assert;
        assert(@bitSizeOf(I) == @bitSizeOf(R));
    }

    return struct {
        pub const Integer = I;
        pub const Register = R;

        /// Non-volatile pointer to integer
        pub const NI: *I = @ptrFromInt(ADDR);

        /// Volatile pointer to integer
        pub const VI: *volatile I = @ptrFromInt(ADDR);

        /// Non-volatile pointer to register
        pub const NR: *R = @ptrFromInt(ADDR);

        /// Volatile pointer to register
        pub const VR: *volatile R = @ptrFromInt(ADDR);
    };
}

pub const flash = @import("flash.zig");
pub const gpio = @import("gpio.zig");
pub const i2c = @import("i2c.zig");
pub const rcc = @import("rcc.zig");
pub const stk = @import("stk.zig");
pub const usart = @import("usart.zig");
