Message-ID: <F6E1228667B6D411BAAA00306E00F2A51619B5@pdc2.nestec.net>
From: MINI MOL <mini@nestec.net>
Subject: 1394.1 support in ohci driver
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 30 23:44:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hi,

I need to configure the 1394 stack in a PC as a 1394 bridge.
Is it possible for me to modify the ohci 1394 driver to support 1394
bridging functionality(1394.1)?

Specifically I want to know

1. Can the current linux ohci driver be modified so that it will receive all
the packets on the 1394 bus?
2. Does the driver support sending packets to any bus?

Going through the code and doing some sample tests, it seems to me that both
of the above are not possible.
The ohci driver receives only the packets addressed to it. The rest is
handled by the firmware in the card.

Also I could sent only to the local bus. Sending to any other failed with
OHCI event 3.

Please help,

Thanks,
Mini






