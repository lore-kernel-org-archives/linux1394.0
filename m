From: Ben Collins <bcollins@debian.org>
Subject: Re: firewire problems with suspend
Message-ID: <20040606192012.GB9278@phunnypharm.org>
References: <20040606180925.GA4542@elf.ucw.cz>
Mime-Version: 1.0
In-Reply-To: <20040606180925.GA4542@elf.ucw.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun  6 13:06:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pavel Machek <pavel@ucw.cz>
Cc: linux1394-devel@lists.sourceforge.net, kernel list <linux-kernel@vger.kernel.org>

On Sun, Jun 06, 2004 at 08:09:25PM +0200, Pavel Machek wrote:
> Hi!
> 
> There are some bad problems with firewire & swsusp. This fixes some,
> but other remain. If ohci1394 is removed before suspend, then
> reinserted, then rmmod hangs.
> 
> This is certainly better better than what was there, what about
> applying?

Applied, thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



