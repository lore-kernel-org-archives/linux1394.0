Subject: [Fwd: RE: csr1212 status]
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1056393010.26642.7375.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 23 11:31:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

(The first time I sent this it got bounced back from the linux-devel
list.  My apologies to anyone who gets this twice.)

-----Forwarded Message-----

From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
To: Retief FG <fgretief@sun.ac.za> <fgretief@sun.ac.za>
Cc: linux-devel@lists.sourceforge.net
Subject: RE: csr1212 status
Date: 23 Jun 2003 09:58:53 -0700

On Sat, 2003-06-21 at 03:48, Retief FG  wrote:
> Hello Steve,
> 
> My orignal idea of the userspace csr1212 code was to create ConfigROM 
images that can be loaded into an EEPROM for embedded applications. 
That requires that you build a tree and generate an image file (hex,
binary, etc).  Parsing on an recovered ConfigROM image into a tree,
modifing it and generating an updated image was the most complex senario
that orignally I look at.

Sounds like an interesting tool.  I don't know the constraints of your
design, but might I suggest more of a "compiler" route.  For example,
you could have an XML representation of the ConfigROM in a source file
that can be easily modified and run it through your tool that would
generate the ConfigROM image that gets loaded into the EEPROM.

> 
> Will the userspace library need to construct a tree directly from a
remote node?  If not, the userspace code only need to share the keyval
tree maintance functions. Simplified generate/parse functions can be
used without the need for callback functions and the works.

The read_bus() callback as would be used by the parse function will be
needed regardless of who uses it.  The bus code, whether inside the
kernel, or not, will not know where directories and leaves are located
outside the ConfigROM space before parsing.  It'll be even more crucial
if the parsing is done "on demend" to deal with the problem that Ben
brought up about most IEEE 1394 devices only supporting quadlet reads in
the ConfigROM space.

> 
> The library could be written so that it supports csr trees both inside
the kernel and userspace.   Trees in userspace will mostly be used for
the above senario. Thus a program should be able to generate rom images
without a kernel driver being present.
> 
> In kernel trees would require a kernel interface (IOCTL, read/write,
etc. ) to access the tree from userspace.  So the library only need to
be up to date with the kernel interface.   The library should provide a
single API to the application.  Inside the library, the distinction
between userspace/kernel space tree can be made. 

I suppose a flag could be added to csr1212_keyval to indicate where the
tree it belongs to is located.

> 
> Thus to prevent code duplication, we could use the keyval tree
maintance code in both the library and kernel driver.  The kernel API
would be IOCTL calls to these keyval tree maintance functions.   In
userspace, we can call these functions directly.    Then only the
generate/parse functions need to be different.

The library would have to provide wrapper functions for the keyval tree
manipulation code and make the keyval tree manipulation code private to
the library.  The wrapper functions would make the determination of
where the tree is located and use either the kernel interface, or the
local keval manipulation functions.

> 
> Anyway, these are just some thoughts.  I can start to work on the
userspace library if you like.   

That'd be great.  I'd still like to know how csr1212.[ch] will be
distributed in both kernel and user space without making a copy that
will require manually updating both sets of source code.

Ben,
Would it make sense to startup another repository for the IEEE 1212 user
space library code?


> 
> Cheers
>   Francois
> 
> 
> -----Original Message-----
> From:	Steve Kinneberg [mailto:kinnebergsteve@acmsystems.com]
> Sent:	Fri 6/20/2003 11:51 PM
> To:	Ben Collins
> Cc:	Retief FG <fgretief@sun.ac.za>; Linux1394 Devel
> Subject:	Re: csr1212 status
> 
> I have a couple of questions about using the exact same code files for
> both user space and kernel space.  One is logistical and the other is
> technical.
> 
> 1. How will the user space code be distributed?  I assume that at some
> point it will get wrapped up into a tar ball with autoconf and friends.
> If so, won't that make it hard to keep the same source files in both the
> kernel and the tar ball?
> 
> 2. This one's a bit more complicated and harder to describe.  I can see
> potential usage of the csr1212 code to be used by bus code that exists
> completely in kernel space, completely in user space, or in both kernel
> and user space; Linux 1394 meets the latter criteria.
> 
> Because of this, I'm not sure how to maintain the Config ROM tree in a
> manner that is easily accessible to both kernel and user space,
> particularly with the same code.  What I envisioned happening is that
> the tree of keyvals would be the master copy of the Config ROM
> information and if a driver modified the tree (addition or removal), it
> would notify the core bus code, and the core bus code would re-generate
> the Config ROM image and issue a bus reset (or equivalent for non-1394
> busses).
> 
> I can see solving the kernel space only and kernel/user space access
> with a different libcsr1212 implementation that would be akin to
> libraw1394 and raw1394.  Unfortunately, that leaves out a user space
> only bus implementation.
> 
> Do you have any ideas about this?
> 
> Thanks,
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve at acmsystems dot com
> 
> 
> 
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




