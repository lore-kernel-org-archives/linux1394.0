From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: New ISO xmit/recv API
Message-ID: <20021120141349.A688@morpheus>
References: <20020827003337.A6518@morpheus> <1037753386.5309.353.camel@stevek> <20021119200604.A31692@morpheus> <1037756627.5306.367.camel@stevek> <1037816767.9790.144.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1037816767.9790.144.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Nov 20, 2002 at 01:26:06PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 11:15:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> One thing Dan did not answer was use of the irq interval parameter. Irq
> interval is the number of packets per interrupt. While reception is
> packet-per-buffer, that does not necessarily mean you get an interrupt
> per packet, even if you request it with irq_interval=1. Also, we have
> seen issues with high irq rates, so if you can get away with a higher
> value, the better off you will be. Also, keep in mind, the ohci (and
> pcilynx?) irq handler schedules tasklets. So, the tasklet processes a
> number of packets per execution. I hope that helps.

Steve, when receiving asynchronous streams, how does the receiver know
which cycle contains the packet? Does the sync or tag field in the
isochronous header have a special value? If so, this would be more
similar to how 1394 digital cameras work. I am eventually planning a
separate API for this, since the requirements are somewhat different
from IEC 61883.

Dan



