From: Ben Collins <bcollins@debian.org>
Subject: Re: libraw1394 config rom update patches
Message-ID: <20030908230721.GR18142@phunnypharm.org>
References: <1063055602.14216.60.camel@stevek.acms.com>
Mime-Version: 1.0
In-Reply-To: <1063055602.14216.60.camel@stevek.acms.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep  8 18:07:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, Sep 08, 2003 at 02:13:23PM -0700, Steve Kinneberg wrote:
> All,
> Here is my proposed patch to raw1394/libraw1394 to allow user space
> programs to update the 1394 ConfigROM.  This patch does depend on
> csr1212.[ch] being included in libraw1394.  I'm primarily looking for
> comments on this patch.  Should it be accepted, I would recommend that
> the libraw1394 changes be put into a config-rom branch rather than the
> trunk so that the trunk version will continue to work properly with the
> trunk version of the kernel driver.

Looks good at first glance. However, I would prefer that a libraw1394
with the config-rom stuff included will still work with pre-config-rom
kernels (e.g. trunk and branches/linux-2.4/).

What is it about the patches that makes it break libraw1394 on
pre-config-rom kernels? Or is it just that certain functions will fail
because of lack of features? If the new config-rom functions are the
only thing that break in the pre-config-rom case, I don't much care
about that so long as they fail gracefully.

> Also, as for including csr1212.[ch] into libraw1394, those files are
> currently licensed under the GPL.  To be included in libraw1394,
> csr1212.[ch] will need to be licensed under the LGPL as well.
> 
> Francois, Ben,
> Do you or anyone else have a problem with dual licensing csr1212.[ch]
> under GPL and LGPL?

I'm for it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



