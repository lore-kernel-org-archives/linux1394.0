Message-ID: <42C44398.10609@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [PATCH] disable_irm not thorough enough
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 30 12:11:55 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> ieee1394's disable_irm parameter missed to switch off every last
> reminder of IRM capability.
> 
> csr.c, add_host(): Clear IRMC in the initial ROM image.
> 
> ohci1394.c, ohci_initialize(): Explicitly clear IRMC in the bus
> options and selfID. We should not rely on a power reset default of 0.

PS: A recent discussion on linux1394-user 
(http://marc.theaimsgroup.com/?t=111904791900002) has shown that without 
the patch, IRMC is always set in the bus options even if ieee1394 was 
loaded with disable_irm=1.

The selfID is another matter. The spec says that the selfID's contender 
flag is cleared to 0 on power reset "if hardware 
implementation-dependent means are not available to configure the power 
reset value of this bit". We better don't count on the flag being zero 
when ohci1394 gets started.

Also remember to apply the related patch for pcilynx which turns a 
logical Not into a bitwise Not as originally intended:
http://marc.theaimsgroup.com/?m=111938703207920
-- 
Stefan Richter
-=====-=-=-= -==- ====-
http://arcgraph.de/sr/



