Message-ID: <44D853AB.5050401@s5r6.in-berlin.de>
Date: Tue, 08 Aug 2006 11:04:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] ieee1394: update MAINTAINERS
References: <tkrat.c2b8d133bd52a5d9@s5r6.in-berlin.de>
	<1155005450.31278.46.camel@grayson.internal.net>
In-Reply-To: <1155005450.31278.46.camel@grayson.internal.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@ubuntu.com>
Cc: Jody McIntyre <scjody@modernduck.com>, linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Mon, 2006-08-07 at 23:33 +0200, Stefan Richter wrote:
>> Point to current 1394 git tree.  Remove redundant info about ohci1394.
>> 
>> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> How about kicking the maintainer back to me or you since Jody seems to
> be MIA.

I think we should wait for a sign from Jody until at least after
summer's end before removing his contact.

As for me, although I occasionally meddle in subsystem maintenance
affairs these days, I am not a suitable subsystem maintainer as I am
totally ignorant of everything concerning isochronous applications and
the respective implementation.

> Also, do you have any patches for me that are not upstream that I can
> include in 1394 git?

I could send you some later today. Some are already in -mm, but those
which are acceptable to go into Linus' 2.6.19 should of course be queued
up in your tree first. In 2.6.18-rc3-mm2:
  git-ieee1394-fixup
  ieee1394: fix kerneldoc of hpsb_alloc_host
[these two deal with a hickup caused by the lockdep annotations patch]
  ieee1394: shrink tlabel pools, remove tpool semaphores
  ieee1394: remove #include <asm/semaphore.h>
  ieee1394: sbp2: safer last_orb and next_ORB handling
  ieee1394: sbp2: discard return value of sbp2_link_orb_command()
  ieee1394: sbp2: optimize DMA direction of command ORBs
  ieee1394: sbp2: safer initialization of status fifo
  ieee1394: sbp2: more checks of status block
  ieee1394: sbp2: convert sbp2util_down_timeout() to waitqueue
  Initialize ieee1394 early when built in

Other patches that appeared at the list:
  the scheduled removal of drivers/ieee1394/sbp2.c:force_inquiry_hack
  video1394: add poll file operation support
  ieee1394: safer definition of empty macros
  ieee1394: sbp2: workaround for write protect bit of Initio firmware
  ieee1394: sbp2: enable auto spin-up for all SBP-2 devices

My sbp2 ORB and status block stuff reflects a work in progress but can
be merged in its current state. (AFAICS)
-- 
Stefan Richter
-=====-=-==- =--- -=---
http://arcgraph.de/sr/



