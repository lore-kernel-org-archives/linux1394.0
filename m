From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Packet per buffer mode
Message-ID: <20030109095343.A23851@morpheus>
References: <1042115885.1750.10.camel@jeckle>
Mime-Version: 1.0
In-Reply-To: <1042115885.1750.10.camel@jeckle>; from mxs@adv.sonybpe.com on Thu, Jan 09, 2003 at 12:38:06PM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 06:54:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathew Spencer <mxs@adv.sonybpe.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

* Mathew Spencer (mxs@adv.sonybpe.com) wrote:
> As the packets can be quite small (8 quadlets), and as the current
> iso recv dma programs use buffer fill mode it takes a /very/ long
> time for an interrupt to be recieved from the ochi device.

Argh, ouch... I just spent a LOT of effort moving *away* from
packet-per-buffer mode so that we could do multi-channel
reception. But, I see you have a good reason for needing it. Sigh...

Your best bet for now is to just write your own ISO code, a la dv1394
and video1394. One of these days I guess I'll have to offer
packet-per-buffer again as an option. The to-do list for isochronous
1394 is pretty long already :(.

Regards,
Dan




