From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: new rawiso: I found my two missing iso packets...
Message-ID: <20030704190423.A3055@morpheus>
References: <29873.1057318094@www35.gmx.net>
Mime-Version: 1.0
In-Reply-To: <29873.1057318094@www35.gmx.net>; from a.neundorf-work@gmx.net on Fri, Jul 04, 2003 at 01:28:14PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul  4 16:05:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

* a.neundorf-work@gmx.net (a.neundorf-work@gmx.net) wrote:
> I'm working with a firewire camera, which doesn't transmit a continous
> stream, 
> but a block (a photo) of data. Therefor I need to receive *all* iso packets.

Hi Alex - You *must* use packet-per-buffer mode (irq_interval=1), not
buffer-fill mode. buffer-fill mode will never guarantee that you
receive every last packet, because buffer-fill DMA commands are
triggered by "bytes received" rather than "packets received". In
buffer-fill mode, the OHCI card will not send an interrupt until one
"block" of bytes have been received - so you will tend to miss the
last packet in a transmission if it is too small to trigger the
interrupt. Packet-per-buffer mode automatically sends an interrupt for
every packet, no matter how small. That is what you want.

When I first added buffer-fill support, I tried to parse
partially-completed DMA buffers, but always got bad results. (the
meta-data such as packet size was not accurate). Hence the comments in
the following code:

> if (rescount != 0) { 
>     DBGMSG(recv->ohci->id, "iso_recv_bufferfill_task() stat:0x%08X", 
> im->status); 
>      /* the card is still writing to this block we can't touch it until it's
> done */ 
>       break; 
> } 

> /* stop parsing once we arrive at block_dma (i.e. don't get ahead of DMA) */

> I need a way to get them into userspace, if not automatically, then
> on-demand, I know when there are packets missing and they could be
> hanging there.

I am afraid the only way to do this is to use packet-per-buffer
mode. Just pass irq_interval=1 to raw1394_iso_recv_init() and you will
automatically receive all packets.

I think buffer-fill mode is intended for high-bandwidth applications
where you are receiving a continuous stream of packets. For a limited
number of packets, packet-per-buffer mode is a better choice.

Unfortunately due to the current parameter list of
raw1394_iso_recv_init(), setting irq_interval=1 not only turns on
packet-per-buffer mode, but it restricts you to one interrupt per
packet. It would probably be better to separate the irq configuration
into a different API call, so that the user can explicitly choose a
DMA mode and irq batch size.

Regards,
Dan



