From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: isochronous bandwith
Message-ID: <NDBBLGIKBJENLAMOLFHGGEJJBPAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030502163438.A14367@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 13:57:23 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

>
> * Mark Knecht (mknecht@controlnet.com) wrote:
> >    Very interesting info. I'll go do a bit of research. I do not believe
> > that our OHCI design works this way, but I shall poke about...
>
> Cool. My experience is limited to OHCI chips by VIA and TI, which both
> behave similarly.
>
> Just to clarify, I think the my OHCI cards limit the *total size* of
> all packets to be transmitted on one cycle. So if the limit at S100
> and 2 channels is 1400 bytes, then you could send two 700-byte
> packets, or one 1000-byte packet and one 400-byte packet, etc... I
> have not experimented with unequal packet sizes very much, but this
> appears to be the case.
>

Dan,
   I think that your understanding is correct. To ensure that all the
packets that need to be transmitted CAN be transmitted, most OHCI
controllers require that the data be buffered in the controller on the cycle
BEFORE it is to be transmitted. That way, when the cycle begins, the data is
all inside, no PCI bus transactions need occur, and the data goes out
uninterrupted.

   Your numbers and experience above confirm that. It's just a FIFO of a
certain depth.

   It was my vague recollection though that a number of OHCI controllers
have a larger FIFO which can be subdivided into pieces for different
functions. Iso Transmit, Async Transmit & Global Receive are the three main
functions I remember. Some OHCI controllers (I'm looking in a TI spec now
but not finding it) allow you to break this large FIFO up into pieces that
make sense for the way you want to operate. If this is not just
hallucinations on my part, then an Iso transmit FIFO of 6.5K bytes would
serve up the sort of stream needed to get around the limitation you've seen.

   I am not sure if this feature is supported on all OHCI controllers, but I
have seen it on one spec from Via, and I believe from others.

Mark





