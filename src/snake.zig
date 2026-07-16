const ch32v003 = @import("ch32v003/mod.zig");

const CORE_SPEED = 48_000_000;
const USART_BAUD_RATE = 115_200;

const SSD1306_I2C_ADDR = 0x3c;
const SSD1306_I2C_CLKRATE = 1_000_000;
const SSD1306_I2C_PRERATE = 2_000_000;
const SSD1306_I2C_TIMEOUT = 100_000;
const SSD1306_I2C_DATA_SIZE = 32;

const SSD1306_WIDTH = 128;
const SSD1306_HEIGHT = 64;
var SSD1306_BUFFER: [SSD1306_WIDTH * SSD1306_HEIGHT / 8]u8 = undefined;

const FLASH = ch32v003.flash.FLASH;
const RCC = ch32v003.rcc.RCC;
const GPIOA = ch32v003.gpio.GPIOA;
const GPIOC = ch32v003.gpio.GPIOC;
const GPIOD = ch32v003.gpio.GPIOD;
const STK = ch32v003.stk.STK;
const I2C1 = ch32v003.i2c.I2C1;
const USART1 = ch32v003.usart.USART1;

const GRID_SIZE = 5;
const GRID_WIDTH = SSD1306_WIDTH / GRID_SIZE;
const GRID_HEIGHT = SSD1306_HEIGHT / GRID_SIZE;

const Position = packed struct {
    x: i6,
    y: i5,
};

var next_rand: usize = 1;
fn rand() usize {
    next_rand = next_rand * 1103515243 + 12345;
    return (next_rand / 65536) % 32768;
}

var apple: Position = undefined;
var direction: Position = undefined;
var ticked_direction: Position = undefined;
var snake: [GRID_WIDTH * GRID_HEIGHT]Position = undefined;
var snake_length: usize = 0;

export fn USART1_IRQHandler_impl() void {
    const data = USART1.DATAR.VR.DR;
    const ch: u8 = @intCast(data);

    switch (ch) {
        'r' => init(),
        'e' => if (ticked_direction.y != 1) {
            direction = .{ .x = 0, .y = -1 };
        },
        'd' => if (ticked_direction.y != -1) {
            direction = .{ .x = 0, .y = 1 };
        },
        's' => if (ticked_direction.x != 1) {
            direction = .{ .x = -1, .y = 0 };
        },
        'f' => if (ticked_direction.x != -1) {
            direction = .{ .x = 1, .y = 0 };
        },
        else => {},
    }

    usart_puts("Received\r\n");
}

export fn main() noreturn {
    // System init of CH32V003
    ch32v003_init();

    // Init USART
    usart_init(USART_BAUD_RATE);
    usart_puts("Hello, world!\r\n");

    // Init SSD1306 on I2C
    ssd1306_i2c_init();

    // Init SSD1306 (retry if failed, as there can be I2C error on first tries)
    while (true) {
        ssd1306_init() catch continue;
        break;
    }

    // Setup D0 as output pin
    // GPIOD.CFGLR.NR.p0.MODE = .OUT_10MHZ;
    // GPIOD.CFGLR.NR.p0.CNF.OUT = .PP;
    // GPIOD.BSHR.VR.BS0 = true;

    init();
    while (true) {
        delay_ms(100);
        tick();
        ssd1306_screen_reset();
        render_snake();
        render_apple_cell(@intCast(apple.x), @intCast(apple.y));
        ssd1306_render() catch {};
    }
}

fn init() void {
    direction = .{ .x = 1, .y = 0 };
    ticked_direction = .{ .x = 1, .y = 0 };
    snake[0] = .{ .x = GRID_WIDTH / 2, .y = GRID_HEIGHT / 2 };
    snake[1] = .{ .x = GRID_WIDTH / 2 - 1, .y = GRID_HEIGHT / 2 };
    snake_length = 2;
    generate_apple();
}

fn generate_apple() void {
    generate: while (true) {
        const x = rand() % GRID_WIDTH;
        const y = rand() % GRID_HEIGHT;
        apple = .{ .x = @intCast(x), .y = @intCast(y) };

        for (0..snake_length) |i| {
            const cell = snake[i];
            if (cell.x == apple.x and cell.y == apple.y) {
                continue :generate;
            }
        }

        break;
    }
}

