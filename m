Subject: Re: Minimize the latancy of DVTS
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <20030226221244.A23412@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
	<20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla> 
	<20030226221244.A23412@morpheus>
Message-Id: <1046317243.2297.12.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 19:42:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 19:12, Dan Maas wrote:
> * Mark Knecht (markknecht@attbi.com) wrote:
> > I think this is mostly correct, but misses the point that there may be a
> > bus reset that stops a given packets from being transmitted until they
> > are potentially late. (Depending on how much buffering you are using.)
> > The DV enabled links from TI have the ability to remove packet from the
> > transmit queues if the presentation time has passed. 
> 
> My attitude towards bus resets has been "all bets are off". i.e. if a
> bus reset happens, the data stream is interrupted, so treat it like an
> error case. 
> 
> This is mostly because in my applications I cannot tolerate any
> dropped packets, so if a bus reset occurs I must re-start everything
> from the beginning.
> 
> Of course, there are applications that need to handle bus resets more
> gracefully. This is something I need to work on with rawiso.
> Currently, if a bus reset happens during transmission, the only thing
> you can do is iso_stop() and iso_start() again. I know the IEC 61883
> spec describes how to recover successfully from a bus reset, I just
> haven't implemented it yet.
> 
> Regards,
> Dan
> 

Dan,
   I can see that this makes sense for a certain class of high
performance apps, or apps that cannot lose data. (even though the 1394
spec does not guarantee that lost Iso packets are ever reported.)
However, then intention of 1394, and actually stated a number of places
in 1394 is that nothing in the Iso area is supposed to be effected by a
bus reset. It is technically NOT and error case, but rather a situation
we are supposed to deal with. The IRM doesn't change, or not
immediately. Cycle Master doesn't change, or at least not immediately.
Channels are still valid for at least one second. Cycle count goes on,
except that a few might be missed. on the receiving end even if they
were transmitted by the Cycle Master.

   I believe we can do this right. I understand it does take time.
(Humm...August 1999 when I got here...)

Mark






