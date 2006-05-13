Message-ID: <44664A6B.8010106@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: ohci1394_iso_xmit_queue performance
Content-Type: multipart/mixed;
 boundary="------------030304070509040309030309"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 13 14:19:37 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------030304070509040309030309
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi all,

I've been profiling the ieee1394 code the last few days using oprofile. 
This indicated that one of the major performance killers is the 
hbsp_iso_xmit_queue function. But the oprofile output didn't have enough 
resolution to pinpoint the exact problem. Therefore I've implemented & 
inserted TIC-TOC style of timing probe points (using rdtsc) into the 
code. I'll attach the header file implementing this, for reference.


The probe results are:
PROBE  0: AVG=3382 CNT=00042866 [around ohci1394_iso_xmit_queue]
PROBE  1: AVG=3978 CNT=00042866 [around hbsp_iso_xmit_queue]
PROBE  2: AVG=0170 CNT=00042866
PROBE  3: AVG=2190 CNT=00042866

The code for the last two probes (from ohci1394_iso_xmit_queue):
    ...
        PROBE_TIC(iso->probes[2]);
        /* wake DMA in case it is sleeping */
        reg_write(xmit->ohci, xmit->ContextControlSet, 1 << 12);
        PROBE_TOC(iso->probes[2]);

        /* issue a dummy read of the cycle timer to force all PCI
           writes to be posted immediately */
        mb();

        PROBE_TIC(iso->probes[3]);
        reg_read(xmit->ohci, OHCI1394_IsochronousCycleTimer);
        PROBE_TOC(iso->probes[3]);

        return 0;
    ...

If you do the math (my system is an 1.9GHZ athlon):
3978 cycles/packet / 1.9GHZ = 2us/packet
8000packets/s * 2us/packet = 0.016 = 1.6% cpu load
(This is also the cpu load reported by oprofile for hbsp_iso_xmit_queue, 
so I guess it can be trusted)

The dummy cycle timer read is responsible for about 0.9% of the cpu load.
Hence my questions:
1) why do the PCI writes have to be committed immediately?
2) is this really nescessary, or just to make life easier somewhere else?

Greets,

Pieter

--------------030304070509040309030309
Content-Type: text/x-chdr;
 name="probes.h"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="probes.h"


#ifndef IEEE1394_PROBES_H
#define IEEE1394_PROBES_H

#define NB_PROBES 10
// Intel recommends that a serializing instruction 
// should be called before and after rdtsc. 
// CPUID is a serializing instruction. 
#define read_rdtsc(time) \
	__asm__ __volatile__( \
	"cpuid\n\t" \
 	"rdtsc\n\t" \
 	"mov %%eax,(%0)\n\t" \
 	"cpuid\n\t" \
 	: /* no output */ \
 	: "S"(&time) \
 	: "eax", "ebx", "ecx", "edx", "memory")

#define PROBE_INIT(x) { \
	read_rdtsc(x.tmp_time); \
	read_rdtsc(x.tmp_time); \
	read_rdtsc(x.total_time); \
	x.overhead=x.total_time-x.tmp_time;\
	x.tmp_time=0; \
	x.total_time=0; \
	x.count=0; \
	printk(KERN_INFO "PROBE INIT: OVERHEAD=%04ld\n", x.overhead);\
	}

#define PROBE_TIC(x) { \
	read_rdtsc(x.tmp_time); \
	read_rdtsc(x.tmp_time); \
	}

#define PROBE_TOC(x) { \
	unsigned long tmp; \
	read_rdtsc(tmp); \
	x.total_time=x.total_time+(tmp-x.tmp_time)-x.overhead; \
	x.count++; \
	}

#define PROBE_PRINT(_i,_x) { \
	unsigned long avg_time=0; \
	if (_x.count) avg_time=_x.total_time/_x.count; \
	printk(KERN_INFO "PROBE %2d: AVG=%04ld CNT=%08ld\n", _i, avg_time, _x.count); \
	}

struct timing_probe {
	unsigned long tmp_time;
	unsigned long total_time;
	unsigned long count;
	unsigned long overhead;
};
#endif

--------------030304070509040309030309--



