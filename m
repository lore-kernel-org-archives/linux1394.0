From: Ben Collins <bcollins@debian.org>
Subject: Re: Fwd: Re: IP over 1394b
Message-ID: <20040617141648.GI29121@phunnypharm.org>
References: <20040617142820.40613.qmail@web20128.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20040617142820.40613.qmail@web20128.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 17 07:41:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jayateerth Fouzdar <fjayateerth@yahoo.com>
Cc: kberg@pobox.com, linux1394-devel@lists.sourceforge.net

On Thu, Jun 17, 2004 at 07:28:20AM -0700, Jayateerth Fouzdar wrote:
> Hi Steve,
> 
> Thanks for your valuable suggestion.
> When i tried to recompile the linux 2.6.3 kernel with
> new version of drivers  (Linux1394 SVN Repository,
> Revision 1227 ), there were around 4to5 warnings while
> building the modules..like
> "In function 'hpsb_alloc_host' 
> Warning implicit declaration of function
> 'bitmap_zero'"

I didn't say use those drivers, I said use that kernel with the drivers
included with it. The newer drivers make use of things only found in
newer kernels. You'll need to really try the 2.6.7 kernel.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



