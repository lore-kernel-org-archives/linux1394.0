Message-ID: <43C2D37E.30703@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: A Curiosity: What invokes sbp2_handle_status_write?
References: <432F0EFA.7080303@nomadics.com> <20050920213237.GE1114@conscoop.ottawa.on.ca> <43308803.6010806@nomadics.com> <20050921193759.GQ1114@conscoop.ottawa.on.ca>
In-Reply-To: <20050921193759.GQ1114@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  9 13:21:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 <linux1394-devel@lists.sourceforge.net>
Cc: Jody McIntyre <scjody@modernduck.com>, Virgil Smith <virgil@nomadics.com>

Jody McIntyre wrote on 2005-09-21:
> On Tue, Sep 20, 2005 at 05:06:59PM -0500, Virgil Smith wrote:
> 
>>I'm still interested if anyone understands what invokes 
>>sbp2_handle_STATUS_write.  If nothing does then I'd be interested in why 
>>this ~150 line routine that sounds as if its vital to processing the 
>>results of any command sent to the hardware, but never runs, is just 
>>lying around.
> 
> That routine has nothing to do with physical DMA.  I've seen it get
> called with physical DMA on, for example as a response to a login
> request.  I'm not sure what conditions cause it to be called - see the
> sbp2 spec.

Well, to wrap this old thread up:

As the discussions about ALi chips have shown, the explanation is 
actually in the OHCI spec. sbp2_handle_STATUS_write is called on most 
OHCI LLCs because they have a hardwired limit of physical range below 
sbp2's status FIFO address. It is _not_ called on OHCI chips which allow 
to extend the physical range beyond that --- and ohci1394 actually 
always tries to do this (presumably has ever been doing so). Which is 
why sbp2's login always fails with such chips.
-- 
Stefan Richter
-=====-=-==- ---= -=--=
http://arcgraph.de/sr/



