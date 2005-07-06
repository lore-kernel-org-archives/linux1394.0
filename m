From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] output number of send/recv contexts
Message-ID: <20050707005842.GF28181@phunnypharm.org>
References: <b67e5e64ce71dd93433ff9688f384ce4@pocketinet.com>
Mime-Version: 1.0
In-Reply-To: <b67e5e64ce71dd93433ff9688f384ce4@pocketinet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 18:00:11 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@pocketinet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, Jul 06, 2005 at 05:38:05PM -0700, Travis Griggs wrote:
> It would be really nice if the DEBUGMSG which indicates how many 
> recieve/xmit contexts are available were not a DEBUGMSG, but standard. 
> Patch below to change it.

How about putting this in one line of output. Don't want to clutter dmesg
any more than we have to.

> I just used svn diff's output, is there a different way I need to 
> create it?

SVN diff is the prefered method for us, thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



