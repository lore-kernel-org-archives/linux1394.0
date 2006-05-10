Message-ID: <44622C2F.8010908@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be> <44611189.6060709@s5r6.in-berlin.de> <4461B23E.90208@joow.be> <4461D122.3070001@s5r6.in-berlin.de> <44621282.3020202@joow.be>
In-Reply-To: <44621282.3020202@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 10 11:11:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> Stefan Richter wrote:
>>  - flags of special importance like error condition flags or the bus
>>    reset flag may generally occur together with transmit or receive
>>    event flags,
> 
> The thing is that I don't recall seeing any "cross-flag" influence in 
> the interrupt handler, i.e. it looks as if it is independant of the 
> processing order.

You may very well be right. I will look closer into it.

[...]
> I'm trying to obtain detailed measurements for cpu usage, cache
> performance, branch prediction, and so on. But getting these
> measurements done isn't very easy.

It's hard, yes, since it is a very complex system with little chance to 
eliminate important factors outside of the 1394 subsystem. Many long-run 
tests + statistics may help but are of course tedious.

[...]
> So basically there is no really high frequency behaviour for ASYNC 
> interrupts, except for eth1394? That would mean that adding the bypass 
> saves cpu.

There can generally be very high interrupt frequencies during 
asynchronous transmissions. (Especially once we implement gap count 
optimization which may happen every moment. ;-) But we have to look at 
the applications. Besides sbp2 and eth1394, there are no other 
performance-hungry async applications in kernelspace. (Out-of-tree 
projects don't count here; they can modify in-tree drivers like ohci1394 
to adapt them to their needs.) Oracle's Endpoint is an example for a 
very high-volume async application implemented in userspace. However, 
applications of this kind are arguably less affected by suboptimal CPU 
utilization than many isochronous applications.
-- 
Stefan Richter
-=====-=-==- -=-= -=-=-
http://arcgraph.de/sr/



