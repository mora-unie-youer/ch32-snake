const Register = @import("mod.zig").Register;

pub const I2C1 = struct {
    const BASE = 0x40005400;

    pub const CTLR1 = Register(BASE + 0x00, u16, packed struct(u16) {
        PE: bool,
        _1: u4,
        ENPEC: bool,
        ENGC: bool,
        NOSTRETCH: bool,
        START: bool,
        STOP: bool,
        ACK: bool,
        POS: bool,
        PEC: bool,
        _2: u2,
        SWRST: bool,
    });

    pub const CTLR2 = Register(BASE + 0x04, u16, packed struct(u16) {
        FREQ: u6,
        _1: u2,
        ITERREN: bool,
        ITEVTEN: bool,
        ITBUFEN: bool,
        DMAEN: bool,
        LAST: bool,
        _2: u3,
    });

    pub const OADDR1 = Register(BASE + 0x08, u16, packed struct(u16) {
        ADD0: bool,
        ADD7_1: u7,
        ADD9_8: u2,
        _: u5,
        ADDMODE: bool,
    });

    pub const OADDR2 = Register(BASE + 0x0c, u16, packed struct(u16) {
        ENDUAL: bool,
        ADD2: u7,
        _: u8,
    });

    pub const DATAR = Register(BASE + 0x10, u16, packed struct(u16) {
        DR: u8,
        _: u8,
    });

    pub const STAR1 = Register(BASE + 0x14, u16, packed struct(u16) {
        SB: bool,
        ADDR: bool,
        BTF: bool,
        ADD10: bool,
        STOPF: bool,
        _1: bool,
        RXNE: bool,
        TXE: bool,
        BERR: bool,
        ARLO: bool,
        AF: bool,
        OVR: bool,
        PECERR: bool,
        _2: u3,
    });

    pub const STAR2 = Register(BASE + 0x18, u16, packed struct(u16) {
        MSL: bool,
        BUSY: bool,
        TRA: bool,
        _1: bool,
        GENCALL: bool,
        _2: u2,
        DUALF: bool,
        PEC: u8,
    });

    pub const CKCFGR = Register(BASE + 0x1c, u16, packed struct(u16) {
        CCR: u12,
        _: u2,
        DUTY: bool,
        FS: bool,
    });
};
