From: "Cesar" <cdc.cdc@terra.com.br>
Subject: RE: Newbie question
Message-ID: <000d01c43234$7d4b46b0$0100a8c0@d20317.tjgo.com>
MIME-Version: 1.0
In-Reply-To: <200405042224.i44MOZtL031881@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 17:05:04 2004
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


On  4 May, Cesar wrote:
> maybe I could have the HD recording straight from the camera.

I think there are AV/C recorders (or whatever acronym applies to these
devices). But a usual SBP-2 disk could not do this. SBP-2 targets
(disks) read from and write to the memory of initiators
(PCs) by means of asynchronous transactions on request of commands
asynchronously sent by the initiator, whereas a DV camera streams data
by isochronous transactions.

*** I thought that could be the case. Looking at libraw1394, I must give
the receive functions a pointer to a memory location, so this means I
can't send it right to the HD. But I was hoping there could be a
work-around, because I know its possible. Maybe I don't have the right
HD for this, as you pointed out... 