fn tick() void {
    var prev: Position = snake[0];
    var next: Position = snake[0];
    next.x = @mod(next.x + direction.x, GRID_WIDTH);
    next.y = @mod(next.y + direction.y, GRID_HEIGHT);

    for (0..snake_length) |i| {
        prev = snake[i];
        snake[i] = next;
        next = prev;
    }

    if (snake[0].x == apple.x and snake[0].y == apple.y) {
        snake[snake_length] = next;
        snake_length += 1;
        generate_apple();
    }

    // Checking for intersection with itself
    for (1..snake_length) |i| {
        if (snake[0].x == snake[i].x and snake[0].y == snake[i].y) {
            init();
            return;
        }
    }

    ticked_direction = direction;
}

fn render_snake() void {
    for (0..snake_length) |i| {
        const cell = snake[i];
        render_snake_cell(@intCast(cell.x), @intCast(cell.y));
    }
}

fn render_apple_cell(cx: usize, cy: usize) void {
    ssd1306_set_pixel(GRID_SIZE * cx + 2, GRID_SIZE * cy + 2, true);
}

fn render_snake_cell(cx: usize, cy: usize) void {
    for (GRID_SIZE * cy + 1..GRID_SIZE * (cy + 1) - 1) |y| {
        for (GRID_SIZE * cx + 1..GRID_SIZE * (cx + 1) - 1) |x| {
            ssd1306_set_pixel(x, y, true);
        }
    }
}

fn ch32v003_init() void {
    // Setup internal clock
    RCC.CFGR0.NR.HPRE = 0b0000;
    RCC.CFGR0.NR.PLLSRC = false;
    RCC.CTLR.NR.HSION = true;
    RCC.CTLR.NR.CSSON = true;
    RCC.CTLR.NR.PLLON = true;
    while (!RCC.CTLR.VR.PLLRDY) {}
    RCC.CFGR0.NR.SW = .PLL;
    while (RCC.CFGR0.VR.SWS != .PLL) {}

    // Setup system tick clock
    STK.CTLR.NR.STE = true;
    // NOTE: enable when PLL is not enabled
    // STK.CTLR.STCLK = true;

    // Setup flash latency
    FLASH.ACTLR.NR.LATENCY = 0b01;
}

fn delay_ticks(ticks: usize) void {
    const start = STK.CNT.VI.*;
    while (STK.CNT.VI.* - start < ticks) {}
}

fn delay_ms(ms: usize) void {
    return delay_ticks(ms * (CORE_SPEED / 8000));
}

fn usart_init(baud_rate: usize) void {
    // USART is connected on GPIO D line
    RCC.APB2PCENR.NR.IOPDEN = true;
    RCC.APB2PCENR.NR.USART1EN = true;

    // D5 is TX, D6 is RX
    GPIOD.CFGLR.NR.p5.MODE = .OUT_10MHZ;
    GPIOD.CFGLR.NR.p5.CNF.OUT = .PP_AF;
    GPIOD.CFGLR.NR.p6.MODE = .IN;
    GPIOD.CFGLR.NR.p6.CNF.IN = .PUPD;

    // Configure USART
    USART1.CTLR1.NR.RE = true;
    USART1.CTLR1.NR.TE = true;
    USART1.CTLR1.NR.PS = false;
    USART1.CTLR1.NR.M = false;
    USART1.CTLR2.NR.STOP = 0b00;

    // Enable interrupts on data recieve
    const IENR2: *volatile u32 = @ptrFromInt(0xe000e104);
    IENR2.* |= 1;
    USART1.CTLR1.NR.RXNEIE = true;

    // Set up BRR based on baud rate
    const brr: u16 = @intCast((CORE_SPEED + baud_rate / 2) / baud_rate);
    USART1.BRR.NR.DIV_FRACTION = @intCast(brr & 0b1111);
    USART1.BRR.NR.DIV_MANTISSA = @intCast(brr >> 4);

    // Enable USART
    USART1.CTLR1.NR.UE = true;
}

fn usart_putc(ch: u8) void {
    while (!USART1.STATR.VR.TC) {}
    USART1.DATAR.VR.DR = ch;
}

fn usart_puts(s: []const u8) void {
    for (s) |ch| usart_putc(ch);
}

const SSD1306_I2C_Error = error{
    BusyTimeout,
    MasterModeTimeout,
    AddressTimeout,
    SendTimeout,
    CompleteTimeout,
};

fn ssd1306_i2c_init() void {
    // I2C is connected on GPIO C line
    RCC.APB2PCENR.NR.AFIOEN = true;
    RCC.APB2PCENR.NR.IOPCEN = true;
    RCC.APB1PCENR.NR.I2C1EN = true;

    // C1 is SDA, C2 is SCL
    GPIOC.CFGLR.NR.p1.MODE = .OUT_10MHZ;
    GPIOC.CFGLR.NR.p1.CNF.OUT = .OD_AF;
    GPIOC.CFGLR.NR.p2.MODE = .OUT_10MHZ;
    GPIOC.CFGLR.NR.p2.CNF.OUT = .OD_AF;

    // Reset I2C
    ssd1306_i2c_reset();
}

