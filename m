From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 0/7] ieee1394, ohci1394, sbp2: properties of address
 ranges
In-Reply-To: <tkrat.54c24e630f030212@s5r6.in-berlin.de>
Message-ID: <tkrat.95b334fb0dc6943e@s5r6.in-berlin.de>
References: <tkrat.54c24e630f030212@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 15 14:40:03 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

I wrote:
>  - Most importantly, sbp2 is now able to figure out by itself
>    whether physical DMA is enabled or not.  If not, sbp2
>    automatically registers its own ARM handlers for data
>    movement.  Recompilation with a mysterious config option is
>    no longer required.

Perhaps this inspires people to run sbp2 after actually disabling
phys_dma in ohci1394 for the very first time in their lives. :-)
Beware, this may cause nasty things like the whole system freezing
hard.  This is an older problem, not a consequence of my patchset.
I observed this problem already a while ago when trying out sbp2 +
ohci1394 without phys_dma.  I believe I posted about it here.
My working hypothesis is that there are race conditions in sbp2,
either related to spinlocks and disabled interrupts, or memory
corruption taking place.

I will enter this into bugzilla.kernel.org but cannot take care
of this issue immediately.  It did not bother anyone in the past,
and it is lower on my TODO list than sbp2's dreaded command
abortions.
-- 
Stefan Richter
-=====-=-==- -=-- -====
http://arcgraph.de/sr/




