Subject: Re: FWmem device
From: Christophe Monniez <d-fence@swing.be>
Reply-To: d-fence@swing.be
In-Reply-To: <43669CF8.6000000@s5r6.in-berlin.de>
References: <1130793413.5990.3.camel@localhost.localdomain>
	 <43669CF8.6000000@s5r6.in-berlin.de>
Message-Id: <1130800377.6513.7.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 31 16:13:29 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Le lundi 31 octobre 2005 =E0 23:38 +0100, Stefan Richter a =E9crit :
> Christophe Monniez wrote:
> > Is there any plan to have a FireWire memory device like in FreeBSD
> > (/dev/fwmem).
> >=20
> > While searching the net, I found an attempt from an IBM guy but it was
> > for an old kernel.
>=20
> What are the purpose and features of /dev/fwmem?
> Could it be implemented in userspace on top of libraw1394?

The idea is the get access to the whole memory of a remote computer
trough the firewire cable.

FreeBSD use that for debug puprose with gdb.

I tested that with a FreeBSD computer and I had access to the whole
memory of a remote linux.

It's a OHCI specification I think.


My idea is to use that for forensic purpose.

# dd if=3D/dev/fwmem0 of=3Dmemory.dd
... and you have a cool memory dump of a remote host without changing
abything on the computer.

Here are two links for more informations :

http://lufgi4.informatik.rwth-aachen.de/presentations-pdfs/2.pdf
http://kerneltrap.org/node/145


--=20
Christophe Monniez <d-fence@swing.be>
www.d-fence.be




