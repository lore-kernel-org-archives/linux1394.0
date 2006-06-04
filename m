Message-ID: <44830B8F.3070504@joow.be>
Date: Sun, 04 Jun 2006 18:34:23 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Hard lockups (was: Re: [Freebob-devel] drifting latency)
References: <200606022244.43921.rj@spamatica.se> <448173DC.8000903@joow.be>
	<4482FF2A.2040508@galiovsky.sk>
In-Reply-To: <4482FF2A.2040508@galiovsky.sk>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Galiovsky <peter@galiovsky.sk>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, freebob-devel@lists.sourceforge.net

Peter Galiovsky wrote:
> Pieter Palmers __ 03.06.2006 13:34
>  > should enable you to run without xruns. Consider switching to an RT
>  > kernel. Alternatively you can run your stuff as root, renicing it to
> 
> Everytime I try to run jackd/libfreebob 0.9.0 with realtime scheduling 
> under an -rt kernel (last I've tried with 2.6.16-rt26), the whole 
> machine freezes. It doesn't matter, if I try as a root or as an ordinary 
> user, be it with realtime-lsm or without.
I experience this too (sometimes), and I know daniel also has problems 
with this. However, these seem to be very hard to reproduce, and I 
haven't been able to figure out where this comes from.

I think it has something to do with either the hardware or something 
inside the ieee1394 kernel layer. It seems to be dependent on the kernel 
version.

First I was suspecting the RAW1394_ISO_AGAIN return value I introduced 
into libraw1394 a while ago to be causing an endless loop, but removing 
it from the freebob code didn't help.

> 
> jackd/ALSA seemed to work fine. Therefore I considered this to be 
> "experimental" so far. So, is FreeBoB supposed to be running fine with 
> -rt patched kernels?
It is supposed to, yes. I don't see any reason why this would be 
problematic. I think the only difference between having freebob running 
realtime or not is the speed at which it will interface with the kernel.

I myself am running a RT patched kernel v2.6.14 from planetCCRMA, and 
that works fine. However if I test the code on my laptop running a 
2.6.16 kernel, I have the same problems with -RT.

Also note that running freebob in realtime mode is also good for non-RT 
kernels. It gives certain threads SCHED_FIFO priority, and that is 
something that works on all kernels. The -RT versions just make it 
possible to use even lower buffer sizes.

> 
> Maybe the problem is with my computer (old T30 with P4 2.0/i845MP and no 
> APIC) or the card (TerraTec Phase X24 FW). Or maybe I'm missing some 
> critical option in the kernel config. Anyone any ideas?

I'm CC'ing linux1394-devel, maybe they have some ideas on how to track 
down this problem.

For the moment I've been ignoring this as some -RT specific problem, so 
I'd like to know if these problems also occur on normal kernels.

Greets,

Pieter



