Message-ID: <48E89330.2090604@s5r6.in-berlin.de>
Date: Sun, 05 Oct 2008 12:13:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Final words on 2.6.28 firewire-cdev ioctl additions?
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I'd like to get some last advice for the Juju userspace API/ABI 
additions which are planned post 2.6.27, i.e. hopefully pre 2.6.28-rc1.

1.)  Multiple iso DMA contexts (and mmap()ings) per fd?

An iso DMA context is one of the "client resources" which can be 
allocated and deallocated by the client for a fw-cdev file descriptor. 
Other client resources are
   - IEEE 1394 address ranges on the local node,
   - descriptors in the local node's config ROM,
   - soon iso channel allocations and/or iso bandwidth allocations.
Each client resource is identified by fd and handle.  We can have 
several client resource instances of any of the resource types per fd.

Only iso DMA contexts are at the moment limited to one instance per fd, 
and their destructor isn't an ioctl(fd, ...) but close(fd).

Jay already sent me a patch which expands fw-cdev to create more than 
one iso DMA context per fd and to destroy contexts by ioctl.  I would 
say we should go ahead with this plan since it seems to me that it makes 
the firewire-cdev API a bit easier to understand and use.  The necessary 
patch adds about 160 lines to fw-cdev.c but this can perhaps be brought 
down a little bit by refactoring.

2.)  Different destructor ioctls per client resource type?

Right now we have destructor ioctls for
   - IEEE 1394 address ranges on the local node,
   - descriptors in the local node's config ROM.
Soon there will perhaps also be destructors for
   - iso channel allocations and/or iso bandwidth allocations,
   - iso DMA contexts.

All of these ioctls simply take an u32 handle as argument, so they could 
actually be a single ioctl which works for any of the four types of 
client resources.

The opinions so far:  Jay was in favor of different (statically typed) 
destructors.  I was in favor of a single destructor.  (The descriptor 
destructor would then be redundant but kept forever for compatibility.) 
Kristian designed the API with the two statically typed descriptors but 
recently said on IRC he should have done it with a single descriptor.

So it's a draw at the moment, except that Jay is doing all the work and 
hence overrules me. :-)  Besides, unlike Jay I never developed any 
client code.  I suppose it doesn't matter at all to client 
implementations whether there are different ioctls or a single one.  Jay 
says that the statically typed ioctls make the ABI safer to use.  OTOH, 
a single ioctl would reduce the in-kernel code, though only by a trivial 
amount.

3.)  Misc.

There will be OHCI timestamp export with the necessary ABI version 
number increment.  All currently existing production clients (libraw1394 
and libdc1394) will continue to work with ABI version 2 just like with 
version 1.  Future clients, notably libdc1394 and possibly a future 
ffado port, will benefit from version 2; whether they continue to 
support version 1 is their maintainer's decision.

There will be the "send broadcast request" ioctl.

There will be no "query iso resource client resources" ioctl which lists 
which iso resources are currently held by the client; see Jay's iso 
resource management patch v3.  The client already knows this from the 
events generated after allocation and reallocation; the query ioctl 
would do nothing more than to generate the same events.  In this matter 
my opinion overrules Jay's for a reason which escapes me at the moment. 
:-)  (There will be a "read IRM's Channels_Available and 
Bandwidth_Available" ioctl though, which happens to have the same number 
and argument format as the "allocate iso resource" ioctl.)

Thanks for any educated opinions and advice, if you have any,
-- 
Stefan Richter
-=====-==--- =-=- --=-=
http://arcgraph.de/sr/



