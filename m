From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [Bugme-new] [Bug 2493] New: hard freeze on heavy load with external firewire hard drive
Message-ID: <20040411191637.GT1947@phunnypharm.org>
References: <20040411122134.30858beb.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040411122134.30858beb.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 11 12:37:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

> Software Environment:
> Vanilla linux kernels 2.6.4 and 2.6.5
> All drives formatted with reiserfs

Can we get some testing with spinlock debug enabled and using your
latest 2.6.5-mm release (which has the latest linux1394 code in it)?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



