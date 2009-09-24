From: Mike Lundy <mike@fluffypenguin.org>
Subject: Re: Ricoh R5C832, any known problems with new stack?
Date: Thu, 24 Sep 2009 05:23:19 +0000 (UTC)
Message-ID: <loom.20090924T062916-347@post.gmane.org>
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	<4A7CB515.9080802@s5r6.in-berlin.de>
	<4A9405B2.5030606@cam.ac.uk>	<4A9411A4.7070100@s5r6.in-berlin.de>	<4A941500.7020209@cam.ac.uk>
	<4A94190D.7030006@cam.ac.uk>	<Prayer.1.3.1.0908251806050.31621@hermes-2.csi.cam.ac.uk>	<4A942897.3020502@s5r6.in-berlin.de>
	<4A942EB1.3040808@cam.ac.uk> <4A943837.7080700@cam.ac.uk>
	<4A94475E.1040505@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: news <news@ger.gmane.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter <stefanr <at> s5r6.in-berlin.de> writes:

> 
> Jonathan Cameron wrote:
> > I think this another one for your non dual buffer supporting chips
> > list.  I applied exactly the same test fix (set it to false) as you
> > suggested for a similar case ( the one that sparked the broken OHCI 1.1 chip
> > thread) a few weeks back and now everything seems
> > to be working fine.
> 
> What is the identification of this chip according to "lspci -nn"?
> 
> Also, could you please test for a while whether it works reliably with 
> dual-buffer forced off?  Also, could you re-run the original driver 
> later to check whether dual-buffer enabled repeatedly causes failure?
> (Just to make sure it wasn't a one-off thing, healed by reboot or 
> something.)

(my lspci -nn is:
03:09.0 FireWire (IEEE 1394) [0c00]: Ricoh Co Ltd R5C832 IEEE 1394 Controller
[1180:0832] (rev 05)
)

I'm using 2.6.31, and I'm seeing a lot of problems with this chip; on two
systems, my isochronous cameras stop returning frames after an indeterminate
amount of time (always within one minute, usually within seconds). I have this
same problem with both juju and the old stack.

I can provide logs, unfortunately, loading firewire_ohci with debug=-1 only
shows me the obvious:
[ 4652.037703] firewire_ohci: IRQ 00000080 IR
for a while, and then they stop. Command me, and I shall provide what I can :)

My usage is two PGR fleas, connected to an Iogear G-FH300 powered hub, and then
that is plugged into my laptop. My approximate usage pattern (through libdc1394)
is:

# Pseudo-code, though vaguely pythonic :)
reset_bus()
configure_cameras(width=1024, height=768, bpp=8, framerate=15)
while True:
    three times:
        left_frames.append(left.get_frame())
        right_frames.append(right.get_frame())
    find_pair_with_closest_timestamp(left_frames, right_frames)
    wait_for_a_while # to simulate time for other processing

def get_frame():
    select_on_fd_with_timeout
    if frame_ready:
        return dc1394_capture_dequeue(POLL)

And the problem presents by the select timing out (10sec timeout); firewire_ohci
interrupts stop (both in dmesg and in /proc/interrupts).

If you want to see ltrace (of dc1394 calls, etc) or anything else, let me know
what would be most useful.




