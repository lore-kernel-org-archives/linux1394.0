From: Ben Collins <bcollins@debian.org>
Subject: Re: build error with current -bk
Message-ID: <20040221162446.GA2076@phunnypharm.org>
References: <20040221020233.009a87ed.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040221020233.009a87ed.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 21 08:49:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Feb 21, 2004 at 02:02:33AM -0800, Andrew Morton wrote:
> drivers/ieee1394/sbp2.c: In function `sbp2_alloc_device':
> drivers/ieee1394/sbp2.c:730: `host' undeclared (first use in this function)
> drivers/ieee1394/sbp2.c:730: (Each undeclared identifier is reported only once
> drivers/ieee1394/sbp2.c:730: for each function it appears in.)

Already fixed.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



