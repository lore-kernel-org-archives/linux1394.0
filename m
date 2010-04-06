Message-ID: <4BBAF7EE.5000804@ladisch.de>
Date: Tue, 06 Apr 2010 10:59:26 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: cdev: check ioctl command fields
References: <4BBAD1BC.2070100@ladisch.de> <4BBADAA1.9050508@s5r6.in-berlin.de>
In-Reply-To: <4BBADAA1.9050508@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > Check that the ioctl command fields have exactly those values that we
> > expect.  This protects not only against unintentional wrong buffer sizes
> > but also against attempts to read from the kernel stack.
> [...]
> There is also no problem with buffer sizes because dispatch_ioctl()
> always allocates as large a buffer from the stack as the largest
> possible FW_CDEV_IOC_ argument could require.
> ...
> Regarding potential information leak from the kernel stack:  Somebody
> should look at all copy_to_user callers and check that they don't copy
> any uninitialized values.

The copy_to_user buffer size in dispatch_ioctl() is controlled by the
user, so it might be larger than the actual buffer used by a particular
ioctl.  Example exploit, using get_speed: _IOR('#', 0x11, fourty_bytes)


Regards,
Clemens



