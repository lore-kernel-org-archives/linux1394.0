From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Packet per buffer mode
Message-ID: <20030115104811.A16468@morpheus>
References: <1042115885.1750.10.camel@jeckle>
Mime-Version: 1.0
In-Reply-To: <1042115885.1750.10.camel@jeckle>; from mxs@adv.sonybpe.com on Thu, Jan 09, 2003 at 12:38:06PM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 08:42:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathew Spencer <mxs@adv.sonybpe.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

I've now implemented packet-per-buffer mode in the generic ISO API.

To enable packet-per-buffer mode, you must pass 1 for the
'irq_interval' parameter to hpsb_iso_recv_init() (or its userspace
equivalent, raw1394_iso_recv_init()). And, you must not be using
multi-channel reception mode. Any other combination of parameters
will get you buffer-fill mode.

With irq_interval set to 1, every incoming packet will trigger an
interrupt, so latency should be good.

There is a bit of awkwardness in specifying the buffer/packet sizes,
since the API was designed with buffer-fill in mind. You should be OK
as long as you specify a data_buf_size that is at least
buf_packets times the next power of 2 above the largest packet you
need to receive. Note that the 8-byte isochronous header counts
against you here; e.g. if you are receiving 512-byte packets then
you'll need a full 1024 bytes of buffer space for each packet.

e.g. if you want a buffer for 100 packets that are each up to 512
bytes in length, buf_packets should be 100 and data_buf_size should
be 100*(1024) = 102400.

Let me know if you have any problems...

Regards,
Dan



