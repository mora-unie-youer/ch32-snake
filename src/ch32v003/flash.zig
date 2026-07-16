const Register = @import("mod.zig").Register;

pub const FLASH = struct {
    const BASE = 0x40022000;

    pub const ACTLR = Register(BASE + 0x00, u32, packed struct(u32) {
        LATENCY: u2,
        _: u30,
    });

    pub const KEYR = Register(BASE + 0x04, u32, u32);
    pub const OBKEYR = Register(BASE + 0x08, u32, u32);

    pub const STATR = Register(BASE + 0x0c, u32, packed struct(u32) {
        BUSY: bool,
        _1: u3,
        WRPRTERR: bool,
        EOP: bool,
        _2: u8,
        MODE: bool,
        LOCK: bool,
        _3: u16,
    });

    pub const CTLR = Register(BASE + 0x10, u32, packed struct(u32) {
        PG: bool,
        SER: bool,
        MER: bool,
        _1: bool,
        OBPG: bool,
        OBER: bool,
        STRT: bool,
        LOCK: bool,
        _2: bool,
        OBWRE: bool,
        ERRIE: bool,
        _3: bool,
        EOPIE: bool,
        _4: u2,
        FLOCK: bool,
        FTPG: bool,
        FTER: bool,
        BUFLOAD: bool,
        BUFRST: bool,
        _: u12,
    });

    pub const ADDR = Register(BASE + 0x14, u32, u32);

    pub const OBR = Register(BASE + 0x1c, u32, packed struct(u32) {
        OBERR: bool,
        RDPRT: bool,
        IWDGSW: bool,
        STOPRST: bool,
        STANDYRST: bool,
        CFGRSTT: u2,
        _1: u3,
        DATA0: u8,
        DATA1: u8,
        _2: u6,
    });

    pub const WPR = Register(BASE + 0x20, u32, u32);
    pub const MODEKEYR = Register(BASE + 0x24, u32, u32);
    pub const BOOT_MODEKEYR = Register(BASE + 0x28, u32, u32);
};
