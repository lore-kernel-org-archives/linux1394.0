Message-ID: <47BC79EE.50907@s5r6.in-berlin.de>
Date: Wed, 20 Feb 2008 20:05:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>	<1203446333.28871.8.camel@aries.csail.mit.edu>	<47BC48A1.2010105@control.lth.se>
	<47BC51C9.6000102@control.lth.se>	<1203524791.21593.31.camel@pisces.mit.edu>	<47BC5753.9000306@control.lth.se>	<1203528165.21593.47.camel@pisces.mit.edu>	<47BC6E15.9000001@control.lth.se>
	<1203532268.8650.7.camel@aries.csail.mit.edu>
In-Reply-To: <1203532268.8650.7.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> On Wed, 2008-02-20 at 19:14 +0100, Anders Blomdell wrote:
>> Should create_iso_context then check that the file descriptor has allocated the
>> channel that is specified?
> 
> No, you might be listening to a single ISO channel on two hosts at once
> -- but only one of those hosts had to initialize the streaming device
> and allocate the channel/bandwidth.

That's right.  More generally spoken:  For each iso channel, there is 
0..1 talking node and 0..n listening nodes.  Any one (but not more than 
one) out of all of the nodes on the bus (including nodes which neither 
listen nor talk to the channel) could be the one which allocates, and/ 
or re-allocates, and/ or deallocates the isochronous resources.  Which 
node is responsible for these tasks is not specified in IEEE 1394 but 
should be specified in higher-level protocol specifications.

>>> 2.  Those allocations should be automatically re-established after a bus
>>> reset, when they are otherwise discarded by the IRM.
>> Where is the channel allocations transferred to the IRM (or BM) now?
> 
> There is no kernel code for that if I understand you correctly.  You can
> look at the libraw1394 source (the juju version -- may only be available
> as a Fedora SRPM) for an example of manual user-space allocation.
> However, that's not what we want because it requires opening the device
> file of the device that contains the IRM.  Instead, we want the kernel
> to directly communicate with the IRM device.  I don't think there's any
> code in the kernel for anything similar yet.

BTW, here is a description of the necessary communication with the IRM, 
for those who don't have the spec handy:
http://marc.info/?l=linux1394-devel&m=109979055921850
(beneath "How does a atbitrator to do bandwidth reservation ??")
This description is somewhat incomplete though since it doesn't mention 
the optimized variant of the procedure as per IEEE 1394a.

>>> 3.  There should be an extra argument for allocation that would let you
>>> choose whether or not the allocation is automatically released if the
>>> file descriptor is closed.  
>> What rationale is there for keeping an allocation after a close?
>>
> 
> Similar to above -- you may want to set up a transfer in one application
> (or host), but do the listening in another application (or host).

Right, allocating process and deallocating process may in general 
differ, and even allocating node and deallocating nodes may differ.  The 
most often occurring case will be though that allocating process and 
deallocating process are identical.
-- 
Stefan Richter
-=====-==--- --=- =-=--
http://arcgraph.de/sr/



