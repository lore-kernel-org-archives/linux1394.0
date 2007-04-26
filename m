MIME-Version: 1.0
Subject: RE: agere chip and repeater (Re: regression in repeater support)
Date: Thu, 26 Apr 2007 15:39:01 +0200
Message-ID: <BBAE756DD108364190F99D76BF1B410139CD9D@srv-com-1-bode.bode.local>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumergroup.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>, Dan Dennedy <dan@dennedy.org>

Hello Stefan,

>> we used Agere chips heavily and they have pretty good silicon.
>> I doubt the agere - repeater problem can be reproduced only with=20
>> your on board agere type card.
>
> The FW323 is apparently an integrated PHY and link.  So there is a
> chance that boards with the same revision of the FW323 behave the same
> down to the physical layer.=20=20

Sure, actually I doubt it's a problem of agere's ohci controllers.=20
Hopefully, they all have the same behaviour, but IHMO it's an effect of=20
the repeater or of S800 boss arbitration in combination with legacy mode.

> Did you use it together with 1394b hardware
> on occasion?  (I did so without problem, but the host PC ran OS X.)

Well, we used it only with 1394a hardware/repeater.=20

If the same hardware does work correctly on MacoSX this indicates a problem
in ohci1394 selfid parsing mechanism.

Best Regards

Matthias
Software Engineer

Baumer Optronic GmbH
www.baumeroptronic.com




