From: Ben Collins <bcollins@debian.org>
Subject: Re: kernel 2.6.4-rc2
Message-ID: <20040309155736.GC16853@phunnypharm.org>
References: <Pine.LNX.4.58.0403091036280.26532@wormwood.cs.yorku.ca>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.58.0403091036280.26532@wormwood.cs.yorku.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  9 08:29:10 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Mar 09, 2004 at 10:41:27AM -0500, Andrew Hogue wrote:
> Hi all,
> 
> I was just trying out the video1394 modules on kernel 2.6.4-rc2.  After
> running my program and looking at the dmesg's.  I see lots of messages
> like the ones beneath my signature below.
> 
> What causes this output?  Is it something going wrong or is it just
> debugging information?  How do I turn it off?  When I compiled the kernel,
> I didn't enable the kernel debugging nor did I enable the excessive
> debbuging option in the ieee1394 subsystem.

This is from ohci iso stuff not doing the right thing. If you disable
spinlock debug in your kernel, you wont see it. It's not harmful, in
that things still work, but it needs fixing eventually.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



