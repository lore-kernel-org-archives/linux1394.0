Subject: Re: FWmem device
From: Christophe Monniez <d-fence@swing.be>
Reply-To: d-fence@swing.be
In-Reply-To: <4367E55A.4050605@s5r6.in-berlin.de>
References: <1130793413.5990.3.camel@localhost.localdomain>
	 <43669CF8.6000000@s5r6.in-berlin.de>
	 <1130800377.6513.7.camel@localhost.localdomain>
	 <4367E55A.4050605@s5r6.in-berlin.de>
Message-Id: <1130888270.6745.4.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  1 15:38:42 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Le mardi 01 novembre 2005 =E0 22:59 +0100, Stefan Richter a =E9crit :
> Christophe Monniez wrote:
> > The idea is the get access to the whole memory of a remote computer
> > trough the firewire cable.
>=20
> This can of course be done with a simple userspace tool. OTOH a kernel=20
> driver with block device file as interface would be more comfortable=20
> since it could provide random access without having to fetch the whole=20
> memory first.

Yes. But I prefer as a kernel driver with a block device because it may
be used by others (for debugging purpose for example).

>=20
> > It's a OHCI specification I think.
>=20
> http://www.intel.com/technology/1394/download/ohci_11.pdf

Thanks for the link but I'm not a good enough programmer.
I'm searching someone who is able to do it, that's why I asked on this
list ... or a ton of help if I decide to do it myself.

--=20
Christophe Monniez <d-fence@swing.be>
www.d-fence.be




