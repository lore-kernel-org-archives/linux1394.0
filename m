Message-ID: <4794E77B.70803@joow.be>
Date: Mon, 21 Jan 2008 19:42:03 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: ISO transmit issues (old stack)
References: <4794659E.6020408@joow.be> <4794E64F.8030803@monom.org>
In-Reply-To: <4794E64F.8030803@monom.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: linux1394-devel@lists.sourceforge.net

Daniel Wagner wrote:
>> Is this reproducible for other people?
> 
> I see a lot of dropped packets but it seems to keep going on (no stall).

Have you tried with e.g.

#define PACKET_SIZE     1024
#define BUFF_PACKETS    400

or even more buffers?

I should have noted that in my original mail. The original code (513/64) 
also works for me. 1024/400 doesn't.

Greets,

Pieter

> 
> ...
> Dropped packets!
> cycle=7707 count=182500
> cycle=7823 count=182600
> cycle=7923 count=182700
> cycle=23 count=182800
> Dropped packets!
> cycle=123 count=182900
> cycle=235 count=183000
> cycle=335 count=183100
> cycle=435 count=183200
> cycle=535 count=183300
> Dropped packets!
> cycle=641 count=183400
> Dropped packets!
> cycle=741 count=183500
> cycle=858 count=183600
> Dropped packets!
> cycle=958 count=183700
> ...
> 
> $ lspci | grep FireWire
> 00:0e.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 46)
> 
> daniel
> 
> -------------------------------------------------------------------------
> This SF.net email is sponsored by: Microsoft
> Defy all challenges. Microsoft(R) Visual Studio 2008.
> http://clk.atdmt.com/MRT/go/vse0120000070mrt/direct/01/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




