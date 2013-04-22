Date: Mon, 22 Apr 2013 21:51:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: vt6306 wake bit behavior
Message-ID: <20130422215117.5d0005df@stein>
In-Reply-To: <20130422004835.GK32155@leiserson.org>
References: <20130422004835.GK32155@leiserson.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andy Leiserson <andy@leiserson.org>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 21 Andy Leiserson wrote:
> I've looked into some problems with the wake bit on a vt6306 family
> chip (1106:3044, rev 46).
> 
> I used this firewire card in a mythtv setup (ISO receive MPEG2 stream)
> with Debian 2.6.32 kernels for ~2 years without problems.
> 
> Since upgrading to 3.2, I've been having problems with the input stream
> freezing -- input data stops until I restart mythtv (I expect closing
> and reopening the device would be sufficient). This happens
> infrequently, maybe one out of 20 recordings. I eventually determined
> that the problem is more likely to occur if the system is loaded.
> 
> I isolated the kernel version as the triggering SW factor and then
> specifically the change from dualbuffer back to packet-per-buffer DMA
> mode.

As far as I know, all VT6306 based cards are configured as OHCI 1.0
cards.  In contrast, many (but not all) VT6307/6308 cards are shipped
as 1.1. cards.  There is a tool to set VT630x cards from 1.0 to 1.1 mode
but it is not known whether that would work on a VT6306 at all.  So as far
as I know so far, VT6306 only implements OHCI 1.0 which would mean no
dualbuffer IR support.

Isochronous reception with the old ohci1394 + ieee1394 +
dv1394|raw1394|video1394 stack defaulted to buffer-fill IR but could be
switched to packet-per-buffer IT by application software.  Most
application software did not deviate from the default.  The firewire-ohci
+ firewire-cor stack however started out with dual-buffer IR only, which
meant that OHCI 1.0 cards did not work at all in the beginning.  Soon
after, packet-per-buffer IR was added; sometime later dual-buffer IR was
dropped.

Long story short:  With firewire-ohci + firewire-core, I thought that
VT6306 was always only driven in packet-per-buffer mode.

> The possibility that the controller does not properly respond to the
> wake bit was suggested in
> https://bugzilla.redhat.com/show_bug.cgi?id=415841, but not proven.

At some point, the issue was not reproduced by Kino or dvgrab anymore.  At
the time when FFADO began to work on top of firewire-ohci/-core, it didn't
have specific issues with VT6306 either and still doesn't.

However, the gstreamer DV backend and anything vloopback based are known to
still trigger the IR problem of VT6306:  When software wakes the
controller, it simply doesn't care.  I suspect this is a packet-per-buffer
specific problem of this chip, because that would explain why ohci1394
etc. with buffer-fill never faulted in this way.

The big difference between Kino, dvgrab and FFADO on one hand and
gstreamer based or dv4l/vloopback based applications on the other hand is
that the former employ dedicated IR handler threads (in realtime scheduling
class usually), whereas the latter use whatever execution context the
application happens to offer (resulting in arbitrary high buffer
scheduling latencies).  The Fedora bug 415841 happens to be centered on
dvgrab which nowadays simply works, but gstreamer etc. are still out in
the cold.

So in my book, the issue that VT6306 ignores wakeup in IR is an
established fact (though not anymore visible with certain high-profile
applications), and I am very grateful that you apparently found a solution.

> Based on the fact that dualbuffer mode worked while packet-per-buffer
> has trouble, I guessed that upon seeing the wake bit written, the vt6306
> controller only checks the branch address in the first descriptor of the
> block, even if that is not the correct place to look (because the block
> has multiple descriptors).
> 
> This theory seems to be correct. When the ISO reception is hung, I am
> able to resume it by manually writing the branch address to the first
> descriptor in the block, and then writing the wake bit.
> 
> I've had luck so far with the attached patch, so I'm including it. It's
> probably not a complete solution -- I haven't tested transmit modes to
> see whether they have a similar issue.

Isochronous transmission is in far less frequent use than isochronous
reception.  Nowadays, the most widespread application which uses IT is
FFADO.  And FFADO works OK on VT6306.

> I doubt that the quirk test is any cheaper than just writing the extra
> branch address in all cases, but it does reduce the risk of breaking
> other hardware.

Maybe we should even restrict this quirk to VT6306, i.e. leave the later
VIA controller models out of this.
-- 
Stefan Richter
-=====-===-= -=-- =-==-
http://arcgraph.de/sr/



