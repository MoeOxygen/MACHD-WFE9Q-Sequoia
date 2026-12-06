#pragma once
#include <stdint.h>

// The two non-negative weights sum to 2^32. The signed weighted sum
// therefore stays in int64_t even when both input samples are INT32_MIN.
inline int32_t interpolateSample(int32_t first, int32_t next, uint32_t fraction) {
    const int64_t right = fraction;
    const int64_t left = (1LL << 32) - right;
    return static_cast<int32_t>((left * first + right * next) >> 32);
}
