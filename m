From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: 1394 on 32 bit architectures
Message-ID: <Pine.LNX.4.44.0210221156520.2021-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 03:59:04 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Just a quick question,
Do the 1394 drivers work on architectures without 64 bit registers?  I 
have noticed liberal usage of u64 types throughout the code so does this 
mean that there will be large changes required to get the drivers working 
on 32 bit architectures?

For your information, I am attempting to get them working on an arm 
architecture (with full PCI/DMA capabilities) with little luck at present.

Thanks,

-- 
-----------------------------------------------------
Matthew Spencer       matthew.spencer@adv.sonybpe.com
Sony BPRL                         Tel:+44 1256 483394



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



