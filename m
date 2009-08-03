Date: Mon, 3 Aug 2009 13:35:21 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1300307403.3597801249299321570.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <1965302919.3597111249299034297.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hi Jonathan,=20

----- "Jonathan Woithe" <jwoithe@localhost> a =C3=A9crit :=20

> Sorry, I'm a bit confused here. From what I understand from the previous=
=20
> comments, situations (1) and (2) did in fact work (in that the software=20
> running the OHCI was able to see the audio device) while (3) did not. But=
=20
> now you're saying that all 3 have the same behaviour. I don't have time t=
o=20
> look at the outputs in detail yet - I might get to that this evening.=20
> Perhaps that provides the clarification that I'm missing.=20
Sorry, I wasn't clear enough. (1) and (2) _are not_ really working (the sam=
e as with nosy module), but 2 nodes are detected (which are PCILynx and Aud=
io device) even PCILynx is unpowered (unplugged from PCI) or powered but wi=
thout module loaded. So there is indeed kind of dry joints which makes ieee=
1394 discovering right the whole bus. Also, running nosy module without nos=
y-dump gives the same output.
If I well understand the nosy logs (given in (3)), a line like:
337158  dest=3D0xffc1, tl=3D0x3d, read_quadlet_request, src=3D0xffc2, offs=
=3D0xfffff0000400, no ack
means that audio device (0XFFC1) doesn't even ack at the read request of OH=
CI board (0XFFC2)

> One other thing - when you talk about OHCI "on the same host" what do you=
=20
> mean? Do you have the OHCI and PCILynx fitted to the same physical PC? I=
=20
> don't know how that might go - it's not something I've tried.
Yes, that is on the same physical PC when I use linux tools, because the ot=
her OHCI (PCMCIA) adapter is on a Windows only PC :(

> > If I do a test like Audio -- OHCI -- PCILynx, I get a merge of (4) and =
(3)=20
>=20
> I don't know what this means but I suspect the debug messages might shed=
=20
> more light on this.
I mean, it discovers the audio device and the PCILynx board and it succeeds=
 reading audio device ROM (but not for PCILynx, which is globally the same =
as (1), (2) or (3) )
>=20
> > Hope that helps somewhat. Since I'm more a IEEE1394 "user" than develop=
er,=20
> > perhaps, I could move to a ffado subject as suggested?=20
>=20
> Since we've gone so far here I'm happy to keep things here unless Stefan=
=20
> would prefer it be moved to keep noise down on the ieee1394 list.
Ok, I'll also try to retrieve detail logs about SPLIT_TIMEOUT issue if I ha=
ve it again (the problem didn't appear yesterday evening running libraw1394=
-2.0.4).
I have also contacted someone who has approached a PCILynx and the same aud=
io device in order to know if he has got troubles with nosy.
http://sourceforge.net/mailarchive/message.php?msg_id=3D200607031501.49185.=
christian.gmeiner%40students.fhv.at

Regards,
Olivier



