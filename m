Message-ID: <4630A34D.5070301@s5r6.in-berlin.de>
Date: Thu, 26 Apr 2007 15:04:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: agere chip and repeater (Re: regression in repeater support)
References: <BBAE756DD108364190F99D76BF1B410139CD9C@srv-com-1-bode.bode.local>
In-Reply-To: <BBAE756DD108364190F99D76BF1B410139CD9C@srv-com-1-bode.bode.local>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumergroup.com>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>, Dan Dennedy <dan@dennedy.org>

Matthias Hänel wrote:
> we used Agere chips heavily and they have pretty good silicon.
> I doubt the agere - repeater problem can be reproduced only with 
> your on board agere type card.

The FW323 is apparently an integrated PHY and link.  So there is a
chance that boards with the same revision of the FW323 behave the same
down to the physical layer.  Did you use it together with 1394b hardware
on occasion?  (I did so without problem, but the host PC ran OS X.)

> Is there any information about the repeater? Which phy is used?
> The only thing that I could imagine is that the 800 MB-fiberoptic
> repeater doesn't support legacy arbitration. In this case S100 
> packets will probably work and everything else won't.

http://www.unibrain.com/Products/p1394/GOF.htm says it's a TSB81BA3D,
and http://focus.ti.com/docs/prod/folders/print/tsb81ba3d.html says it's
fully compliant to 1394a.  There is also an errata document there but it
doesn't mention anything related to 1394a signaling or arbitration.
-- 
Stefan Richter
-=====-=-=== -=-- ==-=-
http://arcgraph.de/sr/



