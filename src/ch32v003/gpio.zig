const Register = @import("mod.zig").Register;

fn GPIO(comptime ADDR: usize) type {
    return struct {
        const BASE = ADDR;

        pub const CFGLR = Register(BASE + 0x00, u32, packed struct(u32) {
            const Mode = enum(u2) { IN = 0b00, OUT_10MHZ = 0b01, OUT_2MHZ = 0b10, OUT_50MHZ = 0b11 };
            const CNF_IN = enum(u2) { ANALOG = 0b00, FLOATING = 0b01, PUPD = 0b10 };
            const CNF_OUT = enum(u2) { PP = 0b00, OD = 0b01, PP_AF = 0b10, OD_AF = 0b11 };
            const CNF = packed union { IN: CNF_IN, OUT: CNF_OUT };
            const Port = packed struct(u4) { MODE: Mode, CNF: CNF };
            p0: Port,
            p1: Port,
            p2: Port,
            p3: Port,
            p4: Port,
            p5: Port,
            p6: Port,
            p7: Port,
        });

        pub const INDR = Register(BASE + 0x08, u32, packed struct(u32) {
            IDR0: bool,
            IDR1: bool,
            IDR2: bool,
            IDR3: bool,
            IDR4: bool,
            IDR5: bool,
            IDR6: bool,
            IDR7: bool,
            _: u24,
        });

        pub const OUTDR = Register(BASE + 0x0c, u32, packed struct(u32) {
            ODR0: bool,
            ODR1: bool,
            ODR2: bool,
            ODR3: bool,
            ODR4: bool,
            ODR5: bool,
            ODR6: bool,
            ODR7: bool,
            _: u24,
        });

        pub const BSHR = Register(BASE + 0x10, u32, packed struct(u32) {
            BS0: bool,
            BS1: bool,
            BS2: bool,
            BS3: bool,
            BS4: bool,
            BS5: bool,
            BS6: bool,
            BS7: bool,
            _1: u8,
            BR0: bool,
            BR1: bool,
            BR2: bool,
            BR3: bool,
            BR4: bool,
            BR5: bool,
            BR6: bool,
            BR7: bool,
            _2: u8,
        });

        pub const BCR = Register(BASE + 0x14, u32, packed struct(u32) {
            BR0: bool,
            BR1: bool,
            BR2: bool,
            BR3: bool,
            BR4: bool,
            BR5: bool,
            BR6: bool,
            BR7: bool,
            _2: u24,
        });

        pub const LCKR = Register(BASE + 0x18, u32, packed struct(u32) {
            LCK0: bool,
            LCK1: bool,
            LCK2: bool,
            LCK3: bool,
            LCK4: bool,
            LCK5: bool,
            LCK6: bool,
            LCK7: bool,
            LCKK: bool,
            _: u23,
        });
    };
}

pub const GPIOA = GPIO(0x40010800);
pub const GPIOC = GPIO(0x40011000);
pub const GPIOD = GPIO(0x40011400);
