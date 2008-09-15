Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48CCCDEB.2080405@s5r6.in-berlin.de>
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<48CB7A60.3080506@s5r6.in-berlin.de>
	<1221325864.3323.3.camel@pisces.mit.edu>
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
	<1221348310.3323.20.camel@pisces.mit.edu>
	<48CCCDEB.2080405@s5r6.in-berlin.de>
Date: Sun, 14 Sep 2008 21:08:48 -0700
Message-Id: <1221451728.3323.50.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2008-09-14 at 10:40 +0200, Stefan Richter wrote:
> David Moore wrote:
> > I've included a patch against libraw1394-2.0.0 that will help me confirm
> > my theory.  Note that the patch is not a proposed fix, but merely tests
> > my theory.  Please apply this to your libraw1394 and run dvgrab against
> > the patched libraw1394 with a OHCI 1.0 controller AND all 3 of my kernel
> > patches.
> 
> It works now on the OHCI 1.0 NEC card.
> 

Okay, thanks for testing.  I now understand the problem.


> It now crashes on the OHCI 1.1 VT6307 card and on an OHCI 1.1 1394b 
> TSB82AA2 card.  Is this expected?
> 

Yup, that's expected.

So this is the deal:

My patch did consolidate the packets end-to-end "correctly".  However,
it turns out that the dual-buffer support in some cases does not
consolidate packets.  In fact, libraw1394 deliberately takes advantage
of this so that packets are not consolidated when using libraw1394.

This poses quite a conundrum.

Basically, if fw_cdev_iso_packet is enqueued to juju such that
HEADER_LENGTH only has room for a single packet, dual-buffer will only
capture a single packet in that portion of the payload, even if the
payload length is longer than the packet.  If the packet payload crosses
a page boundary, more than one packet might be captured depending on its
size.

libraw1394, however, deliberately structures its fw_cdev_iso_packet
enqueuing so that a page boundary is never crossed.  In effect, it is
emulating packet-per-buffer support with dual-buffer.  (Unfortunately
libraw1394 may break with packets larger than 4096 bytes).

At this point, I am REALLY tempted to just remove dual-buffer support
from juju and use packet-per-buffer for everything, with no
consolidation.  It is basically impossible to define the API in such a
way that it provides a consistent method for concatenating packets.

For example, say you want to capture about 1000 iso packets, and you
want them captured in a single buffer end-to-end with no gaps, even
though the packets might be of variable size.  This is exactly the
application envisioned for dual-buffer support in juju.  Unfortunately,
there's no way to implement what I've described in the general case.
The problem is that for each page of payload, you would need to allocate
4000 bytes of buffer space for the headers.  Thus, you are effectively
doubling your memory needs.  Furthermore, the buffer used for headers is
consistent DMA memory which we shouldn't be wasting.

I think I've brought up the subject of eliminating dual-buffer support
in the past, but Kristian managed to talk me out of it.

Any thoughts Stefan?

-David




