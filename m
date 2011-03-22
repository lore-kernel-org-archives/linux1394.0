Date: Tue, 22 Mar 2011 02:00:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394 2.0.7 and FW_CDEV_IOC_ADD_DESCRIPTOR
Message-ID: <20110322020021.5de2da96@stein>
In-Reply-To: <A1C83000-AF26-4AF1-9092-4652C18B8FCE@mhlabs.com>
References: <A1C83000-AF26-4AF1-9092-4652C18B8FCE@mhlabs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 21 B.J. Buchalter wrote:
> The new stack provides a different model; clients register config rom unit directories
> via the FW_CDEV_IOC_ADD_DESCRIPTOR. Given that the new ABI does not support the old
> approach at all, would it be reasonable to simply add new API to libraw to support the
> new approach in the JuJu ABI?

There is actually a raw1394 request, RAW1394_REQ_MODIFY_ROM, which works
very similarly to this fw-cdev ioctl.  Well, more precisely:  Supposedly
works very similarly to it.  Here is its kernel-side implementation:
http://lxr.linux.no/#linux+v2.6.36/drivers/ieee1394/raw1394.c#L2032

Since nobody ever bothered to implement the libraw1394 half of the story,
we don't actually know whether it works.  We don't even have an ABI
specification, just the implementation.  We do know that the underlying
ieee1394 core functionality works though --- eth1394 uses it.

If you wanted, you could try to implement the add-descriptor API for
both firewire-cdev and raw1394.  However, since more and more kernel
releases come out that don't have raw1394 and friends anymore, it may not
be worth the effort of reverse-engineering the ABI from the
convoluted kernel implementation.

For the use case of carrying over a libraw1394 using code base that needs
config ROM manipulation but would be too costly to be rewritten against
<linux/firewire-cdev.h>, a bolted on libraw1394 call that happens to work
only on juju seems acceptable to me.  Not nice, but I don't think
niceness is among the goals of libraw1394, or ever was...
-- 
Stefan Richter
-=====-==-== --== =-==-
http://arcgraph.de/sr/



