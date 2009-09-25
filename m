Message-ID: <4ABCC5B7.2090707@s5r6.in-berlin.de>
Date: Fri, 25 Sep 2009 15:29:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Ricoh R5C832, any known problems with new stack?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	<4A7CB515.9080802@s5r6.in-berlin.de>	<4A9405B2.5030606@cam.ac.uk>	<4A9411A4.7070100@s5r6.in-berlin.de>	<4A941500.7020209@cam.ac.uk>	<4A94190D.7030006@cam.ac.uk>	<Prayer.1.3.1.0908251806050.31621@hermes-2.csi.cam.ac.uk>	<4A942897.3020502@s5r6.in-berlin.de>	<4A942EB1.3040808@cam.ac.uk>
	<4A943837.7080700@cam.ac.uk>	<4A94475E.1040505@s5r6.in-berlin.de>
	<loom.20090924T062916-347@post.gmane.org>
In-Reply-To: <loom.20090924T062916-347@post.gmane.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Lundy <mike@fluffypenguin.org>
Cc: linux1394-devel@lists.sourceforge.net

On 2009-09-24, Mike Lundy wrote:
> (my lspci -nn is:
> 03:09.0 FireWire (IEEE 1394) [0c00]: Ricoh Co Ltd R5C832 IEEE 1394 Controller
> [1180:0832] (rev 05)
> )
> 
> I'm using 2.6.31, and I'm seeing a lot of problems with this chip; on two
> systems, my isochronous cameras stop returning frames after an indeterminate
> amount of time (always within one minute, usually within seconds). I have this
> same problem with both juju and the old stack.

At least older Ricoh controllers are known as unreliable in the FireWire
audio domain; nobody knows why:
http://ffado.org/?q=node/251
http://bugzilla.kernel.org/show_bug.cgi?id=8471

> I can provide logs, unfortunately, loading firewire_ohci with debug=-1 only
> shows me the obvious:
> [ 4652.037703] firewire_ohci: IRQ 00000080 IR
> for a while, and then they stop. Command me, and I shall provide what I can :)
> 
> My usage is two PGR fleas, connected to an Iogear G-FH300 powered hub, and then
> that is plugged into my laptop. My approximate usage pattern (through libdc1394)
> is:
> 
> # Pseudo-code, though vaguely pythonic :)
> reset_bus()

[This is not related to your problem, but:  Application code should not
reset the bus.  I know, there is trouble with isochronous bandwidth not
being freed properly if the old drivers are used /and/ an application
which allocated bandwidth forgot to deallocate it or crashed before it
could deallocate it.  Fortunately this is fixed with the new drivers in
kernel 2.6.30 or later together with libdc1394 v2.1.2 or later, at least
if applications make use of libdc1394's automatic bandwidth allocation
mechanisms.]

> configure_cameras(width=1024, height=768, bpp=8, framerate=15)
> while True:
>     three times:
>         left_frames.append(left.get_frame())
>         right_frames.append(right.get_frame())
>     find_pair_with_closest_timestamp(left_frames, right_frames)
>     wait_for_a_while # to simulate time for other processing
> 
> def get_frame():
>     select_on_fd_with_timeout
>     if frame_ready:
>         return dc1394_capture_dequeue(POLL)
> 
> And the problem presents by the select timing out (10sec timeout); firewire_ohci
> interrupts stop (both in dmesg and in /proc/interrupts).
> 
> If you want to see ltrace (of dc1394 calls, etc) or anything else, let me know
> what would be most useful.

I suppose we rather need to peek at the controller's DMA context
register instead.  This would require modification of the driver source,
probably in hands-on debugging sessions. :-(

Before something like that is attempted, check if your kernel is
configured for low latency:  "Preemptible kernel(low-latency desktop",
"Preempt the Big Kernel Lock", 1000 Hz timer frequency, ...

Another potential problem might be lacking reliability of servicing two
cameras by a single thread in the application client.  I vaguely
remember having seen a brief discussion of that here or at
libdc1394-devel, but don't remember the outcome if there was one.
-- 
Stefan Richter
-=====-==--= =--= ==--=
http://arcgraph.de/sr/



