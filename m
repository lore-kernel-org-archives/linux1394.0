Subject: Re: support for deterministic control loop bus
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <3F2FBF13.8050804@cis.saic.com>
References: <3F2FBF13.8050804@cis.saic.com>
Message-Id: <1060096854.2451.153.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  5 08:23:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bgothard@cis.saic.com
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-08-05 at 07:28, Benny M Gothard wrote:
> Our program would like to use 1394 and supporting protocols to do hard 
> real-time deterministic vehicle and payload control. Does the IPv41394 
> (RFC 2734 )( or other protocols) support deterministic udp algorithms, 
> does it use the isochronous portion of the 1394 bandwidth?  Does anyone 

Short answer, no.  While IPv4 over 1394 does use an Iso channel for some
things (ARP, broadcast, multicast), it does not use any Iso bandwidth. 
It uses Async streams instead which are not deterministic.

> know if the HW 1394 systems support zero-copy DMA? If these are true 

I believe the raw-iso API is zero-copy.

> then we believe that if in our system design we limit the messaging to 
> less than the bandwidth of the isochronous portion of the 1394 bandwidth 

The isochronous mechanism is design to be deterministic to a certain
degree.  You are guaranteed that an iso packet can be sent every 125
us.  However, I do not believe that you are guaranteed when during the
125 us frame that your packet will be sent however.

> that we can have a deterministic control loop messaging system. Please 
> advise and thank you for your support.





