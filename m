Message-Id: <200502080020.j180K8PA029022@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: Re: 1394a link layer with 1394b PHY and speed map
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  7 16:22:44 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Baker, Billy wrote:
> Has anyone else run across this issue?

This is a known issue but AFAIR you are the first to report affected
hardware.

(The case where link speed is lower than phy speed is not handled by the
ieee1394 base driver itself yet. In particular, it is not reflected by
the speed map. Link speed lower than phy speed can be determined from
the bus info block of 1394a compliant nodes.)

> I can certainly make mods to the kernel module but wanted to hear
> what others had to say first.

I think nodemgr could lower the speed map entry of respective nodes as
soon as he has read the bus info block. However this leaves a certain
timeframe after bus resets within which this condition remains
undetected.
-- 
Stefan Richter
-=====-=-=-= --=- -=---
http://arcgraph.de/sr/




