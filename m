Date: Mon, 13 Dec 2010 21:02:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: fix build failure
Message-ID: <20101213210238.329122fe@stein>
In-Reply-To: <20101213082300.122b7152@stein>
References: <20101213154444.eba34b5d.sfr@canb.auug.org.au>
	<20101213082300.122b7152@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 13 Stefan Richter wrote:
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -18,6 +18,7 @@
>   * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
>   */
>  
> +#include <linux/bitops.h>
>  #include <linux/bug.h>
>  #include <linux/compiler.h>
>  #include <linux/delay.h>
> @@ -40,7 +41,7 @@
>  #include <linux/spinlock.h>
>  #include <linux/string.h>
>  #include <linux/time.h>
> -#include <linux/bitops.h>
> +#include <linux/vmalloc.h>
>  
>  #include <asm/byteorder.h>
>  #include <asm/page.h>

I folded this into "firewire: ohci: Asynchronous Reception rewrite" and
into "firewire: ohci: restart iso DMA contexts on resume from low power
mode" respectively.
-- 
Stefan Richter
-=====-==-=- ==-- -==-=
http://arcgraph.de/sr/



