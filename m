Message-Id: <200303280138.h2S1cYrw032561@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: nodemgr in linux-2.4 = broken
In-Reply-To: <1048800952.9511.1084.camel@localhost>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 27 17:40:05 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

On 27 Mar, Dan Dennedy wrote:
> something after Rev 810 made ieee1394 extremely less stable for me.

Maybe it is another issue than that what I saw --- or maybe it is
actually the same problem but it was unlikely to occur until some
change after 810 made it more apparent in the environment you are
typically using.

> Do you deny that 810 is more stable than a later Rev?

I can neither confirm nor deny.

> A recently introduced bug is typically easier to chase down than
> a 2 year old bug.

True. But if it is indeed something around Rev 810, I can't
contribute.

(The issue I see here seems to be corruption of node_list. The
probability of such incidents depends on the way I compile
ohci1394 and on the external nodes I connect. That is, I can make
nodemgr extremely less stable for me independent of the linux1394
Rev.)
-- 
Stefan Richter
-=====-=--== --== ===--
http://arcgraph.de/sr/



