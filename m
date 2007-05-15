Message-ID: <464A334B.7070400@s5r6.in-berlin.de>
Date: Wed, 16 May 2007 00:25:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] missing mm.h in fw-ohci
References: <E1Ho2oc-0003TB-AX@ZenIV.linux.org.uk>
In-Reply-To: <E1Ho2oc-0003TB-AX@ZenIV.linux.org.uk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Al Viro <viro@ftp.linux.org.uk>
Cc: linux1394-devel@lists.sourceforge.net, torvalds@linux-foundation.org, linux-kernel@vger.kernel.org

Al Viro wrote at lkml:
> need it for page_private(), not all targets have it pulled indirectly
> 
> Signed-off-by: Al Viro <viro@zeniv.linux.org.uk>
> ---
>  drivers/firewire/fw-ohci.c |    1 +
>  1 files changed, 1 insertions(+), 0 deletions(-)
> 
> diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
> index 1f5c704..c17342d 100644
> --- a/drivers/firewire/fw-ohci.c
> +++ b/drivers/firewire/fw-ohci.c
> @@ -26,6 +26,7 @@
>  #include <linux/delay.h>
>  #include <linux/poll.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/mm.h>
>  
>  #include <asm/uaccess.h>
>  #include <asm/semaphore.h>

I will prepare a batch FireWire updates in a few days and include it
then in the unlikely event that it wasn't committed before then.
-- 
Stefan Richter
-=====-=-=== -=-= =----
http://arcgraph.de/sr/



