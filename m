From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] fix ohci1394 rmmod
Message-ID: <20040504123940.GD3647@phunnypharm.org>
References: <16535.34664.662254.665975@cargo.ozlabs.ibm.com>
Mime-Version: 1.0
In-Reply-To: <16535.34664.662254.665975@cargo.ozlabs.ibm.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 05:47:10 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sf.net>
To: Paul Mackerras <paulus@samba.org>
Cc: akpm@osdl.org, torvalds@osdl.org, linux-kernel@vger.kernel.org, linux1394-devel@lists.sf.net

> Ben, any comments on this patch?  I think it should go in.

Yeah, this is the wrong fix. I have a proper one in the repo that I'll
sync to Linus this week.

Point is, we need to ignore SIGTERM because init will send it during
shutdown, and that will kill these threads making it impossible to
unmount/sync sbp2 disks during the shutdown/reset process. My patch sets
a variable and then signals the semaphore in the thread, which checks
the variable and shuts down at that time.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/

