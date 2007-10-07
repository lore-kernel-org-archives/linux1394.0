Message-ID: <4708C569.4000303@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 13:39:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/7] First version of a VHCI driver for juju stack.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<47081C11.4040808@s5r6.in-berlin.de>
	<20071007102101.GV26436@nan92-1-81-57-214-146.fbx.proxad.net>
In-Reply-To: <20071007102101.GV26436@nan92-1-81-57-214-146.fbx.proxad.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
>>> - when creating the device for a card, the core seems to create user-visible devices for all
>>> nodes on the bus,
...
> But what are those devices useful for ?  At
> least the juju-patched raw1394_get_port_info only reports those
> devices corresponding to local nodes.

It's one of the basic differences of the new ABI.  You have got a
camcorder attached?  You get a device file for it.  Userspace can now
access the camcorder through this device.

If userspace goes through today's libraw1394 API, there is not much
benefit of this ABI design.  The only one then is that core
infrastructure (udev or hald or whatever) can be configured to set file
permissions of the device files based on config ROM properties.  Access
to the local node and SBP-2 nodes should be restricted to root, while
security of AV/C nodes and IIDC nodes can be low.  Such security
features have been asked for by Linux distributors.

BTW, last year Dan Dennedy posted a patch which adds protocol-dependent
security levels to the single raw1394 character device.  There are
caveats, e.g. that some aspects of security policy become hardwired into
the kernel.  http://marc.info/?l=linux1394-devel&m=115914260405301

> What I am most worried about, is that the limit of 256 minors would
> set a limit of 16 virtual cards on the bus.

Hmm, true.  There are things that could be done about this limit:
  - Replace the register_chrdev() call by a alloc_chrdev_region() call
    and choose a bigger limit of minor device numbers.  See for example
    drivers/usb/core/endpoint.c.
  - Don't allocate a character device if there is already one existing
    for a node with the same GUID.  That is, support only a single I/O
    path to each node in the userspace ABI.
One could also imagine a scheme where additional minor device numbers
are allocated as soon as the pool of device numbers is exhausted.  But
this may be over-engineering it.
-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/

