From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] Fix sleeping while holding rwlock in highlevel.c
Message-ID: <20040423014952.GP3647@phunnypharm.org>
References: <408733E4.8000403@exavio.com.cn> <20040422131929.GB3647@phunnypharm.org> <40887768.5090807@exavio.com.cn>
Mime-Version: 1.0
In-Reply-To: <40887768.5090807@exavio.com.cn>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 22 19:23:18 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Yao Peter <peter@exavio.com.cn>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Apr 23, 2004 at 09:54:48AM +0800, Yao Peter wrote:
> Ben Collins wrote:
> >On Thu, Apr 22, 2004 at 10:54:28AM +0800, Yao Peter wrote:
> >
> >>Hi,
> >>I found a bug in 2.4 branch, which causes sleeping while holding a rwlock.
> >>The bug happens when driver calls nodemgr_remove_host(or other
> >>remove_host and add_host routines) in highlevel_remove_host. I add a
> >>semaphore to serialize all accesses to hl_drivers in process context
> >>which can sleep, and still use the original rwlock to serialize accesses
> >>from irq context.
> >>Thanks.
> >
> >
> >Why not just get rid of the hl_drivers_lock altogether then?
> >
> Because the list is accessed from both process context and irq context. 
> To be blank, I don't know how to get rid of it. I don't think the patch 
> is nice, too. The bug is there, hope someone can fix it in a better way.

Yeah, but you only grab the rwlock for write cases, so it's useless with
your patch. Check the 2.6 branch to see  how it's done there. I'm
pretty sure it only uses a semaphore.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



