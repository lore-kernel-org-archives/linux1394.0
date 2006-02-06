From: Jody McIntyre <scjody@modernduck.com>
Subject: Fwd: Re: 2.6.16-rc1-mm5: drivers/ieee1394/oui O=... builds broken
Message-ID: <20060206165953.GT22002@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  6 09:01:06 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This bounced.  Someone forgot the "t" in sourceforge.net.  If you reply,
please copy the Cc: and To: list from the original message, and fix the
"t".

----- Forwarded message from Jody McIntyre <scjody@modernduck.com> -----

From: Jody McIntyre <scjody@modernduck.com>
To: Adrian Bunk <bunk@stusta.de>
Cc: Andrew Morton <akpm@osdl.org>, bcollins@debian.org,
	linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net,
	sam@ravnborg.org, Johannes Berg <johannes@sipsolutions.net>
Subject: Re: 2.6.16-rc1-mm5: drivers/ieee1394/oui O=... builds broken

On Fri, Feb 03, 2006 at 10:25:07PM +0100, Adrian Bunk wrote:

> The change that broke it is:
> 
> 
>  quiet_cmd_oui2c = OUI2C   $@
> -      cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
> +      cmd_oui2c = $(CONFIG_SHELL) $(src)/oui2c.sh < $< > $@

Reverted.

Johannes, please fix this such that builds with O= still work, or change
your out-of-tree Makefile so that this change is not needed.

Cheers,
Jody

> 
> 
> cu
> Adrian
> 
> -- 
> 
>        "Is there not promise of rain?" Ling Tan asked suddenly out
>         of the darkness. There had been need of rain for many days.
>        "Only a promise," Lao Er said.
>                                        Pearl S. Buck - Dragon Seed
> 

-- 

----- End forwarded message -----

-- 



