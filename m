Message-Id: <200405042224.i44MOZtL031881@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Newbie question
In-Reply-To: <000201c431cd$d2fd5150$0100a8c0@d20317.tjgo.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 15:25:10 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: cdc.cdc@terra.com.br
Cc: linux1394-devel@lists.sourceforge.net

On  4 May, Cesar wrote:
> maybe I could have the HD recording straight from the camera.

I think there are AV/C recorders (or whatever acronym applies to
these devices). But a usual SBP-2 disk could not do this. SBP-2
targets (disks) read from and write to the memory of initiators
(PCs) by means of asynchronous transactions on request of
commands asynchronously sent by the initiator, whereas a DV
camera streams data by isochronous transactions.
-- 
Stefan Richter
-=====-=-=-- -=-= --=-=
http://arcgraph.de/sr/




