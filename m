Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
References: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br>
	<or65clahs5.fsf@free.redhat.lsd.ic.unicamp.br>
	<orfzbo3bwj.fsf@free.redhat.lsd.ic.unicamp.br>
	<200403311750.40194.dtor_core@ameritech.net>
	<20040401060225.GA11850@core.prvt.inr.net>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <20040401060225.GA11850@core.prvt.inr.net>
Message-ID: <or65cglxpy.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  3 10:33:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dtor_core@ameritech.net>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

On Apr  1, 2004, Dmitry Torokhov <dtor_core@ameritech.net> wrote:

> For what it worth the patch below allowed me to copy about 20Gb of data
> to and from my external HD today.

Same here.  My RAID1 arrangement with two external Firewire disks
survived an all-nighter with this patch.  Yay!  Thanks,

Unfortunately, I found the following messages printed at boot time a
bit suspicious:

include/linux/skbuff.h:590: spin_lock(include/linux/skbuff.h:22906f8c) already locked by drivers/ieee1394/ieee1394_core.c/1003
drivers/ieee1394/ieee1394_core.c:1016: spin_unlock(include/linux/skbuff.h:22906f8c) not locked
include/linux/skbuff.h:590: spin_lock(include/linux/skbuff.h:22906f8c) already locked by drivers/ieee1394/ieee1394_core.c/1003
drivers/ieee1394/ieee1394_core.c:1016: spin_unlock(include/linux/skbuff.h:22906f8c) not locked
include/linux/skbuff.h:590: spin_lock(include/linux/skbuff.h:22906f8c) already locked by drivers/ieee1394/ieee1394_core.c/1003

This was right before:

scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



