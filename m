Subject: juju OHCI 1.0 support
From: David Moore <dcm@MIT.EDU>
Date: Thu, 13 Dec 2007 18:20:31 -0500
Message-Id: <1197588031.3420.16.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Kristian, Jarod, Stefan, and others,

I've been testing juju today with libdc1394.  Among other things, I
tried the OHCI 1.0 support (I forced it to be used on my OHCI 1.1 card
instead of dual-buffer).

It didn't work, but that doesn't surprise me much because looking at the
code, there is no way for the packet-per-buffer support to infer the iso
packet size needed based on the packet descriptors that libdc1394
provides.  Since dvgrab works, I imagine that the juju code relies on
the assumption that userspace supplies exactly one descriptor per
packet, and it deduces the packet size from this.  However, with
libdc1394 this is not the case, and thus it fails.

It also locked my machine hard.  I think the reason for the hang is that
the OHCI 1.0 support does not handle page boundaries.  If a buffer
happens to cross a page boundary, it does not split it into two
descriptors like the dual-buffer code does, potentially writing over
unrelated memory.

But I think there are larger concerns:

There's really no way to make the OHCI 1.0 fallback work unless it can
figure out the packet size that the user wants.  Right now, there is no
explicit way for the API to provide this information.  This implies that
it needs to be added.

However, if we do add such a max_packet_size field, the whole benefit of
dual-buffer is lost and we might as well use packet-per-buffer for
everything.

It seems like the only logical conclusion is to redefine the iso API to
include an explicit packet size and use packet-per-buffer for
everything.

Any other ideas?

-David




