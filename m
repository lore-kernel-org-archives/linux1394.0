Subject: Re: [Jackit-devel] alsa pcm_jack plugin
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <1046434530.8806.149.camel@insanity.tek.net>
References: <NDBBLGIKBJENLAMOLFHGCEPFBIAB.mknecht@controlnet.com>
	<1046379477.8739.99.camel@insanity.tek.net>
	<20030227183332.A25698@morpheus> 
	<1046434530.8806.149.camel@insanity.tek.net>
Message-Id: <1046437548.1264.11.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 05:07:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-28 at 04:15, Bob Ham wrote:

> 
> > > Ditto; the 1394 dma engine acts as the alsa interrupt source, which
> > > eventually initiates the jack graph's processing.
> > 
> > That sounds good. AMDTP will be implemented as a user-space library
> > that talks with our "rawiso" driver (isochronous transmission and
> > reception). (currently AMDTP is a kernel module, but that is a
> > pre-rawiso vestige; it will move into user-space son). 
> 
> I would much rather have the AMDTP just do the appropriate things with
> individual packets rather than putting them on the wire itself.  Ie, in
> the protocol stack, have the AMDTP stuff sit *next* to your audio-1394
> program rather than between it and the rawiso driver.  I don't know
> about the standard at all, so I don't know if it's necessary to do
> AMDTP-specific stuff (apart from with the packet format) when getting
> data on the wire.
> 
Not totally sure I'm following. To some extent I think it does, along
with all the other protocol driverss, as you can transfer AMDTP, raw
isochronous, asynchronous, mLAN and other protocols on the 1394 bus at
the same time.

I'm probably just not understanding your meaning. 




