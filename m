From: Ben Collins <bcollins@debian.org>
Subject: Re: SCSI Hotplug Patch?
Message-ID: <20030709161126.GP5830@phunnypharm.org>
References: <20030709154005.GO5830@phunnypharm.org> <NDBBLGIKBJENLAMOLFHGIEBPCLAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGIEBPCLAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 10:39:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Linux-1394-Users <linux1394-user@lists.sourceforge.net>

On Wed, Jul 09, 2003 at 10:25:15AM -0700, Mark Knecht wrote:
> > > patch: **** malformed patch at line 7: }
> >
> > I'd bet your email program broke this.
> 
> I'll investigate. Thanks. Line 7 is the second '}'
> 
> Index: drivers/scsi/scsi.c
> ===================================================================
> --- drivers/scsi/scsi.c	(revision 3226)
> +++ drivers/scsi/scsi.c	(working copy)
> @@ -1553,6 +1553,96 @@
>      }
>  }
> 
> >
> >
> > Use 2.4.22-pre3, or get the branches/linux-2.4 and put it into 2.4.21.
> 
> Do you know that this is a foreign language to me?

I'm not sure what part is foreign to you. 2.4.22-pre3 is the latest -pre
of the upcoming 2.4.22 release. This is all FAQ stuff from the kernel
source information. If you are building your own kernels, you should
atleast know about doing that before messing around with
drivers/ieee1394 changes.

Also, this is pretty much right off our own website.

> OK, I've downloaded something that looks like a patch from kernel.org. I
> tried applying it with the same sort of command:
> 
> patch -p0 <../patch-2.4.22-pre

-p1

> but it's complaining and asking my about a wrong -p or --strip option.
> 
> I know you folks that do this for a living have this committed to memory,
> but I don't, and I'm not sure where to get answers like this. Sorry.

That's fine, do ask questions, but don't act like I am doing anything
wrong. I gave answers, and everything inbetween is documented in atleast
a dozen places, and most answers are on linux1394.org, including how to
rebuild the drivers using a patch or SVN sources. I'm not about to give
you a HOWTO that is already written some place else.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



