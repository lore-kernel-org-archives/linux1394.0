Subject: Re: FWmem device
From: Christophe Monniez <d-fence@swing.be>
Reply-To: d-fence@swing.be
In-Reply-To: <436BADE7.4070900@s5r6.in-berlin.de>
References: <1130793413.5990.3.camel@localhost.localdomain>
	 <43669CF8.6000000@s5r6.in-berlin.de>
	 <1130800377.6513.7.camel@localhost.localdomain>
	 <4367E55A.4050605@s5r6.in-berlin.de>
	 <1130888270.6745.4.camel@localhost.localdomain>
	 <436BADE7.4070900@s5r6.in-berlin.de>
Message-Id: <1131187377.5931.8.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  5 02:43:28 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de

Le vendredi 04 novembre 2005 =E0 19:52 +0100, Stefan Richter a =E9crit :
> Christophe Monniez wrote:
> > Le mardi 01 novembre 2005 =E0 22:59 +0100, Stefan Richter a =E9crit :
> >>http://www.intel.com/technology/1394/download/ohci_11.pdf
> >=20
> > Thanks for the link but I'm not a good enough programmer.
> > I'm searching someone who is able to do it, that's why I asked on this
> > list ... or a ton of help if I decide to do it myself.
>=20
> BTW, I referred to the OHCI spec just because it shows how the link chip=
=20
> at the remote node (the one you want to peek into) has to be set up so=20
> that there is no software required on the remote node during the actual=20
> peeking and poking. The software on the local node, be it a kernel=20
> driver or a libraw1394 client, would work with any kind of local link chi=
p.
>=20
So, it should work with any operating system on the remote node ?
That's what I understound at my first reading of "all your memory are
belong to us". But I tried against a linux and after that against a
WinXP. It worked for Linux and not for WinXP.
So it seems that the remote OS have some role to play ?!

> If implemented as a kernel driver, it would simply send requests and=20
> receive responses through the ieee1394 base driver. Implementing the=20
> block device interface would be the much harder part. "Linux Device=20
> Drivers" 3rd ed. has a chapter on block drivers.

I'm going to print and read that
(http://lwn.net/images/pdf/LDD3/ch16.pdf)
but as I said before, I think that I'm not a good low level programmer
and need some help.

I think that if I have to do ti by myself, I will try a libraw1394
standalone software first.

Anyway, thankx for your help and your lights


--=20
Christophe Monniez <d-fence@swing.be>
www.d-fence.be




