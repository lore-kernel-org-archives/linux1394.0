Subject: Re: Packet per buffer mode
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030218213357.A19258@morpheus>
References: <1042115885.1750.10.camel@jeckle>
	<20030115104811.A16468@morpheus> <1045611851.3828.222.camel@stevek> 
	<20030218213357.A19258@morpheus>
Message-Id: <1045678213.3828.242.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 10:11:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-02-18 at 18:33, Dan Maas wrote:
> Instead of using dma_region_i() to access the buffer directly, you
> need to look up the packet offset and length in iso->infos[],
> which is an array of struct hpsb_iso_packet_info.
> 
> Here is your updated code (changed lines begin with "*"):
> 
> > quadlet_t *data;
> 
>   /* it's more efficient to read this here rather than inside
>      the for() loop, since hpsb_iso_n_ready() takes a spinlock */
> 
> * int nready = hpsb_iso_n_ready(iso);
> 
> > for(i = 0; i < nready; i++) {
> > 	int j;
> 
> *	struct hpsb_iso_packet_info *info = &iso->infos[iso->first_packet + i];
> *	data = (quadlet_t*) (iso->data_buf.kvirt + info->offset);
> 
> > 
> > 	printk("--------> ");
> > 	for(j = 0; j < 13; j++) {
> > 		printk("%08x ", be32_to_cpu(data[j]));
> > 	}
> > 	printk("\n");
> > }
> > [...]
> > hpsb_iso_recv_release_packets(iso, i);
> 
> Try this and let me know if it works.

It works.  Thanks.

> Right, the maximum size for a packet is limited to just under
> PAGE_SIZE (PAGE_SIZE-8 bytes I think). I can remove this limitation if
> necessary, but I believe no current 1394 standard allows iso packets
> to be this large.

Actually, the 1394 spec. says the maximum payload size for an iso packet
at the S400 data rate is 4096 bytes (which I believe is the typical
value for PAGE_SIZE for most architectures).  1394a specifies even
larger max payload sizes for higher speeds (S800 -> 8k, S1600 -> 16k,
and S3200 -> 32k for iso data, async sizes are half iso sizes). 
However, I doubt that any single channel will use that much bandwitdth
so, I think that it would be sufficient to put handling larger max
packet sizes on a TODO list, since it's not critical that it get fixed
immediately.


Thanks again for your help.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