fn ssd1306_i2c_reset() void {
    // Reset I2C
    RCC.APB1PRSTR.VR.I2C1RST = true;
    RCC.APB1PRSTR.VR.I2C1RST = false;

    // Set frequency
    I2C1.CTLR2.NR.FREQ = @intCast(CORE_SPEED / SSD1306_I2C_PRERATE);
    // I2C1.CKCFGR.NR.CCR = @intCast(CORE_SPEED / (3 * SSD1306_I2C_CLKRATE));
    I2C1.CKCFGR.NR.CCR = @intCast(CORE_SPEED / (25 * SSD1306_I2C_CLKRATE));
    I2C1.CKCFGR.NR.DUTY = true;
    I2C1.CKCFGR.NR.FS = true;

    // Enable I2C (ACK mode)
    I2C1.CTLR1.NR.PE = true;
    I2C1.CTLR1.NR.ACK = true;
}

fn ssd1306_i2c_error(err: SSD1306_I2C_Error) SSD1306_I2C_Error {
    usart_puts("SSD1306 I2C error: ");
    usart_puts(@errorName(err));
    usart_putc('\n');
    ssd1306_i2c_reset();
    return err;
}

fn ssd1306_i2c_send(packet: []const u8) SSD1306_I2C_Error!void {
    var timeout: usize = undefined;
    var star1: I2C1.STAR1.Register = undefined;
    var star2: I2C1.STAR2.Register = undefined;

    // I2C must not be busy
    timeout = SSD1306_I2C_TIMEOUT;
    while (timeout > 0 and I2C1.STAR2.VR.BUSY) : (timeout -= 1) {}
    if (timeout == 0) return ssd1306_i2c_error(error.BusyTimeout);

    // Start I2C event
    I2C1.CTLR1.NR.START = true;

    // I2C must be in master mode
    timeout = SSD1306_I2C_TIMEOUT;
    while (timeout > 0) : (timeout -= 1) {
        star1 = I2C1.STAR1.VR.*;
        star2 = I2C1.STAR2.VR.*;
        if (star2.BUSY and star2.MSL and star1.SB) break;
    }
    if (timeout == 0) return ssd1306_i2c_error(error.MasterModeTimeout);

    // Write I2C address
    I2C1.DATAR.NR.DR = SSD1306_I2C_ADDR << 1;

    // I2C address must be received
    timeout = SSD1306_I2C_TIMEOUT;
    while (timeout > 0) : (timeout -= 1) {
        star1 = I2C1.STAR1.VR.*;
        star2 = I2C1.STAR2.VR.*;
        if (star2.BUSY and star2.MSL and star2.TRA and star1.ADDR and star1.TXE) break;
    }
    if (timeout == 0) return ssd1306_i2c_error(error.AddressTimeout);

    // Send data byte by byte
    for (packet) |x| {
        timeout = SSD1306_I2C_TIMEOUT;
        while (timeout > 0 and !I2C1.STAR1.VR.TXE) : (timeout -= 1) {}
        if (timeout == 0) return ssd1306_i2c_error(error.SendTimeout);
        I2C1.DATAR.VR.DR = x;
    }

    // Wait for I2C transaction be completed
    timeout = SSD1306_I2C_TIMEOUT;
    while (timeout > 0) : (timeout -= 1) {
        star1 = I2C1.STAR1.VR.*;
        star2 = I2C1.STAR2.VR.*;
        if (star2.BUSY and star2.MSL and star1.BTF and star1.TXE) break;
    }
    if (timeout == 0) return ssd1306_i2c_error(error.CompleteTimeout);

    // Stop I2C event
    I2C1.CTLR1.NR.STOP = true;
}

