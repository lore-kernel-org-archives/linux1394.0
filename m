Subject: Re: dropped cycles not reported by libraw1394
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47643227.2030103@joow.be>
References: <47643227.2030103@joow.be>
Date: Sat, 15 Dec 2007 16:30:59 -0500
Message-Id: <1197754259.27414.34.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2007-12-15 at 20:59 +0100, Pieter Palmers wrote:
> Hi all,
> 
> I'm experiencing some weird behavior on libraw1394. It looks as if there 
> are cycles skipped without libraw1394 setting the dropped parameter of 
> the callback to a nonzero value.
> system is unbuntu gutsy,
> Linux ox-D820 2.6.22-14-rt #1 SMP PREEMPT RT Mon Oct 15 01:05:51 GMT 
> 2007 i686 GNU/Linux
> old stack
> libraw1394 1.3.0
> 

Yes, I recall having this problem several months ago in some code I was
working on.  After digging down into the kernel code, I think I came to
the conclusion that the "dropped" argument is not actually used to store
the number of dropped packets.  If I remember correctly, it actually
only tells you if the DMA program has stopped and restarted again due to
a user-induced buffer overrun.

I don't think there is a general purpose way of discovering dropped
packets.  You need to rely on your higher-level protocol.

Someone please correct me if I'm wrong though.

-David




