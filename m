Message-Id: <F6FC9B99-9EB0-46A0-902B-64D211B9626A@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <494F15B0-9334-4F30-9B41-891D92570649@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: Re: SPB2 Issue (cont.) was :Re: New Stack or Old Stack on PPC
Date: Sun, 9 Aug 2009 17:51:05 -0400
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
	<20090805125345.GZ10404@ltw.loris.tv>
	<4A79C87F.5060303@s5r6.in-berlin.de>
	<708B1845-B945-43E1-A6EF-A20373AA8B71@mhlabs.com>
	<C9125482-50F8-48A6-962A-25D49F64AC04@mhlabs.com>
	<4A7F3078.6060900@s5r6.in-berlin.de>
	<494F15B0-9334-4F30-9B41-891D92570649@mhlabs.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

So, I added some instrumentation to the "sbp2_status_write" handler to  
see what we were getting back, and I monitored the transactions on the  
bus while looking the output of my fw_notify calls.

It looks to me like I am getting stale data in the callback -- e.g. I  
am called every time a new packet comes back for the status FIFO write  
address, but the data that is received in the packet passed to the  
callback is actually the data from the previous packet that was  
received.

So, the SBP-2 stack keeps flushing the orb, and submitting a new one,  
and each time the Status FIFO packet is one behind -- for the previous  
ORB that was flushed.

This is what is causing the hang; it seems like when the packet goes  
missing is somewhat random, which is why sometimes it can't ID the  
device at all, and sometimes it hangs when probing the partition  
table, and sometimes it just works.

As I said, this all appears to function reliably on the old stack.

It seems to me that the AR logic is either getting confused or missing  
an interrupt.

Any suggestions as to where to look further?

Thanks!

B.J. Buchalter
Metric Halo
http://www.mhlabs.com
	





