From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [Bug 1900] New: I'm getting Kernel Oops when trying to	load and configure the adaptec 1460B with aha152x_cs module
Message-ID: <20040118161421.GD473@phunnypharm.org>
References: <20040117233942.5d58b014.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040117233942.5d58b014.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 18 09:18:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Jan 17, 2004 at 11:39:42PM -0800, Andrew Morton wrote:
> 
> There are 1394 locking problems in here too.   Maybe they
> were fixed in the recent update?
> 
> btw, there do seem to be a lot of basic locking problems coming out of the
> 1394 code of late.  Do you guys test with preempt, SMP and
> CONFIG_DEBUG_SPINLOCK_SLEEP enabled?

I always test with SMP. Unfortunately I mainly use sparc64, so I haven't
been able to test with preempt. However, I did get ahold of a patch that
allowed me to activate the preempt bean-counting, so I've been making
attempts to resolve all these problems (preempt is out main issue).

The linux1394 trunk has some locking fixes that should solve the
problem. I emailed you and Linus the request to pull from my bk repo. It
should solve all the issues we've been seeing lately (except the
multiple sbp2 detecting which I am working on this weekend).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



