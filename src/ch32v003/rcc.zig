const Register = @import("mod.zig").Register;

pub const RCC = struct {
    const BASE = 0x40021000;

    pub const CTLR = Register(BASE + 0x00, u32, packed struct(u32) {
        HSION: bool,
        HSIRDY: bool,
        _1: bool,
        HSITRIM: u5,
        HSICAL: u8,
        HSEON: bool,
        HSERDY: bool,
        HSEBYP: bool,
        CSSON: bool,
        _2: u4,
        PLLON: bool,
        PLLRDY: bool,
        _3: u6,
    });

    pub const CFGR0 = Register(BASE + 0x04, u32, packed struct(u32) {
        const Clock = enum(u2) { HSI, HSE, PLL };
        SW: Clock,
        SWS: Clock,
        HPRE: u4,
        _1: u3,
        ADCPRE: u5,
        PLLSRC: bool,
        _2: u7,
        MCO: u3,
        _3: u5,
    });

    pub const INTR = Register(BASE + 0x08, u32, packed struct(u32) {
        LSIRDYF: bool,
        _1: bool,
        HSIRDYF: bool,
        HSERDYF: bool,
        PLLRDYF: bool,
        _2: u2,
        CSSF: bool,
        LSIRDYIE: bool,
        _3: bool,
        HSIRDYIE: bool,
        HSERDYIE: bool,
        PLLRDYIE: bool,
        _4: u3,
        LSIRDYC: bool,
        _5: bool,
        HSIRDYC: bool,
        HSERDYC: bool,
        PLLRDYC: bool,
        _6: u2,
        CSSC: bool,
        _7: u8,
    });

    pub const APB2PRSTR = Register(BASE + 0x0c, u32, packed struct(u32) {
        AFIORST: bool,
        _1: bool,
        IOPARST: bool,
        _2: bool,
        IOPCRST: bool,
        IOPDRST: bool,
        _3: u3,
        ADC1RST: bool,
        _4: bool,
        TIM1RST: bool,
        SPI1RST: bool,
        _5: bool,
        USART1RST: bool,
        _6: u17,
    });

    pub const APB1PRSTR = Register(BASE + 0x10, u32, packed struct(u32) {
        TIM2RST: bool,
        _1: u10,
        WWDGRST: bool,
        _2: u9,
        I2C1RST: bool,
        _3: u6,
        PWRRST: bool,
        _4: u3,
    });

    pub const AHBPCENR = Register(BASE + 0x14, u32, packed struct(u32) {
        DMA1EN: bool,
        _1: bool,
        SRAMEN: bool,
        _2: u29,
    });

    pub const APB2PCENR = Register(BASE + 0x18, u32, packed struct(u32) {
        AFIOEN: bool,
        _1: bool,
        IOPAEN: bool,
        _2: bool,
        IOPCEN: bool,
        IOPDEN: bool,
        _3: u3,
        ADC1EN: bool,
        _4: bool,
        TIM1EN: bool,
        SPI1EN: bool,
        _5: bool,
        USART1EN: bool,
        _6: u17,
    });

    pub const APB1PCENR = Register(BASE + 0x1c, u32, packed struct(u32) {
        TIM2EN: bool,
        _1: u10,
        WWDGEN: bool,
        _2: u9,
        I2C1EN: bool,
        _3: u6,
        PWREN: bool,
        _4: u3,
    });

    pub const RSTSCKR = Register(BASE + 0x24, u32, packed struct(u32) {
        LSION: bool,
        LSIRDY: bool,
        _1: u22,
        RMVF: bool,
        _2: bool,
        PINRSTF: bool,
        PORRSTF: bool,
        SFTRSTF: bool,
        IWDGRSTF: bool,
        WWDGRSTF: bool,
        LPWRRSTF: bool,
    });
};
