Subject: Re: Minimize the latancy of DVTS
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <1046318432.1894.66.camel@kino.dennedy.org>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
	 <20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla>
	 <20030226221244.A23412@morpheus>  <1046317243.2297.12.camel@Godzilla>
	 <1046318432.1894.66.camel@kino.dennedy.org>
Message-Id: <1046324285.1043.54.camel@titanium>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 21:39:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Mark Knecht <markknecht@attbi.com>, Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

I'm posting this from home and this is entirely from memory so I may
have some details incorrect.

I seem to recall that the IRM can change as the result of a bus reset. 
It is the node closest to the root node with its contender bit set in
the selfid (if the root node itself does not have the contender bit
set).

I also seem to recall that the bus should try to keep the same root
node, IRM, and bus manager after a reset when possible, though it is not
always possible (particularly when the bus topology changes).

Because the IRM can be detected from the selfids, the selection of the
IRM happens very quick after a bus reset.

Iso communication and channel allocation is a different story all
together.  Iso channels are _allowed_ to continue transmitting on their
old channel for up to 1 second after the bus reset.  Nodes that have
allocated a channel prior to the bus reset may attempt to reallocate the
exact same channel number as soon as the IRM is determined.  New bus
channel allocations must wait a short duration after the bus reset
before allocating a channel.  This is to allow channel owners to keep
the channels they allocated prior to the bus reset.

I think that it may be possible for an iso application to survive a bus
reset.  The biggest problem I see would be handling the channel
reallocation in user space within the time frame needed before new
channel allocations can take place.

Again this is from memory so some of what I've stated above may be
suspect, but I think it is basically correct.


On Wed, 2003-02-26 at 20:00, Dan Dennedy wrote:
> On Wed, 2003-02-26 at 22:40, Mark Knecht wrote:
> > in 1394 is that nothing in the Iso area is supposed to be effected by a
> > bus reset. It is technically NOT and error case, but rather a situation
> > we are supposed to deal with. The IRM doesn't change, or not
> > immediately.
> 
> Really? It is my understanding IRM does change, but I don't understand
> what you mean by "not immediately."
> 
> > Cycle Master doesn't change, or at least not immediately.
> > Channels are still valid for at least one second. Cycle count goes on,
> 
> It is my understanding, channels are not valid because the IRM changes
> and even if it does not change, the IRM registers are cleared. I can
> confirm that this does happen even if ohci1394 is not the IRM. Again, I
> am not sure what you mean by "still valid for at least one second."
> 
> If there is latency with respect to IRM and its register state, and it
> eventually always changes, then what's the point? You will eventually
> have to stop iso, re-perform the connection management, and commence iso
> activity anyway, right? IEC 61883-1 CMP even describes things that must
> be done for broadcast connections (set broadcast connection count on
> plugs) and that begins with resource allocation at the IRM. 
> 
> 
> 
> 
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Scholarships for Techies!
> Can't afford IT training? All 2003 ictp students receive scholarships.
> Get hands-on training in Microsoft, Cisco, Sun, Linux/UNIX, and more.
> www.ictp.com/training/sourceforge.asp
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg <kberg@pobox.com>




