#![no_std]
#![no_main]

use cortex_m_rt::entry;
use panic_halt as _; // Halts on panic
use stm32f4xx_hal::{
    pac,
    prelude::*,
};

#[entry]
fn main() -> ! {
    // Get peripherals
    let dp = pac::Peripherals::take().unwrap();

    // Set up the system clock
    let rcc = dp.RCC.constrain();
    let _clocks = rcc.cfgr.sysclk(84.MHz()).freeze();

    // Get GPIOA
    let gpioa = dp.GPIOA.split();

    // Configure PA5 (Nucleo onboard LED)
    let mut led = gpioa.pa5.into_push_pull_output();

    // Blink loop
    loop {
        led.toggle();
        cortex_m::asm::delay(10_000_000); // Adjust delay
    }
}
