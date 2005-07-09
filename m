From: Adrian Bunk <bunk@stusta.de>
Subject: Re: [2.6 patch] drivers/ieee1394/: schedule unused EXPORT_SYMBOL's for removal
Message-ID: <20050709185557.GI28243@stusta.de>
References: <20050709030734.GD28243@stusta.de> <200507090722.j697Mcrv015292@einhorn.in-berlin.de> <20050709075035.GA20151@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20050709075035.GA20151@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 11:57:05 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, scjody@modernduck.com

On Sat, Jul 09, 2005 at 03:50:35AM -0400, Ben Collins wrote:

> Can we, instead of removing these, wrap then in a "Export full API" config
> option? I've already got several reports from external projects that are

This will end in all distributions having this option enabled resulting 
in no change compared to todays status quo.

> using most of these exported symbols, and I'd hate to make it harder on
> them to use our drivers (for internal projects or otherwise).

What are these external projects?

Is they are internal projects, re-adding the EXPORT_SYMBOL's should be 
trivial for them.

If they aren't only internal internal project, why can't they simply be 
merged (making all discussions about removal of the EXPORT_SYMBOL's they 
use obsolete)?

cu
Adrian

-- 

       "Is there not promise of rain?" Ling Tan asked suddenly out
        of the darkness. There had been need of rain for many days.
       "Only a promise," Lao Er said.
                                       Pearl S. Buck - Dragon Seed




