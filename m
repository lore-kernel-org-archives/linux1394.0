Message-ID: <F6E1228667B6D411BAAA00306E00F2A5029D2F3F@pdc2.nestec.net>
From: MINI MOL <mini@nestec.net>
Subject: PCILynx snoop functionality
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  5 02:12:08 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hi all,

I have a requirement to snoop all the packets going through a 1394 bus.

For this purpose I have bought Unibrain Firewire 400 PCILynx card.
I have been able to successfully snoop all the packets in the 1394 bus using
this card.
This was done by setting the LINK_CONTROL_SNOOP_ENABLE flag and programming
only DMA Channel 0 (CHANNEL_LOCALBUS) in accordance with the PCILynx
functional specification. Now my card works as a passive snooper. ie. now I
am able to view
all the packets in the bus but I cannot take part in any 1394 transactions.

But to meet my project requirements fully, I need to set up the card as an
active snooper.
i.e. the card should be able to transmit packets to the bus when it is in
SNOOP mode.
I know that the card would not send acknowledge to any requests addressed to
it. But that is not much of a problem for me.
What is more important for me is that the card should be able to
successfully transmit packets to the bus.
I want to know whether it is possible to setup the card like this or it just
works only as a passive snooper.

Regards,
Mini





