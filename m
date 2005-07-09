From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 1299 - trunk
Message-ID: <20050709182224.GK29099@phunnypharm.org>
References: <E1DrJR6-0007Yn-N8@bristol.phunnypharm.org> <200507091817.j69IHh5Y002242@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507091817.j69IHh5Y002242@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 11:23:12 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

On Sat, Jul 09, 2005 at 08:17:43PM +0200, Stefan Richter wrote:
> On  9 Jul, SVN User wrote:
> > Replace CONFIG_PMAC_PBOOK by CONFIG_PPC_PMAC/ in ohci1394's suspend
> > and resume callbacks. Patch taken from linux-2.6.13-rc2. Original
> > author of the patch is not known to me.
> > 
> > Signed-off-by: Ben Collins <bcollins@debian.org>
> > Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> Post scriptum: The patch is part of Benjamin Herrenschmidt's patch which
> replaces CONFIG_PMAC_PBOOK by other config options.
> http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=8c8709334cec803368a432a33e0f2e116d48fe07

Since we're not syncing with Linus, this isn't that important. We just
have to verify where are patches come from when we merge with him.

But thanks for checking into it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/

