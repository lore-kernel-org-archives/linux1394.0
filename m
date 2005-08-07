From: Ben Collins <bcollins@debian.org>
Subject: Re: broken module aliases in amdtp, dv1394, raw1394, video1394
Message-ID: <20050807165834.GC26914@swissdisk.com>
References: <42F5EE72.8010802@s5r6.in-berlin.de> <20050807130749.GC13723@procyon.home>
Mime-Version: 1.0
In-Reply-To: <20050807130749.GC13723@procyon.home>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug  7 11:04:30 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sergey Vlasov <vsu@altlinux.ru>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

> Most of drivers which use IEEE1394_MAJOR are loaded by hotplug anyway;
> seems that the only problematic driver is amdtp (it does not have
> MODULE_DEVICE_TABLE for some reason).  Maybe we can declare that all
> highlevel IEEE1394 drivers should be loaded by hotplug, and remove
> MODULE_ALIAS_CHARDEV from them.

>From my understanding, the module alias stuff is kind of legacy anyway,
right? I personally have never done anything that used it (hotplug and
devfs is the main thing I use).

I say we just drop them, since they aren't working, and fixing it for
something like legacy aliasing is just way too ugly.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



