Message-ID: <3F60E89B.4020507@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: [PATCH] missing vmalloc in raw1394.c
References: <20030910075229.GA12225@suse.de>
In-Reply-To: <20030910075229.GA12225@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 11 14:46:59 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

Olaf Hering wrote:
> This patch is required to avoid unresolved symbols.
> 
> Revision: 1050
> 
> --- linux-2.4.21/drivers/ieee1394/raw1394.c	2003-09-08 14:22:12.000000000 +0200
> +++ linux-2.4.21/drivers/ieee1394/raw1394.c	2003-09-08 13:41:00.000000000 +0200
> @@ -37,6 +37,7 @@
>  #include <linux/init.h>
>  #include <linux/version.h>
>  #include <linux/smp_lock.h>
> +#include <linux/vmalloc.h>
>  #include <asm/uaccess.h>
>  #include <asm/atomic.h>
>  #include <linux/devfs_fs_kernel.h>


I think, you are referring the branch linux-2.4. On trunk this was fixed 
by Ben in revision 1048.

The only strange thing is, that my compiler does not complain about 
anything. I tried to compile it with gcc 2.95.4 and gcc 3.3.1 and both 
compiled the 1394 modules without any warning.
What version of gcc are you using or do you have any idea, why your 
compiler makes a problem, whereas I can compile it without any warning?

Manfred




