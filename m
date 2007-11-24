Message-ID: <474827CB.6090908@s5r6.in-berlin.de>
Date: Sat, 24 Nov 2007 14:31:55 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>
In-Reply-To: <4743400D.2060508@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I will also look for some DV and IIDC hardware to start testing
> isochronous protocols.

I started testing on a i586 PC with two OHCI 1.1 cards (and temporarily
an additional OHCI 1.0 CardBus card), kernel 2.6.23 without the patch.
libraw1394 is the one from Kristian's git repo.  Test was with Gentoo's
Kino 1.1.1 and libiec61883 1.1.0.  When switching to Kino's capture window:

------------------------------------------------------------------------
>> Left Editor
>> Starting Capture
>> AV/C Enabled
>>> Using iec61883 capture
>>> iec61883Reader::StartThread on port 0

Kino experienced a segmentation fault.
Dumping stack from the offending thread

Obtained 10 stack frames.
kino [0x8079682]
[0xffffe420]
/usr/local/lib/libraw1394.so.8 [0xb6cd3faf]
/usr/local/lib/libraw1394.so.8(raw1394_iso_recv_start+0x27) [0xb6cd3ff7]
/usr/lib/libiec61883.so.0(iec61883_dv_recv_start+0x8c) [0xb7f963e9]
/usr/lib/libiec61883.so.0(iec61883_dv_fb_start+0x2a) [0xb7f96444]
kino(_ZN14iec61883Reader12StartReceiveEv+0x20) [0x80af4e4]
kino(_ZN14iec61883Reader11StartThreadEi+0x8c) [0x80ae40c]
kino(_ZN11PageCapture12CheckDevicesEv+0xfb) [0x80c2c3b]
kino [0x80c2dc7]

Done dumping - exiting.
------------------------------------------------------------------------

This happens regardless whether a camera is connected or not.

I had once success with kino capturing some video after I switched
"Preview on External Monitor" in Kino's Display preferences off.  But I
was unable to reproduce this; now it crashes again like shown above all
the time.

The IEEE 1394 pane in Kino's preferences window correctly lists the
camcorder.

Kino runs well on a second PC where I have unmodified Gentoo userland
(x86-64 in that case) together with the old ieee1394 drivers.

I also did a quick test with dvgrab-3.0 (connect camera and let it
record, run dvgrab without any parameters, press ^C).  This produced a
valid AVI file.  There was 3...4% CPU usage by dvgrab (OHCI 1.1, 2GHz
dual core).  There was a segfault on exit though:

------------------------------------------------------------------------
Found AV/C device with GUID 0x008088030960484b
Capture Started

"dvgrab-001.avi": buffer underrun near: timecode
-1319103920:-1208748464:134519970.575116475 date 2007.11.24 12:47:30
This error means that the frames could not be written fast enough.
"dvgrab-001.avi":    37.41 MB 263 frames timecode
-1078031100:-1078031336:-1210456903.163320544 date 2007.11.24 12:47:40
Capture Stopped
Warning: 1 dropped frames.
Segmentation fault
------------------------------------------------------------------------

Suspecting that the segfault was the one which was fixed in
https://bugzilla.redhat.com/show_bug.cgi?id=328011, I applied the patch
to libraw1394 but the segfault remains.  It also happens at the end of
the capture if I use dvgrab's -duration option or/and the -nostop option
(disable sending AV/C VTR stop command).  The kernel logs
"firewire_ohci: context_stop: still active (0x48000411)" right before
the segfault (which merely means that it succeeded to stop the context
with one 1 us delay).

dvgrab immediately segfaults when called with the -showstatus option.
No segfault on the other machine with the old drivers.

Will test with the patch and with an OHCI 1.0 card later today or tomorrow.
-- 
Stefan Richter
-=====-=-=== =-== ==---
http://arcgraph.de/sr/



