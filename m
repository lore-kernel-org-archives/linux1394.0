From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200804012248.m31Mmoef021991@turbo.physics.adelaide.edu.au>
Subject: Re: iso transmit cycle skip patch
Date: Wed, 2 Apr 2008 08:18:50 +0930 (CST)
In-Reply-To: <mailman.45.1207076637.18684.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at Apr 01,
	2008 12:03:57 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: wagi@monom.org, pieterp@joow.be, Jonathan Woithe <jwoithe@localhost>

> > Is anyone of you transmitting other isochronous protocols over raw1394 
> > for which this deferred transmission after FIFO underflow would not be 
> > desirable?  (Note, this change does not affect video1394 or dv1394, nor 
> > reception over raw1394.)
> 
> From my experience with the IEC 61883 protocol it isn't a good idea to 
> drop data. Of course, I can only speak for the BeBoB based products.
> They don't have any way to handle a dropped packet. 
> 
> If a packet is missing you hear silence. I agree with Pieter, this patch just
> changes the behavior in case of an transmit 'error'. So there shouldn't be
> any regressions at least for all BeBoB based products. I suspect the same
> applies to MOTU devices.

I must admit that I haven't quite managed to follow what the impact of this
patch would be.  As I understand it, it addresses behaviour during an error
condition.  Since it's an error condition things probably fall apart for the
MOTU anyway, so any change in behaviour won't be a regression.

With regard to the MOTU devices, they are very picky with regard to their
incoming streaming packets.  If the packet timestamps drift too much from
what is expected the device gives up and you loose sync.  Precisely what
would happen if an expected packet simply failed to arrive I don't know.  It
may carry on just fine or it may spit the dummy because the timestamp it
eventually gets isn't what it expected.  I'll see if I can run a few quick
tests tonight to discover the impact of missing iso packets.

Regards
  jonathan



