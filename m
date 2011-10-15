Message-ID: <4E99E92B.6020408@ladisch.de>
Date: Sat, 15 Oct 2011 22:12:27 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: fix isochronous DMA synchronization
References: <4DC960B2.40406@ladisch.de>	<20110510203826.17d1ad91@stein>	<4DCAAEFF.8060907@ladisch.de>	<20110517223618.43633eee@stein>	<4DD36B16.6040802@ladisch.de>	<4E920ABE.8070100@ladisch.de>
	<20111015171523.434f47c8@stein>
In-Reply-To: <20111015171523.434f47c8@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 10/15/2011 05:15 PM, Stefan Richter wrote:
> firewire_ohci 0000:04:00.0: DMA-API: device driver tries to sync DMA memory it has not allocated [device address=0x00000000cedaa400] [size=1024 bytes]
> ...
>  [<ffffffff811326a5>] check_sync+0xce/0x446
>  [<ffffffff81132ad9>] debug_dma_sync_single_for_device+0x39/0x3b

I can reproduce this with any iso driver (cdev, snd-*).

> Not sure ... whether DMA debugging turns itself off after first alarm
> like lockdep... would it?

There are options to get more errors, but you wouldn't want to see
a backtrace for every packet ...

> I can look further into it next week unless it is already obvious to
> you what is going on.

The DMA debugger complains about the _second_ packet that does not start
at a page boundary ...


Regards,
Clemens



