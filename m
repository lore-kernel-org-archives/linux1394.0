Date: Tue, 4 Aug 2009 14:02:13 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <254541667.3764951249387333064.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <1459936201.3764151249387079004.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?utf-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi again,

I missed a detail which could have importance.
When I make the following connections:
PCILynx -- PCMCIA OHCI -- Audio device

PCMCIA OHCI computer is running a Windows OS having the Windows driver for the audio device. I use it because it's the only way I have for connecting 2 devices around OHCI under Windows.

The device is usable like with PCMCIA OHCI -- Audio device.
When I run nosy at turn on, I don't get any traffic (peer to peer traffic I guess?) but a ROMConfig reading.
Something interesting is that when one bus reset occurs, I got the following output from nosy:
770459  phy config: set_gap_count=8
770942  bus reset
770944  self id: phy_id=01, link active, gap_count=8, speed=S400
770958  self id: phy_id=02, link active, gap_count=8, speed=S400, irm contender, initiator

Is the set_gap_count=8 important? Usually, I find gap_count=63.

I hope this detail is significant. I put a detail nosy output of the poweron in the next mail.

Regards,
Olivier



