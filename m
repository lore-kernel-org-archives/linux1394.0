From: Ben Collins <bcollins@debian.org>
Subject: Re: Slab corruption in sbp2
Message-ID: <20030814145424.GS9979@phunnypharm.org>
References: <1060788853.4315.0.camel@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <1060788853.4315.0.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 14 08:20:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Hsu <benhsu@dslextreme.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Aug 13, 2003 at 08:34:13AM -0700, Ben Hsu wrote:
> (posted originally by accident to 1394-user)
> 
> Hello.
> 
> I have the following hardware and kernel:
>  - Lucent FW323 1394 controller
>  - ADS 1394 HD enclosure, enclosing an IDE drive
>  - 2.6.0 test3 kernel with Erik Anderson's SCSI hotplug patch and the
> latest (as of Aug 10th) ieee1394 directory
> 
> This setup worked in 2.4.20, but has not worked with any 2.6 kernel nor
> 2.4.21. Either the drive would not be detected, or the boot up will
> hang.
> 
> With the above kernel, I get a "slab error in check_poison_obj" when the
> sbp2 module is loaded. Previously I would get this error when I load the
> sbp2 module manually, now it happens a few seconds after I turn on the
> drive and the driver is loaded automatically.
> 
> I mentioned this on linux1394-user and Stefan said to report it to
> linux1394-devel

The real fix is to fix the slab corruption. You could, for now, disable
slab debugging.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



