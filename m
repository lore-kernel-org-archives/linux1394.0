Subject: Re: Minimize the latancy of DVTS
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <20030226200739.B23153@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se> 
	<20030226200739.B23153@morpheus>
Message-Id: <1046310796.1781.9.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 17:54:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 17:07, Dan Maas wrote:
> * Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> > Or, I have to figure out how to get those timestamps right. If I
> > would make an attempt at using the cycle_offset value, where do I
> > get it from? Would you, Dan, have to change the rawiso API to
> > make it availible in the xmit handler, or could I bypass libraw
> > and get it from elsewhere (just for testing)?
> 
> I don't think I could give you a meaningful value. rawiso knows
> exactly what cycle number a packet will be transmitted on, but it
> can't predict what the cycle offset will be!

I think this is mostly correct, but misses the point that there may be a
bus reset that stops a given packets from being transmitted until they
are potentially late. (Depending on how much buffering you are using.)
The DV enabled links from TI have the ability to remove packet from the
transmit queues if the presentation time has passed. 

Cycle offset is (mostly) meaningless on the transmit side for data
packets. Dan is completely correct. You cannot tell when the packet will
actually be transmitted, due to Iso arbitration on the bus, bus resets,
and Async packets over running the actual beginning of the Iso cycle.

Unlike Dan I do think that the Cycle_Offset is important, but I need to
find the proof. That responsibility is on me until I do. However, with a
standard OHCI controller like we use there may be nothing we can do with
it. That does not mean that it is useless to ALL 1394 Links though! The
TI data sheets for the DV enabled links have examples of its use, but
I'd like to try to distill it a bit before using up more bandwidth on
the subject. Possibly tomorrow...

Thanks,
Mark




