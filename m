Message-ID: <F6E1228667B6D411BAAA00306E00F2A51619D3@pdc2.nestec.net>
From: MINI MOL <mini@nestec.net>
Subject: PCILynx PHY controller support 
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  3 05:15:54 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>
Cc: VISHNUDAS P <vishnudasp@nestec.net>

Hi,

We need a PCILynx based 1394 card as our work involves snooping all the
packets in the 1394 bus as part of a 1394 bridge simulation.

There is a comment in pcilynx.c in the 'generate_own_selfid' function  that
"We assume a TSB21LV03A phy here."

Does the current PCILynx have any restrictions regarding the PHY controller?
Is this the only PCILynx PHY controller supported by the linux PCIlynx
driver?

Also it would be helpful if anyone can suggest some PCILynx cards that works
well with Linux.

Regards,
Mini






