Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030311133748.A6055@morpheus>
References: <20030311120226.A5821@morpheus>
	 <NDBBLGIKBJENLAMOLFHGOENFBKAB.mknecht@controlnet.com>
	 <20030311133748.A6055@morpheus>
Message-Id: <1047418641.10181.327.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 13:38:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>, Mark Knecht <markknecht@attbi.com>

On Tue, 2003-03-11 at 18:37, Dan Maas wrote:
> * Mark Knecht (mknecht@controlnet.com) wrote:
> > Assume for simplicities sake, and for arguments sake (making a simple
> > argument?) ;-) that the audio subsystem is running at the default sample
> > rate for Jack - 48KHz. 1394 Iso cycles are running at 8KHz, which means that
> > for each Iso cycle we expect to send something close to 6 bytes of data.
> 
> That's correct. One would hope that most AMDTP equipment actually does
> send *exactly* 6 bytes of data per cycle. But you'll have to check the
> spec - I'm not sure AMDTP actually *requires* such an ideal
> transmitter, or whether off-the-shelf AMDTP hardware will behave this way.

Heh, ah.  Hmm.  6 bytes.  Hmm.  One sample per packet then :)

> > I think this is a great way to get started, but it will fall flat very
> > quickly in the studio. I already run 100's of audio channels in Jack. We
> > cannot put a single audio channel on a single Iso channel. More likely we
> > need a mechanism for connection management that says each PC on the 1394
> > network transmits on a single Iso channel, and packs it's audio data into
> > the same channel. On the receiving end we need to pull out the pieces of
> > audio that go to our applications and ignore the rest.
> 
> That would be a neat approach. Do the AMDTP or mLAN specs allow things
> like this? I have been assuming that only one stream of audio would be
> transmitted on each isochronous channel. If you wanted to invent your
> own protocol, you could of course do that also.

OK, this has got me even more confused now :)  Could you clarify my
understanding of what's going on on the 1394 bus?  From what I can tell,
there are 8000 iso "cycles" per second, the start of which is signified
by a specific packet from a specific host.  During a cycle, a number of
packets may be transmitted over the bus.  What are the limits on the
number and sizes of packets that may be transmitted?  By whom can they
be transmitted?  I also understand that there are 64 isochronous
"channels" that a packet can (or must) be designated as being sent on
after doing some 1394 magic with some resource manager.  Do the channels
have any significance other than to distinguish packets destined for one
reciever from packets destined for another reciever?  Eg, are there
bandwidth limits on single channels or on all isochronous channels
together?

Also, I'm confused as to when the interrupt occurs from the card.  You
said before that I could get an interrupt (or a callback I think; I
assume the callback originates from the interrupt handler) when there is
space in the transmit buffer for a lower bound X packets.  Is the
interrupt based on the card's clock?  Ie, is it at all possible to get a
periodic interrupt for sending packets?

Cheers,

Bob

-- 
Bob Ham <rah@bash.sh>




