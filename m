Message-Id: <200507091817.j69IHh5Y002242@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [SVN-Commits] rev 1299 - trunk
In-Reply-To: <E1DrJR6-0007Yn-N8@bristol.phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 11:18:08 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

On  9 Jul, SVN User wrote:
> Replace CONFIG_PMAC_PBOOK by CONFIG_PPC_PMAC/ in ohci1394's suspend
> and resume callbacks. Patch taken from linux-2.6.13-rc2. Original
> author of the patch is not known to me.
> 
> Signed-off-by: Ben Collins <bcollins@debian.org>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Post scriptum: The patch is part of Benjamin Herrenschmidt's patch which
replaces CONFIG_PMAC_PBOOK by other config options.
http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=8c8709334cec803368a432a33e0f2e116d48fe07
-- 
Stefan Richter
-=====-=-=-= -=== -=--=
http://arcgraph.de/sr/


