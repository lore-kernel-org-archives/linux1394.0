Message-ID: <4969B68E.2050008@s5r6.in-berlin.de>
Date: Sun, 11 Jan 2009 10:06:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 06/11] firewire: cdev: add ioctls for manual iso	resource
	management
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>	<tkrat.f364570373ba8da5@s5r6.in-berlin.de>	<1231643968.3538.59.camel@localhost.localdomain>
	<1231656885.3538.67.camel@localhost.localdomain>
In-Reply-To: <1231656885.3538.67.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> On Sat, 2009-01-10 at 19:19 -0800, David Moore wrote:
>> One problem is that when you do ALLOCATE_ONCE or DEALLOCATE_ONCE your
>> request is not assigned a handle.  Thus, it is difficult to match up
>> your request with the event that signals completion.  I think it would
>> be good to allocate a handle, at least until the allocation is complete,
>> and then release the handle.  Same with DEALLOCATE_ONCE -- assign a
>> handle to the deallocation, and then release it after the event is
>> generated.  What do you think?
>>
> 
> Actually, I'm being silly.  The closure is a better way to match up
> request to completion.  A handle might get reused in rapid succession
> anyway so we can't rely on it for doing the match.

Right, the idea is that the closure is the client's thing, opaque to
kernel, and handle is the kernel's thing, opaque to the client.

In case of the _ONCE ioctls, it obviously keeps kernel code simpler to
not put them into idr, and to not think up a unique handle.

The client needs to make closure as unique as he needs it.  In case of
some ioctl--event pairs, the event data contain some other properties
which could uniquely identify the ioctl-event pair depending on what the
client is doing.  E.g. the CSR offset and length of an async
transaction, or the channel number of an iso channel allocation could be
unique properties from a client's POV.  Then the closure could for
example be a callback function pointer which is used for all events of
the respective type.

In other cases, notably library code which cannot make assumptions about
what the application program's sequence of requests will be, closure is
really the only unique identifier.  One obvious way to make it unique is
to make it the address of a malloc'd datum.  This datum can e.g. be a
struct with a callback function pointer, backpointer to the client data,
etc.

All that said, /if/ it allows for simpler client code if the kernel's
handle is unique too (or at least unique per event type, and we assume
that clients don't mix ALLOCATE and ALLOCATE_ONCE), we could have a
simple running counter to assign a handle to these _ONCE ioctls and
events.  If we even wanted to have uniquenes accross ALLOCATE and
ALLOCATE_ONCE, we would have to put _ONCE requests into the idr and
modify some of the code which looks into the idr.

Another thing:  Handles of things which we manage in the idr are only
unique during their lifetime.  Would it be beneficial to clients if we
stretch that somewhat?  We could add a bookkeeping of the last assigned
handle and use idr_get_new_above() to allocate new ones.  I suppose this
will increase memory footprint of the idr, and we should wrap the last
handle counter at some point.

However, I would still like it better if clients treat handle as an
implementation detail of the kernel and only use it for the designated
purpose of deallocation ioctls (free address ranges, free automated iso
resource allocations, etc.).
-- 
Stefan Richter
-=====-==--= ---= -=-==
http://arcgraph.de/sr/



