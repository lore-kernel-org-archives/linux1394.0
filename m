From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: rawiso 2.4 backport / ioctl stuff
Message-ID: <NDBBLGIKBJENLAMOLFHGAEODBKAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-reply-to: <20030311133748.A6055@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 13:55:05 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

> -----Original Message-----
> From: Dan Maas [mailto:dmaas@maasdigital.com]
> Sent: Tuesday, March 11, 2003 10:38 AM
> To: Mark Knecht
> Cc: Bob Ham; Linux 1394 Mailing List
> Subject: Re: rawiso 2.4 backport / ioctl stuff
> > I think this is a great way to get started, but it will fall flat very
> > quickly in the studio. I already run 100's of audio channels in Jack. We
> > cannot put a single audio channel on a single Iso channel. More
> likely we
> > need a mechanism for connection management that says each PC on the 1394
> > network transmits on a single Iso channel, and packs it's audio
> data into
> > the same channel. On the receiving end we need to pull out the pieces of
> > audio that go to our applications and ignore the rest.
>
> That would be a neat approach. Do the AMDTP or mLAN specs allow things
> like this? I have been assuming that only one stream of audio would be
> transmitted on each isochronous channel. If you wanted to invent your
> own protocol, you could of course do that also.
>

Absolutely 61886-6 supports it.

There is the concept of a 'Cluster Event', which is really a bunch of
samples or blocks or whatever, all happening at the same time. Channels
(audio or whatever) are called Sequences, like SEQ A, SEQ B, etc. Each
Channel then packs it's values into the data portion of the Iso packet and
it gets sent.

Jack works very well, as best I can see, with 61883-6, since the data is
generated on a known clock and every channel generates or accepts the same
amount of data.

61883-6 also understands audio, MIDI and IEC-60958 conformant (whatever that
is) data, so it really is set up to do what we want and need to do.

>
> Am I right that pro audio studios prefer 48KHz sampling? I used to
> think the 48 vs. 44.1 distinction was purely a marketing move, but now
> I understand that 48KHz makes it much easier to divide the samples
> into blocks. (in NTSC video, 48KHz is much better, since it turns out
> to equal 8008/5 samples per frame, vs. 147147/100 samples per frame
> with 44.1KHz audio... DV can provide perfectly-locked sync with 48KHz
> audio only)

It is easier (except for the PPM issue) to use 48KHz, but I would not say
that Pro Audio prefers 48KHz. ALLLLLLLL CDs are 44.1KHz entities, and that's
90-99% of the market. Even though the world advertises 96KHz capable, the
high end guys do the bulk of their audio work at 88KHz.

I do not understand the requirements for audio in DVD movies, but that could
certainly be resampled to 48KHz if that's what the MPEG stream is looking
for. I do not think that world is quite so picky about the quality of the
audio as the CD/stereo market is.


>
> Regards,
> Dan
>
>





