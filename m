From: Ben Collins <bcollins@debian.org>
Subject: Re: Panic while pinging from ip/1394
Message-ID: <20040324123720.GC2255@phunnypharm.org>
References: <20040324104026.24092.qmail@webmail7.rediffmail.com>
Mime-Version: 1.0
In-Reply-To: <20040324104026.24092.qmail@webmail7.rediffmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 06:13:25 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Mar 24, 2004 at 10:40:26AM -0000, Ramanathan  Ramakrishnan wrote:
> Hi all,
> while pinging from a linux box loaded with ip/1394, against . I got a panic 
> 
> Kernel Bug at ieee1394_transactions.c:180 process ping (pid 1515, stack page=c3cab000.
> 
> Looking into it the line it happens is
> 
> BUG_ON(!test_and_clear(packet->tlabel, tp->pool));
> 
> Now why should this happen ie a tlabel of one packet gets cleared before the concerned packet clears it?. Steve any idea?. This bug has be eluding me for over a month

I can't see how this would occur. Try changing that line to something
like this:

	if (unlikely(!test_and_clear(packet->tlabel, tp->pool)) {
		printk(KERN_CRIT "ieee1394: Error clearing packet tlabel: %d\n",
			packet->tlabel);
		BUG();
	}

Then let's see if the tlabel is just plain invalid. You could also add
the tlabel mask in there so we can see what the table looks like.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



