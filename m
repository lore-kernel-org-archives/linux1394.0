From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: [Jackit-devel] alsa pcm_jack plugin
Message-ID: <NDBBLGIKBJENLAMOLFHGMEDEBJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030228164457.A27769@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 14:02:02 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>


> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Maas
> Sent: Friday, February 28, 2003 1:45 PM
> To: Mark Knecht
> Cc: Bob Ham; Linux 1394 Mailing List
> Subject: Re: [Jackit-devel] alsa pcm_jack plugin
>
>
> * Mark Knecht (markknecht@attbi.com) wrote:
> > > I would much rather have the AMDTP just do the appropriate things with
> > > individual packets rather than putting them on the wire
> itself.  Ie, in
> > > the protocol stack, have the AMDTP stuff sit *next* to your audio-1394
> > > program rather than between it and the rawiso driver.  I don't know
> > > about the standard at all, so I don't know if it's necessary to do
> > > AMDTP-specific stuff (apart from with the packet format) when getting
> > > data on the wire.
>
> I don't really see the need for that, but you could probably do it
> using libiec61883... I'm not 100% familiar with AMDTP, but I believe
> it does two major things: first, it breaks the audio stream into
> packets and adds a header (the so-called "CIP" header) to each packet.
> Second, it throttles the rate of data transmission using a ratio
> algorithm. (e.g. for a given audio format, the proper data rate might
> be something like 1 and 3/4ths packets per 1394 cycle - libiec61883's
> throttling algorithm will send one packet on some cycles, and two
> packets on some cycles, to achieve an average rate of 1.75 packets/cycle).
>
> Regards,
> Dan
>

Dan,
   Hi. The above was actually written by Bob, but the information is good
and timely. Thanks.

   I wanted to ask whether libiec61883 is capable of creating packet streams
for transmission, or whether it only handles the reception side. I
understood that Manfred's app was a player (I.e. - receiving packets and
sending them to a sound card) but in our case we need to send and receive.

Thanks,
Mark





