From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Packet per buffer mode
Message-ID: <20030218213357.A19258@morpheus>
References: <1042115885.1750.10.camel@jeckle> <20030115104811.A16468@morpheus> <1045611851.3828.222.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1045611851.3828.222.camel@stevek>; from kinnebergsteve@acmsystems.com on Tue, Feb 18, 2003 at 03:44:08PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 18 18:35:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> Ok, I've got problems. I seem to be getting this really strange off
> by one quadlet issue. I'm playing around with getting eth1394 to
> receive ARP packets using your rawiso api to get the async stream
> packets in packet-per-buffer mode.

I think I know what's happening. I assume you are using the latest
rawiso code from ieee1394 SVN trunk? If so, you need to be aware that
the method for organizing the DMA buffer has changed. Your code
reflects the old method, where each packet and its header was at a
fixed location. In the latest code, this has been changed so that
packets can be placed at any (quadlet-aligned) offset in the buffer.

Instead of using dma_region_i() to access the buffer directly, you
need to look up the packet offset and length in iso->infos[],
which is an array of struct hpsb_iso_packet_info.

Here is your updated code (changed lines begin with "*"):

> quadlet_t *data;

  /* it's more efficient to read this here rather than inside
     the for() loop, since hpsb_iso_n_ready() takes a spinlock */

* int nready = hpsb_iso_n_ready(iso);

> for(i = 0; i < nready; i++) {
> 	int j;

*	struct hpsb_iso_packet_info *info = &iso->infos[iso->first_packet + i];
*	data = (quadlet_t*) (iso->data_buf.kvirt + info->offset);

> 
> 	printk("--------> ");
> 	for(j = 0; j < 13; j++) {
> 		printk("%08x ", be32_to_cpu(data[j]));
> 	}
> 	printk("\n");
> }
> [...]
> hpsb_iso_recv_release_packets(iso, i);

Try this and let me know if it works.

info->offset is the offset (in bytes) of the first byte of the data
payload relative to the beginning of the DMA buffer. info->len is the
length of the data payload in bytes. The isochronous header fields
(channel, tag, sy) and the cycle number on which the packet was
received are also members of struct hpsb_iso_packet_info. This is to
accommodate non-OHCI hardware that may write this info in a different
format. On OHCI hardware the DMA buffer will usually contain the OHCI
isochronous header, but don't try to parse it out, use struct
hpsb_iso_packet_info instead. (this also means you don't have to worry
about endianness of the isochronous header; it's the low-level
driver's job to parse it out for you).

> priv->iso = hpsb_iso_recv_init(priv->host, 8 * 4096,
> 			       8, priv->broadcast_channel,
> 			       1, ether1394_iso);
> 
> As you can see, I'm setting up 8 4k buffers.  (As a side note, I was
> originally trying to allocate 8 8k buffers which failed because the
> buffer stride was greater than PAGE_SIZE.  It turns out that async
> stream payload sizes are limited to 2k at S400, so I just dropped the
> buffer size.)

Right, the maximum size for a packet is limited to just under
PAGE_SIZE (PAGE_SIZE-8 bytes I think). I can remove this limitation if
necessary, but I believe no current 1394 standard allows iso packets
to be this large.

You can probably get away with fewer than 8 packets in the buffer,
assuming the reception rate is low. (the purpose of the buffer is to
queue up incoming packets if they are arriving faster than the stack
can process them). The minimum buffer is 2 packets.

Regards,
Dan



