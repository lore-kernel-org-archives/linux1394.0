From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] allow ieee1394 kernel thread to be killed
Message-ID: <20040426110425.GJ3647@phunnypharm.org>
References: <20040425224944.1178359f.rddunlap@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040425224944.1178359f.rddunlap@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 04:42:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Apr 25, 2004 at 10:49:44PM -0700, Randy.Dunlap wrote:
> 
> 'rmmod ieee1394' hangs in 2.6.6-rc2.
> Here's one working solution for it.

Already have this fixed. We can't do the SIGTERM.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



