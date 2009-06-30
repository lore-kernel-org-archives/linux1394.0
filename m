Message-ID: <4A4A668E.1070804@s5r6.in-berlin.de>
Date: Tue, 30 Jun 2009 21:25:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Any patch for "kernel BUG
	at	drivers/ieee1394/ieee1394_transactions.c:202!"?
References: <4A34D635.5010500@gmail.com>	<27dd34e60906182317x44d9c20t53500249ae055802@mail.gmail.com>	<20090619104753.32478.qmail@stuge.se><27dd34e60906291944o35fef860y5cd853127ad62b5f@mail.gmail.com>	<4A4A437C.5070404@s5r6.in-berlin.de>
	<001a01c9f9ab$59c16460$9c03b988@ampex.com>
In-Reply-To: <001a01c9f9ab$59c16460$9c03b988@ampex.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Li-Juen Hwang <lwen@ampex.com>
Cc: linux1394-devel@lists.sourceforge.net

Li-Juen Hwang wrote:
> Hi,
> 
>     I got a panic as the following when my application
>     sent 128K byte buffer via  raw1394_start_write().

The raw1394 kernel driver should check for valid request lengths, yet it 
doesn't.  This is quiet a serious oversight in the driver.

>     The problem does not occur when i send 2k a time,
>     but i don't know if size is related to this problem.
>     Is this a known problem? Is there patch for it if known.
>     Thanks.
> 
>     Li-Juen

I don't remember any earlier report of this particular bug.  But I think 
there has been some discussion before about what can validly be sent 
through (lib)raw1394's asynchronous IO functions.

...
> kernel BUG at drivers/ieee1394/ieee1394_transactions.c:202!
...

This is a check whether a transaction label is attempted to be freed 
which hasn't been allocated yet, or was already freed.  However, since 
this check is being tripped by the hpsbpkt_thread in your case, which is 
the regular packet completion path, the actual problem here is perhaps 
not a free-unallocated or double-free, but a memory corruption of the 
bitmap in which we track transaction label usage.
-- 
Stefan Richter
-=====-==--= -==- ====-
http://arcgraph.de/sr/



