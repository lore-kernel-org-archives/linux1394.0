Date: Thu, 3 Dec 2009 22:21:31 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 update
In-Reply-To: <4B181794.4050004@s5r6.in-berlin.de>
Message-ID: <tkrat.0f6028f1876a4b6b@s5r6.in-berlin.de>
References: <4B0196FD.9040402@s5r6.in-berlin.de>
	<4B181794.4050004@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter possibly overstepped his competences when he wrote:
> Linux 2.6.32 (final) has been released yesterday with the following
> additional firewire driver updates:
> 
> firewire-ohci:
>   - Fix start-on-cycle feature of isochronous transmissions and
>     receptions.
>   - Expose isochronous transmit cycle timestamps to firewire-core
>     and thus to userspace drivers.
> 
> These two changes from Jay Fenlason fix the new firewire stack a.k.a.
> Juju for use with audio devices, driven by FFADO.  In addition to the
> kernel fixes, libraw1394 fixes are required for FFADO on the new
> drivers.  These library fixes will probably be released in a v2.0.5 of
> libraw1394.

Dan,

please pull the "testing" branch at

    git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git testing

to receive the following updates:

Jay Fenlason (4):
      Fix default isochronous IRQ interval on firewire-core
      Fix reporting of isochronous transmit cycles on firewire-core
      Calculate iso receive cycles on firewire-core at ABI version 1
      Initialize unused fields in ioctl arguments

Stefan Richter (1):
      Addendum to 'Calculate iso receive cycles on firewire-core'

 src/fw-iso.c |   91 +++++++++++++++++++++++++++++++++++++++++---------
 src/fw.c     |    1 +
 2 files changed, 76 insertions(+), 16 deletions(-)

The majority of these updates are the corresponding libraw1394 fixes
which are required for FFADO work on top of firewire-{core,ohci}.  They
may also be required for similarly demanding clients besides FFADO, but
I have not yet heard of other affected clients.

Jay and I tested this extensively; AFAIU somebody on #ffado gave it a
successful try too.  (Adrian? Arnold? Memory fails me.)  It principally
does not change how libraw1394 behaves as far as dvgrab & Co are
concerned, and I unscientifically checked this with my camcorder.  So,
this should be good for a bugfix-only release.

It would be nice if you could look at those changes and cook a new
release if everything checks out.  Many TIA.

Next plans for libraw1394:

  - Jay wants to investigate whether it is possible to get FFADO somehow
    working on a kernel which contains the start-on-cycle fix but not
    the transmit timestamp fix.  Such a setup could be attractive for
    older kernels with bug fix backports.  But it is surely not something
    to pursue further if it turns out that larger effort in userspace is
    necessary for that.

  - Node removal handling still needs to be fixed (switch to another
    fallback ioctl fd etc.), as discussed on linux1394-devel a while
    ago.  Shouldn't be too hard but I chronically lack spare weekends.

  - As an optimization, read requests which are targeted to the config
    ROM address range should be redirected to the kernel's config ROM
    cache.  It seems to me that some IEC 61883 related application
    program/ hardware combinations have reliability issues there
    (requests timing out or failing with no ack even though the kernel
    was already successful to fetch the config ROM).  It might be
    interesting to low-level tools to still get through to the true
    thing but the overwhelming majority of libraw1394 clients would be
    better off served by the kernel's ROM cache.
-- 
Stefan Richter
-=====-==--= ==-- ---==
http://arcgraph.de/sr/




