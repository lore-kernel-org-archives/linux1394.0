Message-ID: <46CDFE63.2040100@s5r6.in-berlin.de>
Date: Thu, 23 Aug 2007 23:38:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
References: <200708232040.l7NKeUJV013985@cichlid.com>
In-Reply-To: <200708232040.l7NKeUJV013985@cichlid.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Burgess <aab@cichlid.com>
Cc: linux1394-devel@lists.sourceforge.net

Andrew Burgess wrote:
>> The buffer size related patch was about asynchronous reception into ARM
>> buffers.  Isn't Andrew's trouble with isochronous reception?
> 
> I don't even know. Its test-mpeg2.

I can only tell from glancing over the sources; I don't know the
protocols involved.  Test-mpeg2 does a little bit of asynchronous
transmission to set everything up.  I'm not sure whether this also
involves setting up CSRs (ARM = address range mappings) on the local
node, and hence asynchronous reception.

The rest, i.e. all of the actual data, is transferred isochronously.
The kernel driver infrastructure used for this is called rawiso interface.

...
>> the patch
>> tried to fix lockups by removing locks around critical sections which
>> need lock protection.
> 
> Yeah, I knew it was a hack but I've been changing hardware and writing
> test programs for a week now and was getting desperate for a work
> around. I thought I had a chance since I only had one process using
> firewire.

There is still concurrency in the kernel:  Interrupt handlers and
so-called tasklets in particular, furthermore (but with less importance
for the problem at hand) kernel threads.

>>> Compiling now...
>>> What do you think my chances are?
> 
>> The way to fix deadlocks is to find them and get the algorithms right,
>> not replace lockups by data corruption.
> 
> Yes. Didn't work anyway. Locked up after 92MB...

Locked up with all spin_lock_irqsave/spin_lock_irqrestore made a no-op
in raw1394.c?

Perhaps it is a panic in atomic context rather than a deadlock.

...
> I do have all the mutex debug stuff turned on as well as the nmi soft
> lockup detection turned on. Wouldn't that catch deadlocks?

I don't know if soft lockup detection catches everything, IOW, if it
guarantees that you will see the stack trace.  But you do have a text
console in front during testing, not X11, right?

>> I don't believe it's something as easy as sleeping in atomic context.
> 
> Plus I have enough debug options turned on to get a warning for those.
> 
> Do you have any suggestions where my time would be best spent?

Alas not yet.

If you don't want to set up a serial console but you do have another PC,
maybe read up on how to set up a netconsole.
linux/Documentation/networking/netconsole.txt

Something similar can even be done via FireWire with the tool Firescope,
utilizing the feature of OHCI-1394 controllers that they can read and
write memory independently of the CPU's interrupt handler.
ftp://ftp.firstfloor.org/pub/ak/firescope/
Minimal documentation is in the tarball.
-- 
Stefan Richter
-=====-=-=== =--- =-===
http://arcgraph.de/sr/



