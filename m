Message-ID: <48CCCDEB.2080405@s5r6.in-berlin.de>
Date: Sun, 14 Sep 2008 10:40:11 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
References: <1219726887.9741.32.camel@pisces.mit.edu>	
	<48CB7A60.3080506@s5r6.in-berlin.de>	
	<1221325864.3323.3.camel@pisces.mit.edu>	
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>	
	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
	<1221348310.3323.20.camel@pisces.mit.edu>
In-Reply-To: <1221348310.3323.20.camel@pisces.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> I've included a patch against libraw1394-2.0.0 that will help me confirm
> my theory.  Note that the patch is not a proposed fix, but merely tests
> my theory.  Please apply this to your libraw1394 and run dvgrab against
> the patched libraw1394 with a OHCI 1.0 controller AND all 3 of my kernel
> patches.

It works now on the OHCI 1.0 NEC card.

Output is a myriad of lines like the following (sometimes interleaved):

packet, 488 < 512, cycle 39516 of 39383
packet, 488 < 512, cycle 39517 of 39383
packet, 488 < 512, cycle 39518 of 39383
packet, 488 < 512, cycle 39519 of 39383
packet, 488 < 512, cycle 39520 of 39383
packet, 488 < 512, cycle 39521 of 39383
packet, 488 < 512, cycle 39522 of 39383
packet, 488 < 512, cycle 39523 of 39383
packet, 488 < 512, cycle 39524 of 39383
packet, 488 < 512, cycle 39525 of 39383
packet, 48packet, 488 < 512, cycle 39591 of 39383
packet, 488 < 512, cycle 39592 of 39383
packet, 488 < 512, cycle 39593 of 39383
packet, 488 < 512, cycle 39594 of 39383
packet, 8 < 512, cycle 39595 of 39383
packet, 488 < 512, cycle 39596 of 39383
packet, 488 < 512, cycle 39597 of 39383
packet, 488 < 512, cycle 39598 of 39383
packet, 488 < 512, cycle 39599 of 39383
packet, 488 < 512, cycle 39600 of 39383
packet, 488 < 512, cycle 39601 of 39383
packet, 488 < 512, cycle 39602 of 39383
packet, 488 < 512, cycle 39603 of 39383
packet, 488 < 512, cycle 39604 of 39383
packet, 488 < 512, cycle 39605 of 39383
packet, 488 < 512, cycle 39606 of 39383
packet, 488 < 512, cycle 39607 of 39383

The "488 < 512" seems to be constant.

Same on an OHCI 1.0 VT6306 card, except that 
http://bugzilla.kernel.org/show_bug.cgi?id=10936 brings an end to it 
quickly.  (DMA program stops, no crash.)

It now crashes on the OHCI 1.1 VT6307 card and on an OHCI 1.1 1394b 
TSB82AA2 card.  Is this expected?

Starting program: /usr/bin/dvgrab -d 20
[Thread debugging using libthread_db enabled]
[New Thread 0xb7c566d0 (LWP 23318)]
Found AV/C device with GUID 0x008088030960484b
[New Thread 0xb12afb90 (LWP 23321)]
[New Thread 0xb0a0db90 (LWP 23322)]
packet, 488 < 512, cycle 7389 of 7389
packet, 488 < 512, cycle 7390 of 7389
packet, 488 < 512, cycle 7391 of 7389
  [...]
packet, 488 < 512, cycle 7476 of 7389
packet, 488 < 512, cycle 7477 of 7389

Program received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0xb0a0db90 (LWP 23322)]
0xb7cc3e7c in memcpy () from /lib/libc.so.6
(gdb) bt
#0  0xb7cc3e7c in memcpy () from /lib/libc.so.6
#1  0xb7fa8516 in dv_fb_recv (
     data=0xb0a18050 
"g\212+��\v5�\225G>\v�\t�]�S���\034|\221I��*��\177\034m�\023�\227r�\214�", 
len=480, dropped=0, callback_data=0xb0a18050) at dv.c:321
#2  0xb7fa897c in dv_recv_handler (handle=0xaac75f0,
     data=0xb0a18048 
"�\236#Mr\017�8g\212+��\v5�\225G>\v�\t�]�S���\034|\221I��*��\177\034m�\023�\227r�\214�", 
len=488, channel=63 '?', tag=1 '\001', sy=0 '\0',
     cycle=7478, dropped=0) at dv.c:220
#3  0xb7fb9001 in handle_iso_event () from /usr/local/lib/libraw1394.so.11
#4  0xb7fb82d9 in fw_loop_iterate () from /usr/local/lib/libraw1394.so.11
#5  0xb7fb5c87 in raw1394_loop_iterate () from 
/usr/local/lib/libraw1394.so.11
#6  0x0806a104 in iec61883Reader::Thread ()
#7  0xb7eda024 in start_thread () from /lib/libpthread.so.0
#8  0xb7d14f4e in clone () from /lib/libc.so.6


 From your other post:
> Anecdotally, based on your past testing of dvgrab, do you get the
> impression that it is more stable on juju with OHCI 1.0 controllers or
> OHCI 1.1 controllers?  Or do they both seem perfectly stable?
> 
> Based upon my investigation of this new crash with my patches, I believe
> I've found a bug with juju OHCI 1.1 iso reception that's been present
> for a while.  It would cause intermittent frame corruption, dropped
> frames, or possibly an occasional crash with dvgrab.  Have you seen that
> in your recent experience?

I don't have good data.  I don't use DV myself except for testing 
purposes.  It's rarely test for longer capture periods.  So far I did 
not observe a difference between OHCI 1.0 and 1.1 cards (or more to the 
point, between packet-per-buffer and dual-buffer mode), except for the 
mentioned VT630x specific problem.
-- 
Stefan Richter
-=====-==--- =--= -===-
http://arcgraph.de/sr/



