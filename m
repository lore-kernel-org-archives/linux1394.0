Message-ID: <47643227.2030103@joow.be>
Date: Sat, 15 Dec 2007 20:59:35 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: dropped cycles not reported by libraw1394
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I'm experiencing some weird behavior on libraw1394. It looks as if there 
are cycles skipped without libraw1394 setting the dropped parameter of 
the callback to a nonzero value.
system is unbuntu gutsy,
Linux ox-D820 2.6.22-14-rt #1 SMP PREEMPT RT Mon Oct 15 01:05:51 GMT 
2007 i686 GNU/Linux
old stack
libraw1394 1.3.0


These are some log messages that worry me:

2787828923: Warning (StreamProcessor.cpp)[ 242] putPacket: (0x8084f58) 
dropped 1 packets on cycle 7111, 'dropped'=0, cycle=7111, m_last_cycle=7109
2787828936: Warning (StreamProcessor.cpp)[ 346] putPacket: (0x8084f58) 
Correcting timestamp for dropped cycles, discarding packet...
2787828965: Warning (StreamProcessor.cpp)[ 238] putPacket: (0x8084f58) 
dropped < 1 (-2), cycle: 7110, last_cycle: 7111, dropped: 0
2787828970: Warning (StreamProcessor.cpp)[ 242] putPacket: (0x8084f58) 
dropped 2 packets on cycle 7113, 'dropped'=0, cycle=7113, m_last_cycle=7110
2787828982: Warning (StreamProcessor.cpp)[ 238] putPacket: (0x8084f58) 
dropped < 1 (-4), cycle: 7112, last_cycle: 7115, dropped: 0
2787828991: Warning (StreamProcessor.cpp)[ 346] putPacket: (0x8084f58) 
Correcting timestamp for dropped cycles, discarding packet...
2787832232: Warning (StreamProcessor.cpp)[ 242] putPacket: (0x8084f58) 
dropped 3 packets on cycle 7116, 'dropped'=0, cycle=7116, m_last_cycle=7112
2787832248: Warning (StreamProcessor.cpp)[ 346] putPacket: (0x8084f58) 
Correcting timestamp for dropped cycles, discarding packet...

The code leading up to that is:

enum raw1394_iso_disposition
StreamProcessor::putPacket(unsigned char *data, unsigned int length,
                           unsigned char channel, unsigned char tag, 
unsigned char sy,
                           unsigned int cycle, unsigned int dropped) {

    int dropped_cycles = 0;
    if (m_last_cycle != (int)cycle && m_last_cycle != -1) {
        // substract cycles but take care of wraparound at 8000
        dropped_cycles = diffCycles(cycle, m_last_cycle) - 1;
        if (dropped_cycles < 0) {
            debugWarning("(%p) dropped < 1 (%d), cycle: %d, last_cycle: 
%d, dropped: %d\n",
                         this, dropped_cycles, cycle, m_last_cycle, 
dropped);
        }
        if (dropped_cycles > 0) {
            debugWarning("(%p) dropped %d packets on cycle %u, 
'dropped'=%u, cycle=%d, m_last_cycle=%d\n",
                this, dropped_cycles, cycle, dropped, cycle, m_last_cycle);
            m_dropped += dropped_cycles;
            m_in_xrun = true;
        }
    }
    m_last_cycle = cycle;

 <...>

}


Does anyone have an idea on this?

Greets,

Pieter



