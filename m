Message-Id: <200302040057.h140vBKm006109@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: linux1394.org website updates
In-Reply-To: <Pine.LNX.4.33L2.0301312007030.11015-100000@dragon.pdx.osdl.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  3 16:58:05 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: rddunlap@osdl.org, dan@dennedy.org

On 31 Jan, Randy.Dunlap wrote:
> | The SBP-2 driver is supported only as a loadable kernel module.
> | (Is this still true?)
> 
> It can be compiled into the kernel image in both 2.4.20 and
> 2.5.59.

There was a posting to linux1394-user just yesterday, saying this
won't work reliably in 2.4.19 (often fails to detect SBP-2
devices after a boot). I suppose the init code of sbp2 has not
changed with regard to this issue since 2.4.19, but I may have
missed it.
-- 
Stefan Richter
-=====-=--== --=- --=--
http://arcgraph.de/sr/




