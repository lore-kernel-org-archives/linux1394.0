From: Ben Collins <bcollins@debian.org>
Subject: Re: non-working hack for sbp2 logout (ipod)
Message-ID: <20040422005350.GW3647@phunnypharm.org>
References: <1082581561.2827.5.camel@heat>
Mime-Version: 1.0
In-Reply-To: <1082581561.2827.5.camel@heat>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 21 18:27:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Jeffrey W. Baker" <jwbaker@acm.org>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Apr 21, 2004 at 02:06:01PM -0700, Jeffrey W. Baker wrote:
> I horked this up to allow me to log out of my ipod without a modular
> SBP2.  This is desirable as the ipod will keep spinning as long as the
> host is logged in.
> 
> The patch doesn't work, it OOPSes.  But I got tired of playing with it
> and maybe someone on this list will take it from here.

Your hack is uneeded. Just do this:

echo 1 /sys/bus/ieee1394/devices/<node-unitdir/ignore_driver

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



