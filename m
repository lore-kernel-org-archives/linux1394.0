From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Minimize the latancy of DVTS
Message-ID: <NDBBLGIKBJENLAMOLFHGCEMJBIAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030226182811.A23007@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 16:00:07 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>, Dan Dennedy <dan@dennedy.org>
Cc: Mathias Sundman <Mathias.Sundman@sungard.se>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

> I am having trouble understanding why the "cycle offset" field is a
> necessary part of an 1394 bus timestamp. Why might one need better
> precision than one bus cycle? (keeping in mind that DV and MPEG-2
> streams all have their own internal synch mechanisms - i.e. DIF blocks
> and MPEG PCR timestamps - I don't know why the receiver would care
> about bus cycles, after the packets have come in through 1394).
>

Only because the 1394 spec says it is. ;-)

Actually, this was alluded to in the long response I gave this morning on
how the receiver uses the value in Cycle Start packet. Without the
Cycle_Offset portion, the only visibility into 'bus time' the receiver would
have would be when it had drifted off by a complete Iso cycle (125uS) and
then it would have to adjust its view of time by that amount. Doing that
causes more jitter on the receiving end.

This all gets down to the physics issue that people should understand about
1394 if you're going to move this sort of data around. The Iso Cycle Time is
actually different in every piece of hardware on the bus, since no two
crystals on the bus have exactly the same frequency. To get around this
'fact', the 1394 hardware uses these values to constantly adjust its view of
bus time.

Don't know if I'm helping or obscuring the understanding though...





