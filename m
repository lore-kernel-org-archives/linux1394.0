Subject: Re: New ISO xmit/recv API
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1037756627.5306.367.camel@stevek>
References: <20020827003337.A6518@morpheus>
	<1037753386.5309.353.camel@stevek>  <20021119200604.A31692@morpheus> 
	<1037756627.5306.367.camel@stevek>
Message-Id: <1037816767.9790.144.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 10:35:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-11-19 at 20:43, Steve Kinneberg wrote:
> 
> I'll take a closer look how rawiso works as packet-per-buffer mode is
> exactly what I want.
> 
One thing Dan did not answer was use of the irq interval parameter. Irq
interval is the number of packets per interrupt. While reception is
packet-per-buffer, that does not necessarily mean you get an interrupt
per packet, even if you request it with irq_interval=1. Also, we have
seen issues with high irq rates, so if you can get away with a higher
value, the better off you will be. Also, keep in mind, the ohci (and
pcilynx?) irq handler schedules tasklets. So, the tasklet processes a
number of packets per execution. I hope that helps.





