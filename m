From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Minimize the latancy of DVTS
Message-ID: <NDBBLGIKBJENLAMOLFHGCEAOBIAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030221190743.A12123@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 16:30:03 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>, Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net


> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Maas
> Sent: Friday, February 21, 2003 4:08 PM
> To: Mathias Sundman
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: Minimize the latancy of DVTS
>
>
> Glad you are making progress!
>
> * Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> > Now, what bugs me is, that I don´t stay in the middle of my
> > buffer. Either it starts to overflow or underflow. The only
> > reason for this, as I can think of, would be that the frequency
> > of the two busses are not exacly the same.
>
> Hmm, this is interesting. Well, if the incoming transmission rate does
> not match the outgoing transmission rate, you will have to deconstruct
> the DV stream and re-packetize it yourself... Strip the empty packets
> out of the incoming stream. Keep a buffer of the raw DV packets (plus
> CIP headers), and trasmit them at the proper rate (inserting empty
> packets and adjusting the CIP headers as necessary).
>
> > I´m wondering what I can do to make the 2 busses as synchronised
> > as possible. I suppose that it´s the node that is cycle master
> > that is responsible for the frequency of the bus, right? So, can
> > I force my system to become cycle master?
>
> You can pass the "attempt_root=1" option to the ohci1394 driver; that
> may allow you to become cycle master... But I would hope that you can
> find a solution that doesn't require the Linux box to be cycl emaster.
>
> > Is there an oscilator/crystal on the ieee1394 PCI adapter that
> > is used to generate the 8 KHz clock, or does it use the PCI
> > bus as its source?
>
> I have no idea...
>

Hi,
   All of the commercially available 1394a Phys run from crystal-based
oscillator at 24.576MHz, which is divided by 3072 digitally to get you down
to exactly 8KHz. I say 'exactly' 8KHz, because this is ONLY true if the
crystal is EXACTLY 24.576 MHz, and they are not. The 1394 spec allows the
crystal to vary by 100 parts per million. (100ppm) This means that the two
cards are pretty much guaranteed to be running at very slightly different
frequencies, and is actually one major reason why 1394 packets cannot have
unlimited run length. If you want to work out that causes of this
mathematically, I'll be happy to help. I've done it before, but do not
remember the answer to how long you can expect the system to run before you
are likely to see a missing packet.

   I'm not saying this is the cause of the problems being discussed here,
but I think that it's easy for software folks to sometimes get a little bit
'absolute' about these 8KHz numbers, or 33.3MHz PCI numbers, and take them
for gospel. They aren't that accurate.

Cheers,
Mark





