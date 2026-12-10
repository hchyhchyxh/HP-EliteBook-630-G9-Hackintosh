#ifndef KERN_DISPLAY13_HDMI2_HPP
#define KERN_DISPLAY13_HDMI2_HPP

#include <stdint.h>

namespace Display13HDMI2 {
constexpr uint64_t NativeLimit = 300000000;
constexpr uint64_t ScramblingThreshold = 340000000;
constexpr uint64_t TrialLimit = 594000000;
constexpr uint32_t SourceControl = (1U << 4) | 1U;
constexpr uint8_t SinkVersion = 0x01;
constexpr uint8_t SinkConfig = 0x20;
constexpr uint8_t SinkHighRate = 3;

// A simple indexed read of either supported SCDC register needs the same
// hardware-ready polling as the donor's indexed EDID read.
inline bool pollIndexedRead(uint32_t sendType,uint32_t replyType,uint32_t replyAddress,
                            uint32_t commFlags,uint8_t subAddress,uint32_t replyBytes) {
    return !sendType && replyType==1 && replyAddress==0xa8 && commFlags==2 &&
        replyBytes==1 && (subAddress==SinkVersion || subAddress==SinkConfig);
}

// CTA HDMI Forum VSDB: version, max TMDS character rate in 5 MHz
// units, then SCDC presence. Reject incomplete or corrupt blocks.
inline uint64_t sinkLimit(const uint8_t (&cta)[128]) {
    uint8_t sum = 0;
    for (const auto byte : cta) sum += byte;
    const unsigned end = cta[2];
    if (sum || cta[0] != 2 || cta[1] < 3 || end < 4 || end > 127) return 0;
    uint64_t limit = 0;
    for (unsigned pos = 4; pos < end;) {
        const auto header = cta[pos++];
        const unsigned length = header & 31;
        if (length > end - pos) return 0;
        if ((header >> 5) == 3 && length >= 6 && cta[pos] == 0xd8 &&
            cta[pos+1] == 0x5d && cta[pos+2] == 0xc4) {
            if (limit || cta[pos+3] != 1 || !(cta[pos+5] & 0x80)) return 0;
            limit = uint64_t(cta[pos+4]) * 5000000;
            if (limit <= ScramblingThreshold) return 0;
        }
        pos += length;
    }
    return limit;
}

inline uint64_t timingLimit(uint64_t nativeLimit, uint64_t sink, uint64_t firmware) {
    if (nativeLimit != NativeLimit || sink <= ScramblingThreshold || firmware <= ScramblingThreshold)
        return nativeLimit;
    const auto link = sink < firmware ? sink : firmware;
    return link < TrialLimit ? link : TrialLimit;
}

enum class Result : unsigned { Complete, Write, Read, Mismatch };

template <class Bus>
Result configure(Bus &bus, bool high) {
    const uint8_t value = high ? SinkHighRate : 0;
    uint8_t readback = 0xff;
    if (!bus.write(SinkConfig,value)) return Result::Write;
    if (!bus.read(SinkConfig,readback)) return Result::Read;
    return (readback & SinkHighRate) == value ? Result::Complete : Result::Mismatch;
}
}

#endif
