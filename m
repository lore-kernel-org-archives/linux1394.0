From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: _Not_ getting rid of raw1394_update_config_rom?
Message-ID: <20050805204335.GX31896@conscoop.ottawa.on.ca>
References: <20050804202039.GP31896@conscoop.ottawa.on.ca> <1123206175.2955.35.camel@mightymouse>
Mime-Version: 1.0
In-Reply-To: <1123206175.2955.35.camel@mightymouse>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 13:49:16 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Aug 04, 2005 at 06:42:55PM -0700, Steve Kinneberg wrote:

> The raw1394_modify_config_rom() function and the nature of the csr1212
> code in general is designed to prevent code from changing parts of the
> ConfigROM that belongs to other code.  The intent is more to reduce
> potential bugs than anything else.  Setting up a valid ConfigROM image
> can be tricky, especially when an extended ConfigROM is required.
> 
> The old API had serious race conditions if multiple userspace programs
> were to use it at the same time.  The method of updating the ConfigROM
> from userspace was not atomic.  With the inclusion of dynamic ConfigROM
> support (starting in 2.6.4), new problems with the old API were created.
> It also had the problem, where, if a userspace program exited (crashed,
> SIGKILL, etc.), it would leave garbage in the ConfigROM that advertised
> capabilities that were no longer available.
> 
> Today, the kernel keeps the master ConfigROM as a tree structure and
> generates a new image from that master structure every time it is
> altered.  Back when the IPv4 over 1394 ConfigROM entries were part of
> eth1394.c instead of config_roms.c, loading and unloading of the eth1394
> driver would cause the master ConfigROM structure to change, which would
> in turn cause the image to be regenerated.
> 
> How the old API fits into this is it just simply overwrites the
> generated image.  If, for some reason, the master ConfigROM structure
> were to change, then the ConfigROM image set by the old API would be
> lost.  Also, the old problems with the old API still exist as they
> cannot dealt with due its design.

I realize all this and I still want to use the old API.  If I'm aware of
its limitations, what harm can I do?

> Besides, why would you want to spoof the Vendor ID and descriptor to
> match some mLAN device?  The Vendor ID should _NEVER_ be used to
> indicate the capability of a device.  That's what all the Instance,
> Unit, and Feature directories in the ConfigROM are for.  The mLAN
> capabilities should be described under a Unit/Feature directory which
> can easily be added using the new API.

I don't want to pretend to be _an_ mLAN device.  I want to pretend to be
_this_ mLAN device.  You're right, what I described may not be nessary
(I won't be able to test again until I have access to an OSX box) but
something like it is.  Just adding a directory doesn't seem to be
enough.

Another example of something someone may want to do that the new API
does not allow (again, for testing or development) would be to _not_
claim IPv4 capabilities.

So I'd like to keep the old API.  Again, what harm does it do?

Jody

> 
> > 
> > Jody
> 
> -- Steve Kinneberg

-- 



