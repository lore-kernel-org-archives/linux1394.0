Message-ID: <440BDC19.6070905@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Setting BusID
References: <BasiliX-1.1.0-1141580431440b228f4b31c@charon.bcc.bilkent.edu.tr>
In-Reply-To: <BasiliX-1.1.0-1141580431440b228f4b31c@charon.bcc.bilkent.edu.tr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  5 22:55:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: polat@ee.bilkent.edu.tr
Cc: linux1394-devel@lists.sourceforge.net

polat@ee.bilkent.edu.tr wrote:
> Is there a way to make the kernel support bus IDs other 
> than 0x3FF? (By changing somewhere in the kernel)

There are certainly ways. I guess it would involve at least the 1394 
core layer, the 1394 low level drivers, and perhaps the interface 
between those two layers (in particular, the struct hpsb_packet). What 
to add there depends on what you are trying to accomplish --- both if 
you want to implement a custom bridging solution or an 1394.1 compliant 
bridge.

As starting points, I suggest you look into the OHCI spec (for hints on 
what to change in ohci1394) and the packet creation routines in 
ieee1394_transactions.c (for possibly required changes or additions to 
the 1394 core). nodemgr.c would be a place to look at if you also need 
high-level IRM or BM functions.
-- 
Stefan Richter
-=====-=-==- --== --==-
http://arcgraph.de/sr/