const Command = struct {
    pub const ChangePump = 0x8d; // A[7:0]

    pub const SetContrast: u8 = 0x81; // A[7:0]
    pub const DisplayOn: u8 = 0xa4;
    pub const DisplayOnAll: u8 = 0xa5;
    pub const NormalDisplay: u8 = 0xa6;
    pub const InverseDisplay: u8 = 0xa7;
    pub const DisableDisplay: u8 = 0xae;
    pub const EnableDisplay: u8 = 0xaf;

    pub const SetLowerColumn: u8 = 0x00; // X[3:0]
    pub const SetHigherColumn: u8 = 0x10; // X[3:0]

    pub const SetMemoryMode: u8 = 0x20; // A[1:0]
    pub const MemoryMode = enum(u2) { Horizontal = 0b00, Vertical = 0b01, Page = 0b10, _ };

    pub const SetColumnAddress = 0x21; // A[6:0], B[6:0]
    pub const SetPageAddress = 0x22; // A[2:0], B[2:0]
    pub const SetPageStart = 0xb0; // X[2:0]

    pub const SetDisplayStartLine = 0x40; // X[5:0]
    pub const SetSegmentRemap = 0xa0; // X[0]
    pub const SetMultiplexRatio = 0xa8; // A[5:0]
    pub const SetComScanDirection = 0xc8; // X[3]
    pub const SetDisplayOffset = 0xd3; // A[5:0]

    pub const SetDisplayClockDiv = 0xd5; // A[7:0]
    pub const SetPreCharge = 0xd9; // A[7:0]
    pub const SetComConfiguration = 0xda; // A[5:4]

    pub const SetVComhDeselect = 0xdb; // A[6:4]
    pub const NoOperation = 0xe3;
};

fn ssd1306_i2c_command(command: u8) SSD1306_I2C_Error!void {
    return ssd1306_i2c_send(&.{ 0x00, command });
}

fn ssd1306_i2c_data(data: []u8) SSD1306_I2C_Error!void {
    var packet: [SSD1306_I2C_DATA_SIZE + 1]u8 = undefined;
    packet[0] = 0x40;
    @memcpy(packet[1..], data);
    return ssd1306_i2c_send(packet[0 .. data.len + 1]);
}

fn ssd1306_init() SSD1306_I2C_Error!void {
    // Init display
    // zig fmt: off
    const init_commands = [_]u8{
        Command.DisableDisplay,

        Command.SetDisplayClockDiv, 0x80,
        Command.SetMultiplexRatio, 0x3f,
        Command.SetDisplayOffset, 0x00,
        Command.SetDisplayStartLine,
        Command.ChangePump, 0x14,
        Command.SetMemoryMode, @intFromEnum(Command.MemoryMode.Horizontal),
        Command.SetSegmentRemap | 0x1,
        Command.SetComScanDirection,
        Command.SetComConfiguration, 0x12,
        Command.SetContrast, 0x8f,
        Command.SetPreCharge, 0xf1,
        Command.SetVComhDeselect, 0x40,
        Command.DisplayOn,
        Command.NormalDisplay,

        Command.EnableDisplay,

        Command.SetColumnAddress, 0x00, SSD1306_WIDTH - 1,
        Command.SetPageAddress, 0, 7,
    };
    // zig fmt: on
    for (init_commands) |cmd| try ssd1306_i2c_command(cmd);

    // Init display buffer
    ssd1306_screen_reset();

    // Render display buffer
    try ssd1306_render();
}

fn ssd1306_screen_reset() void {
    for (&SSD1306_BUFFER) |*x| x.* = 0x00;
}

fn ssd1306_render() SSD1306_I2C_Error!void {
    var i: usize = 0;
    while (i < SSD1306_BUFFER.len) : (i += SSD1306_I2C_DATA_SIZE) {
        try ssd1306_i2c_data(SSD1306_BUFFER[i .. i + SSD1306_I2C_DATA_SIZE]);
    }
}

fn ssd1306_get_pixel(x: usize, y: usize) bool {
    if (x >= SSD1306_WIDTH and y >= SSD1306_HEIGHT) return false;
    const address = y / 8 * SSD1306_WIDTH + x;
    const shift: u3 = @intCast(y & 0b111);
    return (SSD1306_BUFFER[address] & (@as(u8, 1) << shift)) != 0;
}

fn ssd1306_set_pixel(x: usize, y: usize, value: bool) void {
    if (x >= SSD1306_WIDTH and y >= SSD1306_HEIGHT) return;

    const address = y / 8 * SSD1306_WIDTH + x;
    const shift: u3 = @intCast(y & 0b111);
    if (value) {
        SSD1306_BUFFER[address] |= (@as(u8, 1) << shift);
    } else {
        SSD1306_BUFFER[address] &= ~(@as(u8, 1) << shift);
    }
}

fn ssd1306_toggle_pixel(x: usize, y: usize) void {
    if (x >= SSD1306_WIDTH and y >= SSD1306_HEIGHT) return;
    const address = y / 8 * SSD1306_WIDTH + x;
    const shift: u3 = @intCast(y & 0b111);
    SSD1306_BUFFER[address] ^= (@as(u8, 1) << shift);
}
