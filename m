Subject: Re: _Not_ getting rid of raw1394_update_config_rom?
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20050804202039.GP31896@conscoop.ottawa.on.ca>
References: <20050804202039.GP31896@conscoop.ottawa.on.ca>
Message-Id: <1123206175.2955.35.camel@mightymouse>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  4 18:47:12 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2005-08-04 at 16:20 -0400, Jody McIntyre wrote:
> I have been working with config ROM stuff lately and I would prefer
> _not_ to get rid of raw1394_update_config_rom.  Instead, we should
> document its flaws in raw1394.h and strongly recommend that people use
> raw1394_modify_config_rom instead.  This also means not deprecating
> hpsb_update_config_rom in the kernel.
> 
> My reason is that there are things that can not be done by
> raw1394_modify_config_rom, specifically changing non-user entries.  For
> example, with the old API, I can change my Vendor ID and descriptor to
> match an mLAN device in order to pretend to be that device.  This is not
> possible using the new API as far as I can tell.
> 
> Comments?

The raw1394_modify_config_rom() function and the nature of the csr1212
code in general is designed to prevent code from changing parts of the
ConfigROM that belongs to other code.  The intent is more to reduce
potential bugs than anything else.  Setting up a valid ConfigROM image
can be tricky, especially when an extended ConfigROM is required.

The old API had serious race conditions if multiple userspace programs
were to use it at the same time.  The method of updating the ConfigROM
from userspace was not atomic.  With the inclusion of dynamic ConfigROM
support (starting in 2.6.4), new problems with the old API were created.
It also had the problem, where, if a userspace program exited (crashed,
SIGKILL, etc.), it would leave garbage in the ConfigROM that advertised
capabilities that were no longer available.

Today, the kernel keeps the master ConfigROM as a tree structure and
generates a new image from that master structure every time it is
altered.  Back when the IPv4 over 1394 ConfigROM entries were part of
eth1394.c instead of config_roms.c, loading and unloading of the eth1394
driver would cause the master ConfigROM structure to change, which would
in turn cause the image to be regenerated.

How the old API fits into this is it just simply overwrites the
generated image.  If, for some reason, the master ConfigROM structure
were to change, then the ConfigROM image set by the old API would be
lost.  Also, the old problems with the old API still exist as they
cannot dealt with due its design.

Besides, why would you want to spoof the Vendor ID and descriptor to
match some mLAN device?  The Vendor ID should _NEVER_ be used to
indicate the capability of a device.  That's what all the Instance,
Unit, and Feature directories in the ConfigROM are for.  The mLAN
capabilities should be described under a Unit/Feature directory which
can easily be added using the new API.


> 
> Jody

-- 
Steve Kinneberg




