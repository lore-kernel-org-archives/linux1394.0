Subject: Re: New ISO xmit/recv API
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20021120141349.A688@morpheus>
References: <20020827003337.A6518@morpheus>
	<1037753386.5309.353.camel@stevek> <20021119200604.A31692@morpheus>
	<1037756627.5306.367.camel@stevek>
	<1037816767.9790.144.camel@kino.dennedy.org>  <20021120141349.A688@morpheus>
Message-Id: <1037821847.5309.427.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 11:52:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-11-20 at 11:13, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > One thing Dan did not answer was use of the irq interval parameter. Irq
> > interval is the number of packets per interrupt. While reception is
> > packet-per-buffer, that does not necessarily mean you get an interrupt
> > per packet, even if you request it with irq_interval=1. Also, we have
> > seen issues with high irq rates, so if you can get away with a higher
> > value, the better off you will be. Also, keep in mind, the ohci (and
> > pcilynx?) irq handler schedules tasklets. So, the tasklet processes a
> > number of packets per execution. I hope that helps.
> 
> Steve, when receiving asynchronous streams, how does the receiver know
> which cycle contains the packet? Does the sync or tag field in the
> isochronous header have a special value? If so, this would be more
> similar to how 1394 digital cameras work. I am eventually planning a
> separate API for this, since the requirements are somewhat different
> from IEC 61883.

I don't think it is valid to associate a cycle with an async. stream
packet.  Like other async packets, the sender must arbitrate for the bus
as though it were sending a normal async. packet.  On the OHCI chips,
the async. transmit context is used to send async. stream packets. 
However, only an ISO context is capable of receiving an async. stream
packet because its header is that of an ISO packet.  Fun, huh?

Async. streams are like async. broadcast writes (ie writes to node 63). 
I'm only guessing here, but I believe that async streams were created so
that a node could broadcast data in a single packet to only those nodes
that are interested in the data by using an ISO channel.  The problem
with broadcast writes is that all nodes get the data and it gets written
to the same address on all nodes.  Quite a dangerous thing to do if one
node is use a certain address for one thing and another node uses that
same address for something else.  That is why as part of the ARP1394
packets in the IPv4 over 1394 RFC, the address that the nodes use for
transferring IP data to each other is sent via GASP packets.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




