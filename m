From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] specifying ohci iso dma receive modes and irq intervals
Message-ID: <20031112175333.GT7904@phunnypharm.org>
References: <29678.1068465179@www22.gmx.net>
Mime-Version: 1.0
In-Reply-To: <29678.1068465179@www22.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 12 10:27:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net, dmaas@maasdigital.com

On Mon, Nov 10, 2003 at 12:52:59PM +0100, Alexander Neundorf wrote:
> Hi, 
>  
> attached are patches against current libraw1394, kernel 2.6 and 2.4 ieee1394
> 

I'll let others comment on the code, but my main concern with the patch
is all the formatting. Your tabs don't line up with the existing code.
Can't apply it as-is until that is fixed.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



