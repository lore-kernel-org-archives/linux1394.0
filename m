From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] ieee1394 missing include
Message-ID: <20040406112708.GI1947@phunnypharm.org>
References: <Pine.GSO.4.58.0404061331580.4158@waterleaf.sonytel.be>
Mime-Version: 1.0
In-Reply-To: <Pine.GSO.4.58.0404061331580.4158@waterleaf.sonytel.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  6 04:41:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Andrew Morton <akpm@osdl.org>, Linux Kernel Development <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

Already fixed in my tree. Getting ready to sync with Linus today.

On Tue, Apr 06, 2004 at 01:32:37PM +0200, Geert Uytterhoeven wrote:
> 
> in_interrupt() needs <linux/sched.h> on some platforms
> 
> --- linux-2.6.5/drivers/ieee1394/csr1212.h.orig	2004-02-29 09:31:37.000000000 +0100
> +++ linux-2.6.5/drivers/ieee1394/csr1212.h	2004-02-29 12:37:11.000000000 +0100
> @@ -37,6 +37,7 @@
>  #include <linux/types.h>
>  #include <linux/slab.h>
>  #include <linux/interrupt.h>
> +#include <linux/sched.h>
> 
>  #define CSR1212_MALLOC(size)		kmalloc((size), in_interrupt() ? GFP_ATOMIC : GFP_KERNEL)
>  #define CSR1212_FREE(ptr)		kfree(ptr)
> 
> Gr{oetje,eeting}s,
> 
> 						Geert
> 
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
> 
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
> 							    -- Linus Torvalds

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



