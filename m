From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: Patch for setting root reliably
Message-ID: <004b01c2798f$f6625980$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <20021021223209.GT536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 23:03:05 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

It's not possible anymore.  There was a bug introduced into video1394 that
would cause a zero buffer allocation, and then that would lock up my machine
from this point.  So I added another check, just to stop rebooting so often.
It doesn't hurt to leave it in, but it's fine to take it out, now that
video1394 is fixed.

Cheers --Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Ben
> Collins
> Sent: Monday, October 21, 2002 3:32 PM
> To: Kurt Konolige
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: Patch for setting root reliably
>
>
> > ===================================================================
> > --- video1394.c
> > +++ .svn/tmp/video1394.c.62956.00001.tmp	Mon Oct 21 14:34:59 2002
> > @@ -194,6 +194,9 @@
> >  	unsigned long adr;
> >
> >  	size=PAGE_ALIGN(size);
> > +	if (size == 0)
> > +                return NULL;
> > +
> >  	mem=vmalloc_32(size);
> >  	if (mem)
> >  	{
>
> I'm really trying to figure out how this is possible. Rvmalloc is only
> called from one place, and that's in alloc_dma_iso_ctx(), which is
> called twice from video1394_ioctl().
>
> video1394_ioctl checks that buf_size is non-zero. Then
> alloc_dma_iso_ctx() does a page align and multiplies it by
> num_desc(nr_buffers from video1394_ioctl), which was also checked by
> video1394_ioctl to be non-zero.
>
> There is no way for PAGE_ALIGN() to make something zero, without it
> already being zero (the macro rounds up to page size). Which means for
> it to be zero here, it would have to have already been zero (either
> buf_size or num_desc), which means it gets changed after it gets to
> video1394_ioctl.
>
> That doesn't make any sense. Even if that was happening, the bug is
> somewhere else, and patching it here just covers it up.
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
>
>
> -------------------------------------------------------
> This sf.net emial is sponsored by: Influence the future
> of  Java(TM) technology. Join the Java Community
> Process(SM) (JCP(SM)) program now.
> http://ad.doubleclick.net/clk;4699841;7576298;k?http://www.sun.com
/javavote
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




