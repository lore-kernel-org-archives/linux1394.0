MIME-Version: 1.0
Sender: hoegsberg@gmail.com
In-Reply-To: <200908031242.n73CgogR019659@mercury.physics.adelaide.edu.au>
References: <1300307403.3597801249299321570.JavaMail.root@zimbra1-e1.priv.proxad.net>
	<200908031242.n73CgogR019659@mercury.physics.adelaide.edu.au>
Date: Mon, 3 Aug 2009 17:35:27 -0400
Message-ID: <59ad55d30908031435j49ca8ca8iff2796bb5f1f4c6a@mail.gmail.com>
Subject: Re: nosy with PCILynx (not v2)
From: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

On Mon, Aug 3, 2009 at 8:42 AM, Jonathan
Woithe<jwoithe@localhost> wrote:
...
> So, even with the PCILynx board unpowered things are still not working
> correctly? =C2=A0That doesn't seem right to me. =C2=A0To summarise my und=
erstanding of
> the audiodev - PCILynx - OHCI bus:
>
> =C2=A0- behaviour is the same when the PCILynx is not powered, is powered=
 without
> =C2=A0 the nosy kernel module loaded and when powered with the nosy kernel
> =C2=A0 module loaded.
>
> =C2=A0- things then change (for the worse) when nosy-dump is started.
>
> From my experience something just doesn't seem right here. =C2=A0That's n=
ot the
> behaviour I would normally expect. =C2=A0I think it's well worth trying t=
hings
> with two short, identical cables as Stefan suggested. =C2=A0If that doesn=
't work
> I would start to ponder whether there was a hardware issue on the PCILynx
> card.

Hey guys,

The pcilynx card should always look like a phy with no link layer
(that is, like a hub) to the other nodes on the bus, whether the
driver is loaded or not and whether nosy-dump runs or not.  That means
that it shouldn't affect any other nodes on the bus and the details of
how the nodes are connected shouldn't matter either.

Of course, that's the theory.  In practice there's a lot that can go
wrong.  Faulty cables are more common than you'd think.  In this case
I have a hunch that the audio device isn't written to support more
than itself and a PC on the bus.  A lot of early firewire devices have
really simple firmware that isn't written to handle "complicated" bus
topologies.  Or it could be the windows software to discover the
device gets confused. One thing to try out is to put a regular hub
between the PC and the soundcard and see if that breaks it too.  If
that's the case, my bet is that the soundcard can't handle setups with
more than two nodes.  Or you could try connecting both your camcorder
and the soundcard and see if windows detects the soundcard in that
case.

I've always only used pcilynx2 cards but I've not heard of problems
with pcilynx (however, I'm not sure I've ever heard from people using
nosy with a pcilynx card...).

cheers,
Kristian



