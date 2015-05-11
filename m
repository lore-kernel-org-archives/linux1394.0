Date: Mon, 11 May 2015 20:58:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Weird FireWire stream state before raw1394_iso_stop
Message-ID: <20150511205824.530190e0@kant>
In-Reply-To: <5543AF3B.40302@amlie.name>
References: <5543AF3B.40302@amlie.name>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Amlie <kristian@amlie.name>
Cc: Jonathan Woithe <jwoithe@just42.net>, linux1394-devel@lists.sourceforge.net

On May 01 Kristian Amlie wrote:
> Hey, I have recently done some work on the FFADO project, and I have
> come across a peculiar situation where I am not sure if it's a bug in
> the driver or the hardware, or whether it is in fact a bug at all.
> 
> What's happening is that FFADO is starting an audio stream using
> raw1394_iso_recv_start() and raw1394_iso_xmit_start() and then iterating
> normally using raw1394_loop_iterate(). This is all running in realtime,
> but at some point I miss the deadline and raw1394_loop_iterate() is
> called too late. Normally, what happens under these circumstances is
> that FFADO keeps calling raw1394_loop_iterate() in a dry running loop,
> leaving out any work, until the stream is stable again and then resuming.
> 
> However, on my hardware raw1394_loop_iterate() will sometimes (about 20%
> of the time or so) never call its handler again, which means that the
> whole loop stops. I have worked around it in FFADO by explicitly calling
> both raw1394_iso_stop() and then calling raw1394_iso_recv/xmit_start()
> afterwards, which solves the problem.

I haven't followed the ffado-devel thread in detail.  Was the issue with
the isochronous reception handler (IR), or with the isochronous
transmission handler (IT), or both?

> The question is whether I'm solving the problem in the proper place.

You obviously solved in the place where you were able to do so.  On the
other hand, I strongly suspect that the issue is general (with this Ricoh
controller model/ revision and maybe some other Ricoh controller models or/
and revisions) rather than FFADO-specific or libraw1394-specific.  If so,
a solution in firewire-ohci would be useful.

> Is this expected behavior of the FireWire stack or could there be a bug
> here?

This is not expected, and there is a bug somewhere.

> The controller in question is a Ricoh R5C832.

What do "lspci -nn | grep 1394" and "dmesg | grep 'added OHCI'" say about
the controller?

> The audio device is an
> Edirol FA-101, but I doubt it's related to that one since it works
> perfectly on a different computer with the same software setup.

Somebody needs to double-check whether firewire-ohci does everything what
the OHCI 1.0 and 1.1 spec say about what may happen when the controller
reached the end of the IR or IT DMA program and stops, and the host
software then appends new descriptors to the DMA program.  The simplest
case would be that the driver just needs to update a certain controller
register, and the controller gets going again (which the R5C832 doesn't
do).

If we do not handle all corner cases that the spec allows, then we need to
check whether R5C832 runs into such a corner case.  Otherwise, R5C832 is
not spec compliant and somebody needs to find out in which particular way
it deviates from the spec and whether there is a way to accommodate it.

Obviously you already found one effective workaround:  Do a full shutdown
and restart of the IR DMA unit and (or?) of the IT DMA unit.  Though quite
possibly this only needs to be done for one DMA context (or for each stuck
context), rather than for all isochronous contexts at once.  Or just the
way how we append to the DMA program needs to be modified somewhat.

Here is an example of non-compliant chip behavior which was a longstanding
issue and which somebody was finally able to debug and work around with
enough persistence and maybe luck: http://git.kernel.org/linus/be8dcab942e1
(When we append to an IR DMA program, VIA VT6306 is waking up again but
unfortunately looks at the wrong place for the program continuation.)

By the way, you should check whether R5C832 coincidentally contains the
very same bug as VT6306:
  - Undo your change to libffado,
  - unload firewire-ohci with "modprobe -r firewire-ohci",
  - reload firewire-ohci with "modprobe firewire-ohci quirks=0x51",
  - check with "dmesg | grep 'added OHCI'" whether the new quirks
    setting was actually applied,
  - run your FFADO workload again and see whether the issue remains.

You need kernel 3.10 or newer for the VT6306 workaround.  In other words,
"modinfo firewire-ohci" needs to contain "IR wake unreliable = 0x40" as a
valid value of the quirks module parameter.
-- 
Stefan Richter
-=====-===== -=-= -=-==
http://arcgraph.de/sr/



