Message-ID: <4765351A.7070402@joow.be>
Date: Sun, 16 Dec 2007 15:24:26 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: dropped cycles not reported by libraw1394
References: <47643227.2030103@joow.be>
	<1197754259.27414.34.camel@pisces.mit.edu>
In-Reply-To: <1197754259.27414.34.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Sat, 2007-12-15 at 20:59 +0100, Pieter Palmers wrote:
>> Hi all,
>>
>> I'm experiencing some weird behavior on libraw1394. It looks as if there 
>> are cycles skipped without libraw1394 setting the dropped parameter of 
>> the callback to a nonzero value.
>> system is unbuntu gutsy,
>> Linux ox-D820 2.6.22-14-rt #1 SMP PREEMPT RT Mon Oct 15 01:05:51 GMT 
>> 2007 i686 GNU/Linux
>> old stack
>> libraw1394 1.3.0
>>
> 
> Yes, I recall having this problem several months ago in some code I was
> working on.  After digging down into the kernel code, I think I came to
> the conclusion that the "dropped" argument is not actually used to store
> the number of dropped packets.  If I remember correctly, it actually
> only tells you if the DMA program has stopped and restarted again due to
> a user-induced buffer overrun.
> 
> I don't think there is a general purpose way of discovering dropped
> packets.  You need to rely on your higher-level protocol.
> 
> Someone please correct me if I'm wrong though.

If we assume that the device is sending a packet on every cycle (which 
it is), and the DMA hasn't restarted, there is no reason for libraw not 
to present the packet to my program.

Unless it wasn't received correctly or the host controller has some 
issues. Or a bug in libraw.

I'm going to try another cable and another host controller.

Greets,

Pieter



