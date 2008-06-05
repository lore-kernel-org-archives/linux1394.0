Message-ID: <48487D14.3090709@s5r6.in-berlin.de>
Date: Fri, 06 Jun 2008 01:56:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #2: add support for ISO resource management
References: <20080605153131.GA24375@redhat.com>
In-Reply-To: <20080605153131.GA24375@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, zaitcev@redhat.com

Jay Fenlason wrote:
> Because Stefan Richter's "implement
> broadcast_channel CSR for 1394a compliance" patch is not yet in HEAD,
> this patch includes it.

I refreshed your patch against all current firewire patches and posted 
the result at http://me.in-berlin.de/~s5r6/linux1394/pending/.  (I took 
out the portions from the "...1394a compliance" patch and resolved a 
conflict with patch "firewire: remove unused struct members".)

Before you post your next update, could you please address as many of 
Kristian's and others' comments as possible?

Once for example the "allocate/ reallocate/ deallocate a resource" 
functionality is factored out of fw-cdev.c, the code should also be 
easier to read.

I also would like to see the next submission broken up into more than 
one patch, as far as it can be divided by separate functionality (e.g. 
split out the broadcast_channel stuff, as mentioned in the other post).

One remark about the patch title:  You add client-side iso resource 
management.  It should not be mistaken for Iso Resource Manager support.

> Again, this is not a final patch, so don't bother commenting on the
> coding style violations.

BTW, the most important bits in CodingStyle are not the ones about 
spaces and braces; it's the bits about breaking up the code into compact 
functions and about using good names.  You know what I'm talking about. :-)

Also, I for one am trained to read code in the canonical linux kernel 
whitespace format, hence am quicker to read that than differently 
formatted code.  I even am mildly tempted to reformat and repost your 
patch before reviewing it.

> First we need to agree on an ABI. . .

Well, I think there are at least already the following agreements:
   - Use several ioctl numbers, instead of one ioctl number plus
     sub-ioctl numbers in the ioctl data.
   - Whether an iso resource is to be auto-reallocated and auto-
     freed should be decided when it is allocated, not anytime
     after allocation.
   - It is not necessary to allocate more than one channel in a
     single ioctl.
   - A portion of bandwidth allocated should be an identifiable
     client resource, similar to a descriptor client resource
     (i.e. identifiable by handle).  That handle is used by the
     client to deallocate this same amount of bandwidth, if it
     desires to deallocate it before close().  That handle is IMO
     also useful to the client to react on reallocation failures.
     (It helps to figure out which activity to stop for lack of
     this particular resource.)

If we put a handle onto bandwidth (if auto-managed), then we should 
probably also do this with a channel (if auto-managed), even though the 
channel number itself could be its handle.

We could even combine channel and/or bandwidth into a single client 
resource.  Keeping them separate may perhaps make the involved kernel 
code a little bit simpler.  OTOH combining them perhaps makes the 
userspace API simpler.

> Like the previous patch, this one creates a new spinlock: the
> device->client_list_lock, which only protects the client_list in the
> device.  This allows client_device_bus_reset() to not deadlock when it
> calls fw_send_request(), which needs the card->lock.

I believe you can use a mutex for this lock.  Then you can call 
GFP_KERNEL allocations and other potentially sleeping functions inside 
client_device_bus_reset.

> The RESOURCE_REALLOCATED event is required because otherwise userspace
> will not know how long to wait after a BUS_RESET event before assuming
> it can continue using resources that were allocated with
> REALLOCATE_AFTER_BUS_RESET.

Is that so?  Why not perform reallocation before enqueuing the bus reset 
event? --- OTOH this order may actually not be required.  Application 
code simply always assumes that reallocation succeeds.  Only if it was 
notified of a reallocation failure of an auto-managed resource, it has 
to spring into action and stop the respective stream.  I.e. only tell 
the shocking bad news, not the boring good news.

Application/ library folks please correct me if I missed something.


[Grr, the day is already over.  I was about to continue with 
line-by-line comments.]
-- 
Stefan Richter
-=====-==--- -==- --==-
http://arcgraph.de/sr/



