const Register = @import("mod.zig").Register;

pub const STK = struct {
    const BASE = 0xE000F000;

    pub const CTLR = Register(BASE + 0x00, u32, packed struct(u32) {
        STE: bool,
        STIE: bool,
        STCLK: bool,
        STRE: bool,
        _: u27,
        SWIE: bool,
    });

    pub const SR = Register(BASE + 0x04, u32, packed struct(u32) {
        CNTIF: bool,
        _: u31,
    });

    pub const CNT = Register(BASE + 0x08, u32, u32);
    pub const CMP = Register(BASE + 0x10, u32, u32);
};
