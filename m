From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] refrigerator change in Linux 2.6.13
Message-ID: <20050709182123.GJ29099@phunnypharm.org>
References: <200507091716.j69HGN5Y030403@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507091716.j69HGN5Y030403@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 11:22:19 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Applied.

On Sat, Jul 09, 2005 at 07:16:23PM +0200, Stefan Richter wrote:
> Update to 2.6.13's refrigerator calls. Required to insert linux1394's
> trunk into the mainline kernel pre-release. Patch is derived from commit
> 3e1d1d28d99dabe63c64f7f40f1ca1d646de1f73, author Christoph Lameter
> <christoph@lameter.com>, 25 Jun 2005.
> 
> Warning: This breaks linux1394's compatibility with Linux 2.6.11 and
> 2.6.12 at source level.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> 
> Index: trunk/ieee1394_core.c
> ===================================================================
> --- trunk/ieee1394_core.c	(revision 1297)
> +++ trunk/ieee1394_core.c	(working copy)
> @@ -1044,10 +1044,8 @@
>  
>  	while (1) {
>  		if (down_interruptible(&khpsbpkt_sig)) {
> -			if (current->flags & PF_FREEZE) {
> -				refrigerator(0);
> +			if (try_to_freeze())
>  				continue;
> -			}
>  			printk("khpsbpkt: received unexpected signal?!\n" );
>  			break;
>  		}
> Index: trunk/nodemgr.c
> ===================================================================
> --- trunk/nodemgr.c	(revision 1297)
> +++ trunk/nodemgr.c	(working copy)
> @@ -1509,7 +1509,7 @@
>  
>  		if (down_interruptible(&hi->reset_sem) ||
>  		    down_interruptible(&nodemgr_serialize)) {
> -			if (try_to_freeze(PF_FREEZE))
> +			if (try_to_freeze())
>  				continue;
>  			printk("NodeMgr: received unexpected signal?!\n" );
>  			break;
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



