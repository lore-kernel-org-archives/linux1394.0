From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: IRQ rate for DV
Message-ID: <Pine.LNX.4.44.0210241613370.1740-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 08:22:07 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,
I am now having much more success with the 1394 drivers (after some 
initial mistakes), but I do have one question.  I asked a while back what 
the IRQ rate for a live DV stream would be, and the answer came back 'as 
low as 2 per frame', but what I am actually seeing it ~400 per frame.

This kind of IRQ rate is killing my system (SA1110 + PCI bridge + OHCI 
compliant 1394) and the DV is coming back broken (I am assuming because 
the tasklets are unable to rip the data out of the DMA buffers before they 
are overwritten).I was wondering if there is anything I may have forgotten 
to do to achieve a lower IRQ level?

Thanks for your time,

Mat



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



