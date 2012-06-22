Date: Fri, 22 Jun 2012 14:07:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: suggestion to change 2 things in libraw1394's isochronous
	buffer handling
Message-ID: <20120622140723.5e7d18db@stein>
In-Reply-To: <20120622144801.47c9866a@darkhorse>
References: <20120622144801.47c9866a@darkhorse>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Igor Kuzmin <parafin@ximea.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 22 Igor Kuzmin wrote:
> We're using libraw1394 to handle our Firewire
> cameras, but we had to patch it to match our needs (see attachment).
> Only 2 lines are changed: first one enables write access to receive
> buffer,

This is certainly useful; the libdc1394 folks did such a change to their
library a while ago.  It triggers an obscure kernel bug though which was
fixed only recently in kernel 3.5-rc1:
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux.git;a=commitdiff;h=0b6c4857f7684f6d3f59e0506f62953575346978

The kernel bug only matters if the hardware platform
  - has got an IOMMU or with "software IOMMU" (DMA bounce buffers)
/and/
  - cares not only about the synchronization direction during ongoing DMA
    but also at the time when the IOMMU mapping or bounce buffer is being
    created.
But since I seem to be the only one who ever noticed the bug (by means of
in-kernel debugging rather than by actually possessing an affected
machine), I presume it is reasonably safe to apply this first part of your
proposed change to libraw1394 at this time.  In the unlikely even that it
causes a regression for somebody, they can still upgrade the kernel --- or
downgrade libraw1394 until there is a convenient time to upgrade the
kernel.

> second - disables packet alignment (which is implemented
> somewhat strange) in it. Of course it would be easier for us if these
> changes will be accepted to main code base of libraw1394, so I was
> wondering if this is possible. First change shouldn't harm anyone,
> second one actually can save some memory (and library user can always
> round max packet size himself if it's needed for some reason).
> 
> diff -ur libraw1394-2.0.7/src/fw-iso.c
> libraw1394-2.0.7-patched/src/fw-iso.c ---
> libraw1394-2.0.7/src/fw-iso.c	2011-02-25 21:44:26.000000000 +0300
> +++ libraw1394-2.0.7-patched/src/fw-iso.c	2011-10-18
> 16:02:13.826861271 +0400 @@ -472,7 +472,7 @@ prot = PROT_READ |
> PROT_WRITE; break;
>  	case FW_CDEV_ISO_CONTEXT_RECEIVE:
> -		prot = PROT_READ;
> +		prot = PROT_READ | PROT_WRITE;
>  		break;
>  	default:
>  		errno = EINVAL;
> @@ -490,7 +490,7 @@
>  	handle->iso.xmit_handler = xmit_handler;
>  	handle->iso.recv_handler = recv_handler;
>  	handle->iso.buf_packets = buf_packets;
> -	handle->iso.max_packet_size = round_to_power_of_two(max_packet_size);
> +	handle->iso.max_packet_size = max_packet_size;
>  	handle->iso.packet_phase = 0;
>  	handle->iso.packet_count = 0;
>  	handle->iso.packets =

Hmm, I have to think about the implications of this second change.

The rounding up was introduced for an extremely well documented reason:
http://git.kernel.org/?p=libs/ieee1394/libraw1394.git;a=commitdiff;h=7096501f0d4d40ad4df67e250e66e3db16de2832

Maybe somebody else can comment before I get around to look into this one.
-- 
Stefan Richter
-=====-===-- -==- =-==-
http://arcgraph.de/sr/



