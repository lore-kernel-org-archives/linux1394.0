From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: multiple threads, multiple iso streams, multiple handles...
Message-ID: <20030618045035.A26043@morpheus>
References: <20030616211747.B23296@morpheus> <11366.1055918253@www67.gmx.net>
Mime-Version: 1.0
In-Reply-To: <11366.1055918253@www67.gmx.net>; from a.neundorf-work@gmx.net on Wed, Jun 18, 2003 at 08:37:33AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 01:51:28 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

* a.neundorf-work@gmx.net (a.neundorf-work@gmx.net) wrote:
> What is packet-per-buffer mode ? 

That is a special feature of the OHCI chip that sends an interrupt for
each packet received. It is helpful for low-latency applications.

> I think one call to raw1394_loop_iterate() processes exactly one
> event (i.e.  one callback will be called).

Rawiso works slightly differently. In order to lessen the CPU load,
packets are processed in large batches. The batch size is controlled
by the irq_interval parameter to iso_*_init(). When irq_interval is 1,
then one packet will be processed per loop_iterate(). But usually
irq_interval is much larger, meaning several packets would be
processed for each loop_iterate(). (this increases performance by
reducing the number of user/kernel round-trips - remember, there are
8000 isochronous packets per second!)

> Do you mean I would still have to ensure that the calls to
> raw1394_loop_iterate() are serialized ? 

Serialized for each handle. You can simultaneously call
raw1394_loop_iterate() on different handles, but not on the same
handle. So you could, for example, have several threads calling
loop_iterate() at the same time, where each thread controls its own
raw1394 handle.

Regards,
Dan



