const Register = @import("mod.zig").Register;

pub const USART1 = struct {
    const BASE = 0x40013800;

    pub const STATR = Register(BASE + 0x00, u32, packed struct(u32) {
        PE: bool,
        FE: bool,
        NE: bool,
        ORE: bool,
        IDLE: bool,
        RXNE: bool,
        TC: bool,
        TXE: bool,
        LBD: bool,
        CTS: bool,
        _: u22,
    });

    pub const DATAR = Register(BASE + 0x04, u32, packed struct(u32) {
        DR: u9,
        _: u23,
    });

    pub const BRR = Register(BASE + 0x08, u32, packed struct(u32) {
        DIV_FRACTION: u4,
        DIV_MANTISSA: u12,
        _: u16,
    });

    pub const CTLR1 = Register(BASE + 0x0c, u32, packed struct(u32) {
        SBK: bool,
        RWU: bool,
        RE: bool,
        TE: bool,
        IDLEIE: bool,
        RXNEIE: bool,
        TCIE: bool,
        TXEIE: bool,
        PEIE: bool,
        PS: bool,
        PCE: bool,
        WAKE: bool,
        M: bool,
        UE: bool,
        _: u18,
    });

    pub const CTLR2 = Register(BASE + 0x10, u32, packed struct(u32) {
        ADDR: u4,
        _1: bool,
        LBDL: bool,
        LBDIE: bool,
        _2: bool,
        LBCL: bool,
        CPHA: bool,
        CPOL: bool,
        CLKEN: bool,
        STOP: u2,
        LINEN: bool,
        _3: u17,
    });

    pub const CTLR3 = Register(BASE + 0x14, u32, packed struct(u32) {
        EIE: bool,
        IREN: bool,
        IRLP: bool,
        HDSEL: bool,
        NACK: bool,
        SCEN: bool,
        DMAR: bool,
        DMAT: bool,
        RTSE: bool,
        CTSE: bool,
        CTSIE: bool,
        _: u21,
    });

    pub const GPR = Register(BASE + 0x18, u32, packed struct(u32) {
        PSC: u8,
        GT: u8,
        _: u16,
    });
};
