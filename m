Message-ID: <4CC46A1F.80309@s5r6.in-berlin.de>
Date: Sun, 24 Oct 2010 19:17:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Changes to the FireWire kernel drivers in Linux 2.6.36
References: <4CC4312B.3040306@s5r6.in-berlin.de>
	<4CC4506C.6090200@witherden.org>
In-Reply-To: <4CC4506C.6090200@witherden.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Freddie Witherden <freddie@witherden.org>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Freddie Witherden wrote:
> On 24/10/2010 14:14, Stefan Richter wrote:
>>   - FW_CDEV_VERSION, defined in <linux/firewire-cdev.h>, is no longer being
>>     updated.  Old libraw1394 code misused this constant.  If your code needs
>>     to handle different firewire-cdev.h file versions, have a look at
>>     current libraw1394 code how it can be done.  Basically, check for
>>     particular defined ioctls and event types.
> 
> In my library I wish to leverage some of the features in the 2.6.36
> kernel.  However, I also need to ensure that:
> 
>  - my library compiles under all recent kernels, including pre-2.6.36;

Then you need ugly #ifdefs, for example like in libraw1394's src/fw.c and
fw-iso.c.  Or you can do it like libdc1394 and put a copy of firewire-cdev.h
into your own sources (and firewire-constants.h if you wish, but this file is
unlikely to change).

>  - that builds of my library are backwards compatible, so that if
> compiled against the 2.6.36 headers that it will also function (with
> some degree of reduced functionality) on pre-2.6.36 kernels.

The means to ensure backwards and forwards compatibility at runtime is of
course fw_cdev_get_info.version.

> Looking at the documentation and the changes to libraw1394 would it be
> right to say that the .version field of GET_INFO is changed by the
> ioctl?  Although there is no mention of it in the header file in
> libraw1394 there is:
> 
>   handle->abi_version = get_info.version

It is not documented in libraw1394's header because this handle->version is
invisible to libraw1394 client programs.  It only influences some inner
workings of libraw1394's juju backend.

As a direct firewire-cdev user, check out the documentation in
<linux/firewire-cdev.h> which had been slightly extended by
http://git.kernel.org/linus/604f45167824.  The .version field is used by the
client to tell its version to the kernel /and/ by the kernel to tell the
client its version.  It is an input parameter /and/ output parameter.

> I was hoping to be able to write something along the lines of:
> 
> #ifdef FW_CDEV_API_VERSION_4
>     if (get_info.version >= FW_CDEV_API_VERSION_4)
>     {
>         // Do some funky stuff here
>     }
> #endif

That's more or less how it works.  But the constant which you use at #ifdef
(build time compatibility) will typically something different from the
constant which you use in if (runtime compatibility).

For example, have a look at libraw1394/src/fw.c::fw_bandwidth_modify() and the
functions that it calls:
    #ifdef FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE
    ...
    #else
    ...
    #endif
checks whether the 2.6.30 iso resource management ioctls are present at build
time, whereas
    static inline int abi_has_iso_resource_management(raw1394handle_t handle)
    {
    	return handle->mode.fw->abi_version >= 2;
    }
checks whether these ioctls are present at runtime.

> Am I right in thinking that numerical constants (as currently described
> in the header file) will continue to be introduced (except that
> FW_CDEV_VERSION will not be updated to the newest such constant)?

Yes, kernel 2.6.36 already returns 4 in fw_cdev_get_info.version, not 3.

Likewise, if you want to receive fw_cdev_event_request2 events instead of
fw_cdev_event_request events, you need to feed fw_cdev_get_info.version = 4
(or later) into the get-info ioctl.

If there hadn't been that initial conflation of kernel runtime version, client
runtime version, and header file version, then FW_CDEV_VERSION could have
fulfilled the role of header file version.  But due to the mistake in
libraw1394 until v2.0.5 inclusive to use FW_CDEV_VERSION from the external
header file as client runtime version, FW_CDEV_VERSION is now meaningless
besides for the obscure need to provide build time compatibility to clients
like libraw1394 before commit
http://git.kernel.org/?p=libs/ieee1394/libraw1394.git;a=commitdiff;h=a29d69af5d8fa981722a92a058c24f4af4059702

We probably won't define new version constants in firewire-cdev.h though, like
#define FW_CDEV_VERSION_WITH_ISO_RECEPTION_TIMESTAMPS 2
I.e. client programs simply need to have these constants open-coded or define
them as preprocessor constants themselves.

> Polemically yours, Freddie.
> 
> P.S. Is there still a need for libraw1394?

libraw1394's role is to keep dvgrab, kino, FFADO, etc. pp. working.  The
former two and a whole lot of other existing software will never be rewritten
from libraw1394 to firewire-cdev.  FFADO may or may not grow a firewire-cdev
interface or other kernel interface some day in a distant future...

> Support for BSD and/or OS X
> never appeared and the API is something of a nuisance --- based around
> the strange concept of 'ports' as opposed to 'devices'.

...and the strange concept of node ID without bus generation.

(OK, admittedly I made a similar though less fundamental mistake not long ago
when I forgot to put a generation field into the
FW_CDEV_IOC_(DE)ALLOCATE_ISO_RESOURCE_ONCE ioctls.)

There is actually nothing wrong with the concept of a port per se, since a
most general FireWire application may need to talk with
  - buses,
  - channels on a certain bus,
  - nodes on a certain bus or any bus,
  - units, subunits, logical units...
The concept of a node is, as pointed out, very poorly supported by libraw1394.
firewire-cdev fixes the aspects of generation safety, node discovery and
re-discovery after bus resets, and that not every client may be inclined to
deal with the concept of buses (alias ports) when it is only interested in
devices or units.  (The concept of units and subunits are not explicitly
supported by libraw1394 nor firewire-cdev.  Higher-level code is meant to deal
with them.)
-- 
Stefan Richter
-=====-==-=- =-=- ==---
http://arcgraph.de/sr/



