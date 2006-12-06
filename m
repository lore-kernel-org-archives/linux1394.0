From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200612060034.kB60YnPE000349@turbo.physics.adelaide.edu.au>
Subject: Re: [ANNOUNCE] New firewire stack
Date: Wed, 6 Dec 2006 11:04:49 +1030 (CST)
In-Reply-To: <mailman.25489.1165348968.30209.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at Dec 05,
	2006 12:02:48 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: krh@bitplanet.net, mhaenel@baumeroptronic.de, stefanr@s5r6.in-berlin.de, Jonathan Woithe <jwoithe@localhost>

Hi guys

> The first thing can see is that switching from per-OHCI board to per Node
> "Raw-like" driver it is complicated to port libraw1394. I think this must 
> been done when there is a switch to libraw1394 v2.0.0 or something like 
> that. Otherwise you will brake every of todays userspace application like 
> freebob or nevertheless my applications as well ;)

I haven't had a chance to look over the new stack.  However, as a freebob
developer I would like to add my voice to those emphasising that it is IMHO
important that libraw1394 be ported to the new stack early OR that a "nearly
compatible" library takes its place.  There are now quite a large number of
applications which use libraw1394 (dvgrab, kino, cinelerra, freebob being
the major ones which spring to mind).  If the porting effort to the new
stack (or a new userspace library for the new stack) is significant it's
possible that some of these applications won't be ported due to a lack of
resources.  Many of these applications have already been rewritten in the
past to use libraw1394 with the promise that the userspace library would
hide any kernel ABI/API changes in future.  To go back on this now and
require signficiant application changes without *excellent* reasons would be
bad.

I'm not necessarily pushing for binary compatibility between a "traditional
libraw1394" and one which talks to the new stack; although that would be
ideal there may be very good technical reasons why this couldn't or
shouldn't be done.  For me the important thing is that any source-level
changes be straightforward and not require the rewriting of vast amounts of
code, especially in the iso streaming area (which is of course yet to be
implemented in the new stack).

> > We can end up with two not quite working sets of firewire drivers your
> > way.
> 
> As long as I will be interested in maintenance of the FireWire drivers,
> I intend to help that either a successful switch to the new stack is put
> into practice, or that Kristian's designs and implementation are copied
> where they benefit the old stack.

I agree with this suggestion from Stefan.  We don't need two stacks in the
kernel - all that does is divide the available programmer pool for no
obvious benefit.  However, maintaining compatibility via libraw1394 would
be very important to ensure the new stack was accepted by application
developers.

The recent discussion regarding the deprecation of some of the older kernel
ieee1394 APIs is also relevant here.  If I'm not mistaken it was pointed out
in that thread that there are some important applications which don't yet
use (lib)raw1394.  *If* the libraw1394 interface was to dramatically change
with the move to the new stack (which I hope it won't) it would be good to
work this out early.  This would allow any existing non-libraw1394
applications to concentrate on a move to the new libraw1394 API rather than
the old.

Regards
  jonathan



