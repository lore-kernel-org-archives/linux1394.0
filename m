From: Jim Radford <radford@indigita.com>
Subject: [PATCH] Re: fix ohci1394 rmmod
Message-ID: <20040507021119.GA28816@indigita.com>
References: <16535.34664.662254.665975@cargo.ozlabs.ibm.com> <20040504123940.GD3647@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040504123940.GD3647@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  6 19:12:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, May 04, 2004 at 08:39:40AM -0400, Ben Collins wrote:
> > Ben, any comments on this patch?  I think it should go in.

> Yeah, this is the wrong fix. I have a proper one in the repo that I'll
> sync to Linus this week.

> Point is, we need to ignore SIGTERM because init will send it during
> shutdown, and that will kill these threads making it impossible to
> unmount/sync sbp2 disks during the shutdown/reset process. My patch sets
> a variable and then signals the semaphore in the thread, which checks
> the variable and shuts down at that time.

Hey Ben,

I'm still seeing this hang.  I think there is still a hole after the
trylock loop.

-Jim

--- linux-2.6/drivers/ieee1394/nodemgr.c~	2004-05-05 13:14:00.000000000 -0700
+++ linux-2.6/drivers/ieee1394/nodemgr.c	2004-05-06 18:54:45.000000000 -0700
@@ -1502,6 +1502,9 @@
 			 * start the the waiting over again */
 			while (!down_trylock(&hi->reset_sem))
 				i = 0;
+
+			if (hi->kill_me)
+				goto caught_signal;
 		}
 
 		if (!nodemgr_check_irm_capability(host, reset_cycles)) {



