Subject: Re: Packet per buffer mode
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030115104811.A16468@morpheus>
References: <1042115885.1750.10.camel@jeckle> 
	<20030115104811.A16468@morpheus>
Message-Id: <1045611851.3828.222.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 18 15:45:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-01-15 at 07:48, Dan Maas wrote:
> 
> Let me know if you have any problems...

Ok, I've got problems.  I seem to be getting this really strange off by
one quadlet issue.  I'm playing around with getting eth1394 to receive
ARP packets using your rawiso api to get the async stream packets in
packet-per-buffer mode.  The scenario that I'm getting is this:

First packet received has timestamp as first quadlet, iso header as
second quadlet, and payload data in subsequent quadlets.  This is what I
would expect given the OHCI packet-per-buffer format.

Second packet received has iso header as first quadlet, and payload data
in subsequent quadlets.  The timestamp quadlet is nowhere to be seen.

Third packet received has only payload data.  The timestamp quadlet and
iso header are nowhere to be seen.


Below is a code snippet of what I'm doing in my recv iso callback
function to receive the data (and display what I'm getting):

quadlet_t *data;
[...]
for(i = 0; i < hpsb_iso_n_ready(iso); i++) {
	int j;

	data = dma_region_i(&(iso->data_buf), quadlet_t, iso->first_packet + i);

	printk("--------> ");
	for(j = 0; j < 13; j++) {
		printk("%08x ", be32_to_cpu(data[j]));
	}
	printk("\n");
}
[...]
hpsb_iso_recv_release_packets(iso, i);


In my case hpsb_iso_n_ready() will return 1 on each of the three cases
shown above due to the time between when packets are sent and because I
have irq_interval set to 1.

If it helps, below is how I initialize iso reception:

priv->iso = hpsb_iso_recv_init(priv->host, 8 * 4096,
			       8, priv->broadcast_channel,
			       1, ether1394_iso);


As you can see, I'm setting up 8 4k buffers.  (As a side note, I was
originally trying to allocate 8 8k buffers which failed because the
buffer stride was greater than PAGE_SIZE.  It turns out that async
stream payload sizes are limited to 2k at S400, so I just dropped the
buffer size.)

Other pertinent info:
Machine 1: x86, kernel version 2.4.20, svn version 781 trunk for 1394
Machine 2: PPC, kernel version 2.4.21-pre4, same 1394 code as x86


Any insight you can provide would be greatly appreciated.  Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




