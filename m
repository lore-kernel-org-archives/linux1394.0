From: Ben Collins <bcollins@debian.org>
Subject: Re: SMP issues, solid hang
Message-ID: <20040612172000.GA18970@phunnypharm.org>
References: <1086994479.5940.19.camel@eclerk.csail.mit.edu>
Mime-Version: 1.0
In-Reply-To: <1086994479.5940.19.camel@eclerk.csail.mit.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 12 11:13:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Jun 11, 2004 at 06:54:39PM -0400, Jonathan Wolfe wrote:
> Still trying to track down some SMP issues.. I get a solid hang
> switching video modes in Coriander, works fine with 1 processor.  The
> latest I tried was 2.6.7-rc2, the same thing has been happening since
> 2.4.21.
> 
> I'm getting no debug info out of the kernel, even on a serial console..
> leads me to believe it's an interrupt issue.. perhaps the bus reset
> logic or the interrupt handler?
> 
> Any suggestions for debugging or where to insert some extra locks or
> prints?

Have you tried enabling debug spinlock?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



