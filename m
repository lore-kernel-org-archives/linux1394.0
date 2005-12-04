From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: [PATCH] ieee1394: write broadcast_channel only to select nodes (fixes device recognition)
Message-ID: <20051204172033.GA3188@localhost>
References: <200512041238.jB4CbxFV032049@einhorn.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <200512041238.jB4CbxFV032049@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec  4 09:21:04 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Kurt Konolige <konolige@AI.SRI.COM>, Jody McIntyre <scjody@modernduck.com>, Andrew Morton <akpm@osdl.org>

BINGO! Stefan :)

On Sun, Dec 04, 2005 at 01:36:37PM +0100, Stefan Richter wrote:
> ieee1394: write broadcast_channel only to select nodes (fixes device recognition)
> 
> Some old 1394-1995 SBP-2 bridges would hang if they received a broadcast write
> request to BROADCAST_CHANNEL before the config ROM was read.  Affected devices
> include Datafab MD2-FW2 2.5" HDD and SmartDisk VST FWCDRW-V8 portable CD writer.
> The write request is now directed to specific nodes instead of being broadcast
> to all nodes at once, and it is only performed if a previous read request at
> this register succeeded.
> 
> Fixes an old interoperability problem which was perceived as a 2.6.14-specific
> regression: http://marc.theaimsgroup.com/?t=113190586800003
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> ---
> Wolfgang and Kurt, could you test this patch?

Yes. I patched nodemgr.c, installed the new resulting modules, and
everything seems being fine here ... :) 

I even shut down the machine completely, waited about 2 minutes,
rebooted, switched on the Firewire disk, and TA-TA, TA-TA, the disk
was automounted by Gnome when I logged into the latter .. IIRC.

So let's hope it also works for those devices that were happy with the
previous solution as shipped with 2.6.14[x?], that didn't work here that
well ... :)

BTW, Stefan, just out of curiosity: Your SmartDisk VST FWCDRW-V8: does
it work with the new nodemgr.c?

Thanks a lot for your work, Stefan. And please come back if you think I
could help. 


> 
>  nodemgr.c |   42 ++++++++++++++++++++++++++++++++----------
>  1 files changed, 32 insertions(+), 10 deletions(-)
> 
> --- linux-2.6.14.3/drivers/ieee1394.orig/nodemgr.c	2005-11-24 23:10:21.000000000 +0100
> +++ linux-2.6.14.3/drivers/ieee1394/nodemgr.c	2005-12-04 13:22:09.000000000 +0100
> @@ -1349,6 +1349,33 @@ static void nodemgr_update_pdrv(struct n
>  }
>  
>  
> [ ... ]


Until then

Best Regards, and Good Luck!
Wolfgang

-- 
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



