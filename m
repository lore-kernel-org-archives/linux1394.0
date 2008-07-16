Message-ID: <487E6B1C.8080609@s5r6.in-berlin.de>
Date: Wed, 16 Jul 2008 23:41:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Packet-per-buffer support
References: <1216186903.5831.18.camel@pisces.mit.edu>	<1216232293.26078.3.camel@dmoore.corp.google.com>	<20080716182728.10467.qmail@stuge.se>
	<487E4194.10600@s5r6.in-berlin.de> <487E58CE.10903@joow.be>
In-Reply-To: <487E58CE.10903@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> when talking to the RT patch maintainers, I uncovered one 
> problem with the 1394 drivers that make the RT patches very ineffective 
> for them. The issue is that most of the work is deferred to a tasklet. 
> This is good practice for normal kernel drivers, but is actually 
> counterproductive for the RT-patched kernels.

There was actually a review comment along these lines in one of the last 
reviews before or at upstream merge of the new drivers.  Was it even 
Ingo who brought it up?  Nevertheless we obviously kept the split into 
the absolute-minimum IRQ handler and AR/AT/IR/IT/busreset tasklets.

> The RT people's solution proposal is to include a patch for the 1394 
> drivers into the RT patchset that moves RT-sensitive work back into the 
> main interrupt handler. It might look counterintuitive, but with 
> threaded handlers there is not really a need for tasklets. Although they 
> can still be very handy since all non-RT work can be offloaded to 
> tasklets, while all (possibly) RT work can be done in the thread handler 
> itself.

We can revisit this topic anytime, also in the context of vanilla Linux. 
On a loosely related note, while I am currently looking into fw-core's 
"lockup after 256 bus resets" bug, I am wondering whether much of the 
bus reset tasklet's duties wouldn't be better done in a workqueue job, 
i.e. in a kernel thread context.  But I'm not up to speed about the kind 
of work that happens in IT and IR event handlers (in the new drivers, 
and even less so in the old drivers) and which of that work could or 
should be pushed down into the IRQ handler or up into process context. 
Yet more stuff to read up about...
-- 
Stefan Richter
-=====-==--- -=== =----
http://arcgraph.de/sr/



