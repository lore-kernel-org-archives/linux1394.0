From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [Jackit-devel] alsa pcm_jack plugin
Message-ID: <20030228164457.A27769@morpheus>
References: <NDBBLGIKBJENLAMOLFHGCEPFBIAB.mknecht@controlnet.com> <1046379477.8739.99.camel@insanity.tek.net> <20030227183332.A25698@morpheus> <1046434530.8806.149.camel@insanity.tek.net> <1046437548.1264.11.camel@Godzilla>
Mime-Version: 1.0
In-Reply-To: <1046437548.1264.11.camel@Godzilla>; from markknecht@attbi.com on Fri, Feb 28, 2003 at 05:05:48AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 13:46:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (markknecht@attbi.com) wrote:
> > I would much rather have the AMDTP just do the appropriate things with
> > individual packets rather than putting them on the wire itself.  Ie, in
> > the protocol stack, have the AMDTP stuff sit *next* to your audio-1394
> > program rather than between it and the rawiso driver.  I don't know
> > about the standard at all, so I don't know if it's necessary to do
> > AMDTP-specific stuff (apart from with the packet format) when getting
> > data on the wire.

I don't really see the need for that, but you could probably do it
using libiec61883... I'm not 100% familiar with AMDTP, but I believe
it does two major things: first, it breaks the audio stream into
packets and adds a header (the so-called "CIP" header) to each packet.
Second, it throttles the rate of data transmission using a ratio
algorithm. (e.g. for a given audio format, the proper data rate might
be something like 1 and 3/4ths packets per 1394 cycle - libiec61883's
throttling algorithm will send one packet on some cycles, and two
packets on some cycles, to achieve an average rate of 1.75 packets/cycle).

Regards,
Dan




