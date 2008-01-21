Message-ID: <4794E9C1.5040204@monom.org>
Date: Mon, 21 Jan 2008 19:51:45 +0100
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: ISO transmit issues (old stack)
References: <4794659E.6020408@joow.be> <4794E64F.8030803@monom.org>
	<4794E77B.70803@joow.be>
In-Reply-To: <4794E77B.70803@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

>> I see a lot of dropped packets but it seems to keep going on (no stall).
> 
> Have you tried with e.g.
> 
> #define PACKET_SIZE     1024
> #define BUFF_PACKETS    400

No.

> or even more buffers?

Hmm, with 512/64 it stop at one point (count ca 10000). I thought that was on purposes.
With 1024/400 it runs up to cycle=2636 count=1000200 without a packet drop. I guess
that's because 64 packets in the buffer are too small for my system.

With 1024/1000 it runs also fine.
With 2048/1000 dito
With 4096/1000 it hangs. dmesg gives me:

ohci1394: fw-host0: IT DMA error - OHCI error code 0x04

daniel



