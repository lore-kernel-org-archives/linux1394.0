Message-ID: <48E1097A.4050903@s5r6.in-berlin.de>
Date: Mon, 29 Sep 2008 18:59:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Patch] fix two resource allocation bugs in fw-cdev.c
References: <20080926203545.GD3935@redhat.com> <48DD6809.408@s5r6.in-berlin.de>
	<20080929151908.GG3935@redhat.com>
In-Reply-To: <20080929151908.GG3935@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Sat, Sep 27, 2008 at 12:54:01AM +0200, Stefan Richter wrote:
[resource type checks in deallocation ioctls]
>> Although I suggested that check myself, I now think we don't need it. 
>> Also, it would get in the way if we want to use FW_CDEV_IOC_DEALLOCATE 
>> as a general-purpose deallocation ioctl.
> 
> But it isn't, it's the opposite of FW_CDEV_IOC_ALLOCATE, which is not
> a general-purpose allocation ioctl.  And all the other allocation
> IOCTLs already have their own special purpose deallocators, so I don't
> see a compelling reason to change the API now.  We're better off just
> fixing the code to work as documented.

It _does_ work as documented.  There is no documentation about what 
happens when the API is misused, and there can't be such documentation.

One compelling reason to "change" the API now is that all deallocation 
ioctls literally do the same:  The tear down and free a resource of some 
sort, identified by its handle.  (And by a match between resource type 
and name of the ioctl, if we want to have half a dozen of these ioctls.)

Note, we currently have only two types of deallocations:
   - address range (via the generically named FW_CDEV_IOC_DEALLOCATE),
   - config ROM descriptor (via FW_CDEV_IOC_REMOVE_DESCRIPTOR).

You are going to add two further types of deallocations:
   - isochronous resource, i.e. channel or bandwidth or both,
   - isochronous receive or transmit context.

All of them are _IOW ioctls with a single u32 handle argument.

So, besides growing the API from two to four deallocators, we have the 
option to leave it at just two deallocators for all time.  If we want 
to, we can document that the client may as well use the main deallocator 
for everything and forget about that second deallocator.

Kristian mentioned in hindsight that he should have provided only one 
deallocation ioctl to begin with.  And I agree:  All of these classes of 
resources have destroy methods, and the only argument to all these 
methods is the self pointer; well, a typeless handle actually.  Having 
it statically typed by means of the ioctl name/number does not provide a 
big value IMO.  It's like if the client said "I want you to destroy this 
resource here, but I was sort of disorganized lately, so I may have 
shuffled resource handles and want you to have a look if I perhaps 
swapped handles of an address range resource and an iso resource and 
intervene in this particular case".  I think this is a rather unlikely 
mistake of all the mistakes that can be made in using an ioctl based ABI.

> it's the opposite of FW_CDEV_IOC_ALLOCATE, which is not
> a general-purpose allocation ioctl.

Having a too generic name is primarily a problem of 
FW_CDEV_IOC_ALLOCATE, not necessarily of FW_CDEV_IOC_DEALLOCATE.

It's right, FW_CDEV_IOC_DEALLOCATE isn't a general-purpose deallocator 
at the moment either.  But this has a lot to do with the fact that until 
now there have been only two types of things that can be deallocated.
-- 
Stefan Richter
-=====-==--- =--= ===-=
http://arcgraph.de/sr/



