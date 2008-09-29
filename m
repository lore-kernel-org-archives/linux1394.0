Date: Mon, 29 Sep 2008 11:19:08 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [Patch] fix two resource allocation bugs in fw-cdev.c
Message-ID: <20080929151908.GG3935@redhat.com>
References: <20080926203545.GD3935@redhat.com> <48DD6809.408@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <48DD6809.408@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Sep 27, 2008 at 12:54:01AM +0200, Stefan Richter wrote:
> Jay Fenlason wrote:
> >Bug #1: the resource_handle used to number resources will eventually
> >wrap, potentially resulting in two resources having the same handle.
> 
> OK.
> 
> >This will lead to a system crash when the wrong resource is freed.
> 
> I don't think so.  But if it would, the crashing code needed to be fixed 
> too.

It crashes.  To see the crash, replace

resource->handle = client->resource_handle++;

with something like

resource->handle = client->resource_handle;
client->resource_handle += 0x10000000;

Which'll make the handle wrap after only 256 iterations.

> >A better fix for this bug would be to use the idr functions rather
> >than keeping a linked list of resources.  I will include that in a
> >future patch.
> >
> >Bug #2: the release_client_resource() function does not check the type
> >of the resource it is being asked to free.  Because the handle numbers
> >can come directly from userspace, a malicious or buggy program may
> >free resources that it shouldn't, possibly causing a program crash.
> 
> Causing itself to crash, yes.

Yep.  When it shouldn't.

> OK.  ("c_tmp" and "c_tmp2" could be called "next" and "prev" instead, 
> and the BUG_ON is unnecessary.)

Go ahead and rename them if you want.

Of course the BUG_ON should be unneeded.  All BUG_ONs should be
unneeded.  They're all just paranoia.  Once in a great while they're
worthwhile paranoia.

...

> Although I suggested that check myself, I now think we don't need it. 
> Also, it would get in the way if we want to use FW_CDEV_IOC_DEALLOCATE 
> as a general-purpose deallocation ioctl.

But it isn't, it's the opposite of FW_CDEV_IOC_ALLOCATE, which is not
a general-purpose allocation ioctl.  And all the other allocation
IOCTLs already have their own special purpose deallocators, so I don't
see a compelling reason to change the API now.  We're better off just
fixing the code to work as documented.

			-- JF



