#ifndef KERN_TGL_PANEL_CLOCK_HPP
#define KERN_TGL_PANEL_CLOCK_HPP
#include "kern_xelp_combo_clock.hpp"

namespace TGLPanelClock {
enum Outcome : uint32_t {
    AlreadyRunning, Enabled, PowerUnavailable, BufferInactive, PLLNotReady, ClockWriteNotLatched
};

struct Result {
    Outcome outcome;
    uint32_t before = 0xffffffff, pll = 0xffffffff, after = 0xffffffff;
};

template<class Read, class Write>
Result enableAtTrainingPattern1(Read read, Write write) {
    const auto main = read(0x45404);
    const auto ddi = read(0x45454);
    if (main == 0xffffffff || ddi == 0xffffffff || (main & 3U) != 3 || (ddi & 3U) != 3)
        return {PowerUnavailable};

    const auto buffer = read(0x64000);
    if (buffer == 0xffffffff)
        return {BufferInactive};
    const bool active = buffer & (1U << 31);

    constexpr uint32_t muxRegister = 0x164280;
    const XELPComboClock::Port port(0);
    const auto mux = read(muxRegister);
    if (mux == 0xffffffff)
        return {active ? PowerUnavailable : BufferInactive};

    XELPComboClock::PLL pll;
    const auto selected = (mux >> port.clockShift) & 3U;
    if (selected >= 2 || !XELPComboClock::PLL::resolve(selected, pll))
        return {active ? PLLNotReady : BufferInactive, mux};

    const auto enable = read(pll.enable);
    // TPS1 may precede native buffer enable. Record the clock state for
    // that case, leaving any writes to the native enableClocks path.
    if (!active)
        return {BufferInactive, mux, enable, mux};
    if (enable == 0xffffffff || (enable & 0xcc000000U) != 0xcc000000U)
        return {PLLNotReady, mux, enable};
    if (!(mux & port.clockOff))
        return {AlreadyRunning, mux, enable, mux};

    // The native transaction has selected a locked PLL and enabled the A
    // buffer. Complete only the clock-on operation for this trained port.
    write(muxRegister, mux & ~port.clockOff);
    const auto after = read(muxRegister);
    const bool running = after == (mux & ~port.clockOff);
    return {running ? Enabled : ClockWriteNotLatched, mux, enable, after};
}
}
#endif
