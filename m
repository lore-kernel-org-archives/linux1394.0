Subject: RE: Minimize the latancy of DVTS
Message-ID: <OF22EAE03D.3943990E-ONC1256CD5.000302B1@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 16:57:16 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Dan Maas <dmaas@maasdigital.com>, linux1394-devel@lists.sourceforge.net

> > > Is there an oscilator/crystal on the ieee1394 PCI adapter that
> > > is used to generate the 8 KHz clock, or does it use the PCI
> > > bus as its source?
> >
> > I have no idea...
>
>   All of the commercially available 1394a Phys run from crystal-based
> oscillator at 24.576MHz, which is divided by 3072 digitally to get you
down
> to exactly 8KHz. I say 'exactly' 8KHz, because this is ONLY true if the
> crystal is EXACTLY 24.576 MHz, and they are not. The 1394 spec allows the
> crystal to vary by 100 parts per million. (100ppm) This means that the
two
> cards are pretty much guaranteed to be running at very slightly different
> frequencies, and is actually one major reason why 1394 packets cannot
have
> unlimited run length. If you want to work out that causes of this
> mathematically, I'll be happy to help. I've done it before, but do not
> remember the answer to how long you can expect the system to run before
you
> are likely to see a missing packet.

Thanks for your comment.

I think this is the cause of the problem I=B4m seeing. Do you know if
diffrent manufactures use more or less exact crystals? Now I=B4m using
the cheapest IEEE1394 adapter I could find. Do you think a "better"
card would use a more exact crystal?

/Mathias





