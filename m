From: Ben Collins <bcollins@debian.org>
Subject: Re: SCSI Hotplug Patch?
Message-ID: <20030709154005.GO5830@phunnypharm.org>
References: <20030709134056.GL5830@phunnypharm.org> <NDBBLGIKBJENLAMOLFHGAEBNCLAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGAEBNCLAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 10:07:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Linux-1394-Users <linux1394-user@lists.sourceforge.net>

On Wed, Jul 09, 2003 at 09:55:56AM -0700, Mark Knecht wrote:
> >
> > Look for SBP2_USE_SCSI_ADDREM_HACK.
> >
> 
> Ben,
>    Sorry...two problems for the dense, non-programmer:
> 
> 1) The patch doesn't apply using my standard command. Must be wrong I guess.
> 
> [root@jack2 linux]# pwd
> /usr/src/linux
> [root@jack2 linux]# ls ..
> linux  linux-2.4  linux-2.4.18-14  linux-2.4.21  redhat  scsi_add_rem.diff
> [root@jack2 linux]# patch -p0 <../scsi_add_rem.diff
> patching file drivers/scsi/scsi.c
> patch: **** malformed patch at line 7: }

I'd bet your email program broke this.

> [root@jack2 linux]#
> 
> 2) Am I in the right place looking for your define?
> (/usr/src/linux/drivers/ieee1394) This is 2.4.21. I know you work mostly
> with newer kernels. What am I doing wrong?

Use 2.4.22-pre3, or get the branches/linux-2.4 and put it into 2.4.21.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



