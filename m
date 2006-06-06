Message-ID: <4485FD32.6030905@s5r6.in-berlin.de>
Date: Wed, 07 Jun 2006 00:09:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to change default for 1394b to 400Mbps
References: <4485E9FC.4080900@raytheon.com>
In-Reply-To: <4485E9FC.4080900@raytheon.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rwcrocombe@raytheon.com>
Cc: linux1394-devel@lists.sourceforge.net

Robert Crocombe wrote:
> In an earlier message, someone (Stephan?) mentioned that currently 
> transmission speed for 1394b devices defaults to 800Mbps since the 
> extended link/phy stuff isn't implemented as yet.  I need to have this 
> be 400Mbps for an application, but wasn't able to find the right spot 
> for a change in about 30 minutes of poking around, and currently the 
> mailing list archive search is giving me a 500 Internal Server Error 
> right now.
> 
> Could someone point me to the right spot?

I wrote a patch a while ago which uses nodemgr's config ROM probing 
routine to test for maximum possible asynchronous speed between the 
local node and each remote node (but not between two remote nodes). This 
should work for
  - S100B...S400B PHYs,
  - 1394a/b devices which have link that does not support the maximum
    speed of its own PHY,
  - S800B devices which are connected via a 1394a or 1394a/b cable.

The patch has been added to -mm a few days ago and will perhaps be 
merged into Linux 2.6.17. If this patch is what you need, you can apply 
it as part of a patch bundle for Linux 2.6.14 or newer kernels, 
available from http://me.in-berlin.de/~s5r6/linux1394/updates/ , or try 
your luck with the -mm patchset or try to apply the patch alone:
http://me.in-berlin.de/~s5r6/linux1394/submitted/54-ieee1394-support-for-slow-links-or-slow-1394b-phys.patch
or http://marc.theaimsgroup.com/?l=linux1394-devel&m=114338880611751 .

Another idea would be to change the definition of IEEE1394_SPEED_MAX in 
drivers/ieee1394/ieee1394.h. I did not try this myself though; I am 
afraid that ieee1394_core.c's build_speed_map() will still set a speed 
of S800 for nodes with 1394b PHYs.

If you apply my patch _and_ manipulate IEEE1394_SPEED_MAX, it should be 
possible to enforce a maximum speed of anything between and including 
S400...S3200. I believe right now an artificial limitation to 
S100...S200 is not even possible with my patch. I will look into it. 
(Anyway, the purpose of the patch is to have it working without 
artificial speed limit.)

Why is it that you want to limit the speed to S400? Dou you have 
hardware of one of the above listed types or is it some completely 
different requirement?
-- 
Stefan Richter
-=====-=-==- -==- --==-
http://arcgraph.de/sr/



