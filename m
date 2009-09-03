Message-ID: <4A9FF6D6.6000706@s5r6.in-berlin.de>
Date: Thu, 03 Sep 2009 19:03:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	
	<1249656488.3886.36.camel@localhost.localdomain>	
	<4A7C7749.9080209@s5r6.in-berlin.de>	
	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>	
	<4A9E7629.60007@s5r6.in-berlin.de>
	<1251902998.3383.15.camel@localhost.localdomain>
In-Reply-To: <1251902998.3383.15.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

David Moore wrote:
> On Wed, 2009-09-02 at 15:42 +0200, Stefan Richter wrote:
>> At this point I'm (still) in the dark how the firewire-cdev interface 
>> presents streams with interleaved smaller-sized packets to userspace. It 
>> all seems to work magically although it shouldn't.
[...]
> libraw1394 works identically between both dual-buffer and
> packet-per-buffer kernels because of some clever tricks:
> 
> - It queues each receive buffer with a header_length of 4 bytes.  This
> means that only one packet will fit in each buffer before moving on to
> the next with dual-buffer (because the header fills up).  Dual-buffer
> behaves much like packet-per-buffer in this specific case.
> 
> - It queues each receive buffer with a payload length equal to a power
> of two.  This means that a packet never crosses a page boundary, which
> if it did, would require two dual-buffer descriptors and enable two
> packets to "sneak into" the space allocated for one in certain
> pathological conditions of dual-buffer support.

Ah, that's why it works.  This is really good to know, also from the POV 
of the one existing and at least one anticipated kernelspace driver 
which use firewire core's iso API.

> But you're right that in the general case, it is _very difficult_ for a
> general userspace application using firewire-cdev to guarantee identical
> behavior under both dual-buffer and packet-per-buffer conditions.  Last
> summer I attempted some fix-up code in the kernel to make them behave
> the same, but that effort was ultimately unsuccessful because
> dual-buffer and packet-per-buffer behave so differently.

In that light it's fortunate that the iso part of the kernel--userspace 
ABI is under-documented.  That way, aspiring users of this interface 
need to look at how the two prominent consumers of the ABI use it 
(libraw1394, libdc1394) or consult with linux1394-devel.  :-/

I'd say let's wait and see whether there will be interest to use the iso 
part of the ABI without libraw1394 or libdc1394 as middleman.  If so, we 
may have to revise the ABI once more, such that it becomes 
deterministic, e.g.:
   1.  change FW_CDEV_IOC_CREATE_ISO_CONTEXT to always create a
       packet-per-buffer DMA context,
   2.  add a second create-iso-context ioctl which creates a dual-buffer
       DMA context if the controller supports that.  If there is no
       hardware support, that new ioctl should either
   2.a fail or
   2.b create a packet-per-buffer DMA context which is forced to behave
       like dual-buffer in the apparently only possible way:
       by memcpy()ing all payloads such that they are contiguous.
Or simpler:  Leave FW_CDEV_IOC_CREATE_ISO_CONTEXT as it is but add a way 
to the API to tell userspace which kind of IR DMA context is going to be 
created, and let userspace deal with the drawbacks and pitfalls of the 
mode that happens to be available.
-- 
Stefan Richter
-=====-==--= =--= ---==
http://arcgraph.de/sr/



