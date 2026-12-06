#pragma once

#include <stdint.h>

namespace TGLEDPPanelRate {

// Follow the eDP supported-rates table (200 kbit/s per entry unit).
// Returning NoIndex keeps the native transaction for other receiver modes.
constexpr uint8_t NoIndex = 0xff;
constexpr unsigned RatesSize = 16;

inline uint8_t hbr2RateIndex(const uint8_t *data) {
	uint8_t index = NoIndex;
	for (unsigned i = 0, previous = 0; i < RatesSize / 2; ++i) {
		const auto units = unsigned(data[2 * i]) | (unsigned(data[2 * i + 1]) << 8);
		if (!units) break;
		if (units <= previous) return NoIndex;
		previous = units;
		if (units == 27000) index = i;
	}
	return index;
}

inline bool startsTraining(uint32_t address) {
	return address == 0x100 || address == 0x101 || address == 0x115;
}

template <class Write, class Delay>
uint32_t setSinkD0(Write write, Delay delay) {
	// DP_SET_POWER for a DPCD 1.4 sink. Mirror i915's bounded
	// retries on AUX failure while the receiver is coming up.
	uint32_t result = 0;
	for (unsigned attempt = 0; attempt < 3; ++attempt) {
		if (attempt) delay();
		uint8_t d0 = 1;
		result = write(0x600, &d0, sizeof(d0));
		if (!result) break;
	}
	return result;
}

struct WorkingLink {
	bool tableMode {};
	bool tableFraming {};
	bool synchronized {};
	uint8_t hbr2Index {NoIndex};

	void read(uint32_t address, const uint8_t *data, uint32_t size) {
		switch (address) {
		case 0:
			if (size >= 3) tableMode = data[0] == 0x14 && !data[1] && (data[2] & 0x1f) == 4;
			break;
		case 0x10:
			if (size == RatesSize) hbr2Index = hbr2RateIndex(data);
			break;
		case 0x100:
			if (size >= 2) tableFraming = !data[0] && data[1] == 0x84;
			break;
		case 0x202:
			if (size >= 2) synchronized = (data[0] & 0x77) == 0x77 && (data[1] & 0x77) == 0x77;
			break;
		}
	}

	uint8_t index() const {
		return tableMode && tableFraming && synchronized ? hbr2Index : NoIndex;
	}
};

template <class Write>
uint32_t select(Write write, uint8_t index, uint8_t framing) {
	// eDP 1.4 uses LANE_COUNT_SET and LINK_RATE_SET separately. Keep
	// DP_LINK_BW_SET untouched after the caller verifies it is already zero.
	const auto result = write(0x101, &framing, sizeof(framing));
	return result ? result : write(0x115, &index, sizeof(index));
}

}
