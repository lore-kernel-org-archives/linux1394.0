From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: affect of plugging/unplugging running isoc apps
Message-ID: <NDBBLGIKBJENLAMOLFHGGEAHBMAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <3E8B125E.2010408@keyww.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  2 09:03:33 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>, Linux1394 <linux1394-devel@lists.sourceforge.net>

<SNIP>
> What exactly is the expected behavior when one pulls a cable out of/puts
> it back in to the adaptor of an app spewing/recieving data on the
> isochronous channels.
<SNIP>

Travis,
   Generically speaking, when a cable is pulled out, a bus reset occurs. At
that point transmitting devices use the Iso channel for 1 more second while
they attempt to reallocate the same channel number and bandwidth. If they
succeed, then they can go on transmitting. If they fail, they wait until 1
second has passed and then work to allocate a new Iso channel. In this case
they must inform their listeners that the stream is on a new Iso channel.

   Generically speaking, the same thing happens when a cable is plugged in
also. A bus reset occurs and the same process takes place.

   If the cable that is pulled is the talker, then the talker finds itself
on a 1394 bus all alone with no one attached to it's cable, so the Phy
doesn't transmit at all. when it's plugged back in, it would go through a
sequence similar to power up.

Hope this helps,
Mark






