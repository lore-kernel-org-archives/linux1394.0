Message-ID: <F6E1228667B6D411BAAA00306E00F2A5161A47@pdc2.nestec.net>
From: MINI MOL <mini@nestec.net>
Subject: Enabling PCILynx SNOOP functionalty
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  7 05:47:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hi,

I have purchased the Unibrain Fireboard 400 PCILynx card.
The card is working fine with Linux without the snooping mode enabled.

But I need to enable snooping functionality. 
I have set the LINK_CONTROL_SNOOP_ENABLE flag and also increased the FIFO
sizes(to avoid the GRF overflow).

But now I am not getting the correct functionality when snooping is enabled.
I am unable to send/receive packets.
Also I am not getting 1394 transactions between other nodes in the bus.

According to the PCILynx functional specification, when card is set to SNOOP
mode only DMA channel 0 is used.
But I haven't done anything in this regard? Do I have to change anything
here?

Also, what all need I do to enable proper snooping functionality in the
PCILynx card?

Regards,
Mini




