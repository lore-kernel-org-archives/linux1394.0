Message-ID: <405C6924.8070001@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: OHCI1394 interrupt raising...
References: <1079624338.6930.6.camel@HI041570.hi.de.bosch.com>
In-Reply-To: <1079624338.6930.6.camel@HI041570.hi.de.bosch.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 20 07:55:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Cc: linux1394-devel@lists.sourceforge.net

Danilo Reinhardt wrote:
...

> I can send almost all ieee1394 packets to the bus using a sniffer from
> dap (firespy800), but the problem is, ive got no interrupt. I mean there
> are cycle start,cycle lost and transmit interrupts, but no response
> receive or request receive interrupts... why? Can anybody tell what i
> should send to get an int of this kind? Or does i understood the driver
> the wrong way?

There are two types of async receive interrupts on the OHCI: ARRQ and 
RQPkt for requests and ARRS and RSPkt for responses (page 62 in the OHCI 
spec).  ARRQ fires once the DMA descriptor set up for request packet 
reception has been processed, provided the descriptor has been set up to 
generate an interrupt.  RQPkt fires unconditionally whenever a packet is 
received.  Likewise for ARRS and RSPkt, just response packets.  The 
Linux IEEE1394 OHCI driver uses RQPkt and RSPkt, so you should look for 
those interrupts.  See irq_handler() in ohci1394.c for all the details.

Kristian



