From: Ben Collins <bcollins@debian.org>
Subject: Re: Patch for setting root reliably
Message-ID: <20021021223209.GT536@phunnypharm.org>
References: <001701c27949$57e8e710$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <001701c27949$57e8e710$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 15:33:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: linux1394-devel@lists.sourceforge.net

> ===================================================================
> --- video1394.c
> +++ .svn/tmp/video1394.c.62956.00001.tmp	Mon Oct 21 14:34:59 2002
> @@ -194,6 +194,9 @@
>  	unsigned long adr;
>  
>  	size=PAGE_ALIGN(size);
> +	if (size == 0)
> +                return NULL;
> +
>  	mem=vmalloc_32(size);
>  	if (mem) 
>  	{

I'm really trying to figure out how this is possible. Rvmalloc is only
called from one place, and that's in alloc_dma_iso_ctx(), which is
called twice from video1394_ioctl().

video1394_ioctl checks that buf_size is non-zero. Then
alloc_dma_iso_ctx() does a page align and multiplies it by
num_desc(nr_buffers from video1394_ioctl), which was also checked by
video1394_ioctl to be non-zero.

There is no way for PAGE_ALIGN() to make something zero, without it
already being zero (the macro rounds up to page size). Which means for
it to be zero here, it would have to have already been zero (either
buf_size or num_desc), which means it gets changed after it gets to
video1394_ioctl.

That doesn't make any sense. Even if that was happening, the bug is
somewhere else, and patching it here just covers it up.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



