Message-ID: <4B756391.4070006@s5r6.in-berlin.de>
Date: Fri, 12 Feb 2010 15:20:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: retransmit isochronous transmit packets
	on cycle loss
References: <4B6FBD7B.2020603@ladisch.de>
In-Reply-To: <4B6FBD7B.2020603@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote on 2010-02-08:
> In isochronous transmit DMA descriptors, link the skip address pointer
> back to the descriptor itself.  When a cycle is lost, the controller
> will send the packet in the next cycle, instead of terminating the
> entire DMA program.
> 
> There are two reasons for this:
> 
> * This behaviour is compatible with the old IEEE1394 stack.  Old
>   applications would not expect the DMA program to stop in this case.
> 
> * Since the OHCI driver does not report any uncompleted packets, the
>   context would stop silently; clients would not have any chance to
>   detect and handle this error without a watchdog timer.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> 
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -2179,6 +2179,7 @@ static int ohci_queue_iso_transmit(struc
>  	if (!p->skip) {
>  		d[0].control   = cpu_to_le16(DESCRIPTOR_KEY_IMMEDIATE);
>  		d[0].req_count = cpu_to_le16(8);
> +		d[0].branch_address = cpu_to_le32(d_bus | z);
>  
>  		header = (__le32 *) &d[1];
>  		header[0] = cpu_to_le32(IT_HEADER_SY(p->sy) |

Looks good, though I still have to runtime-test it.

Clemens and Pieter, am I guessing right that this change is appropriate
to be submitted for the stable 2.6.32.y kernel series too?
-- 
Stefan Richter
-=====-==-=- --=- -==--
http://arcgraph.de/sr/



