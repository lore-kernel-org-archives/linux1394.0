From: Ben Collins <bcollins@debian.org>
Subject: Re: where to start
Message-ID: <20040316130311.GN7711@phunnypharm.org>
References: <4056AD6E.7000502@btinternet.com>
Mime-Version: 1.0
In-Reply-To: <4056AD6E.7000502@btinternet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 16 05:26:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Maas <jamaas@btinternet.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Mar 16, 2004 at 07:31:58AM +0000, Jim Maas wrote:
> I've been following the mailings but am not experienced to solve this 
> problem.
> 
> Is there somewhere I can go to get a list of things to check (newbie 
> here :-(  )   to diagnose why
> my computer will not find an external hard drive connected by 1394?  It 
> works fine via usb 1.1 but would
> prefer speed of 1394.
> 
> hp pavilion ze5200
> Mandrake Community 10.0
> 2.6.3 Kernel I think

2.6.3 has some broken things in the firewire stack. Use 2.6.4 with our
latest code in SVN.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



