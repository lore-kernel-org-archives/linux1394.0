From: Andrew Morton <akpm@osdl.org>
Subject: Re: Fw: [Bugme-new] [Bug 2493] New: hard freeze on heavy load with
 external firewire hard drive
Message-Id: <20040411124250.3cc344dd.akpm@osdl.org>
In-Reply-To: <20040411191637.GT1947@phunnypharm.org>
References: <20040411122134.30858beb.akpm@osdl.org>
	<20040411191637.GT1947@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 11 12:44:00 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net, thomas@undata.org

Ben Collins <bcollins@debian.org> wrote:
>
> > Software Environment:
> > Vanilla linux kernels 2.6.4 and 2.6.5
> > All drives formatted with reiserfs
> 
> Can we get some testing with spinlock debug enabled and using your
> latest 2.6.5-mm release (which has the latest linux1394 code in it)?

Best Cc the reporter...

That would involve:

a) Use 2.6.5-mm4

b) Enable CONFIG_PREEMPT, CONFIG_DEBUG_SPINLOCK, CONFIG_DEBUG_SPINLOCK_SLEEP



