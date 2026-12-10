#include "kern_display13_hdmi2.hpp"
#include "kern_vbt.hpp"
#include <assert.h>

using namespace Display13HDMI2;

void checksum(uint8_t (&block)[128]) {
    uint8_t sum=0;
    for(unsigned i=0;i<127;++i)sum+=block[i];
    block[127]=uint8_t(0-sum);
}

struct Bus {
    uint8_t reg {};
    bool writeOK {true},readOK {true},accept {true};
    unsigned writes {},reads {};
    bool write(uint8_t address,uint8_t value) {
        assert(address==0x20 && (value==0 || value==3));
        ++writes;
        if(writeOK && accept)reg=value;
        return writeOK;
    }
    bool read(uint8_t address,uint8_t &value) {
        assert(address==0x20);
        ++reads;
        value=reg;
        return readOK;
    }
};

int main() {
    assert(pollIndexedRead(0,1,0xa8,2,1,1));
    assert(pollIndexedRead(0,1,0xa8,2,0x20,1));
    assert(!pollIndexedRead(1,1,0xa8,2,1,1));
    assert(!pollIndexedRead(0,0,0xa8,2,1,1));
    assert(!pollIndexedRead(0,1,0xa0,2,1,1));
    assert(!pollIndexedRead(0,1,0xa8,0,1,1));
    assert(!pollIndexedRead(0,1,0xa8,2,0x31,1));
    assert(!pollIndexedRead(0,1,0xa8,2,1,128));
    uint8_t cta[128] {0x02,0x03,0x0b,0x00,0x66,0xd8,0x5d,0xc4,0x01,120,0x80};
    checksum(cta);
    assert(sinkLimit(cta)==600000000);
    assert(timingLimit(300000000,sinkLimit(cta),600000000)==594000000);
    // The monitor advertises 1440p120 at 497.76 MHz and 1440p144 at 580.08 MHz.
    assert(timingLimit(300000000,sinkLimit(cta),600000000)>=580080000);
    // Keep both physical clock limits authoritative, including above 500 MHz.
    assert(timingLimit(300000000,600000000,540000000)==540000000);
    assert(timingLimit(300000000,550000000,600000000)==550000000);
    assert(timingLimit(300000000,600000000,450000000)==450000000);
    assert(timingLimit(300000000,600000000,340000000)==300000000);
    assert(timingLimit(165000000,600000000,600000000)==165000000);
    assert(timingLimit(300000000,0,600000000)==300000000);
    cta[10]=0;
    assert(!sinkLimit(cta)); // Checksum mismatch.
    checksum(cta);
    assert(!sinkLimit(cta)); // Valid checksum, missing SCDC.
    cta[10]=0x80;
    cta[2]=10;
    checksum(cta);
    assert(!sinkLimit(cta)); // Truncated vendor block.

    XELP::VBT::Port port {};
    assert(port.hdmiClockLimit()==600000000);
    port.hdmiRateCode=3;
    assert(port.hdmiClockLimit()==594000000);
    port.hdmiRateCode=1;
    assert(port.hdmiClockLimit()==297000000);
    port.hdmiRateCode=7;
    assert(!port.hdmiClockLimit());

    Bus bus;
    assert(configure(bus,true)==Result::Complete && bus.reg==3 && bus.reads==1 && bus.writes==1);
    assert(configure(bus,false)==Result::Complete && !bus.reg && bus.reads==2 && bus.writes==2);
    bus.writeOK=false;
    assert(configure(bus,true)==Result::Write && bus.reads==2);
    bus.writeOK=true;
    bus.accept=false;
    assert(configure(bus,true)==Result::Mismatch && bus.reads==3);
    bus.accept=true;
    bus.readOK=false;
    assert(configure(bus,true)==Result::Read && bus.reads==4);
}
