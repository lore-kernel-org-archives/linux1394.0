From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [PATCH] specifying ohci iso dma receive modes and irq intervals
Message-ID: <20031116091426.B5746@morpheus>
References: <1068654805.10169.119.camel@stevek.sncorp.intranet.com> <19666.1068706945@www59.gmx.net> <1068740134.10169.160.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
In-Reply-To: <1068740134.10169.160.camel@stevek.sncorp.intranet.com>; from kinnebergsteve@acmsystems.com on Thu, Nov 13, 2003 at 08:15:34AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 16 06:16:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Alexander Neundorf <a.neundorf-work@gmx.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> Since you had to change eth1394, it's not specific to raw1394 anymore.
> How about "HPSB_ISO" for the prefix?  That would match the enumerations
> in iso.h that are before your addition.

It probably should use HPSB_ISO on the kernel side, and RAW1394_ISO
for the raw1394 library API.

> I would just remove the "OHCI" part.  With the suggestion from 2 they
> would become "HPSB_ISO_DMA_BUFFERFILL" and
> HPSB_ISO_DMA_PACKET_PER_BUFFER".

Fine with me. The distinction is that BUFFER_FILL receives N *bytes*
of data at a time, whereas PACKET_PER_BUFFER receives N *packets* of
data at a time. BUFFER_FILL is better for high-bandwidth streaming
applications, and PACKET_PER_BUFFER is better for low-traffic,
non-streaming applications.

OHCI has the minor caveat that only BUFFER_FILL mode is allowed for
multi-channel reception. If you are receiving multiple channels on one
DMA context, you can't use PACKET_PER_BUFFER.

I'm not sure what PCILynx offers in this area, but I hope it can
support one if not both modes.

Alex, I'm not sure whether your patch included this, but as long as we
are breaking the raw1394_iso_init() APIs, I would prefer if we also
changed the meaning of "irq_interval" so that in PACKET_PER_BUFFER
mode, it indicates the number of *packets* between interrupts, but in
BUFFER_FILL mode it indicates the number of *bytes* between
interrupts. (this may require some slight changes to the ohci1394.c
reception code, which I can help you with).

Regards,
Dan



