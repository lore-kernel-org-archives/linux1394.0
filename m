From: Francois Cartegnie <fcartegnie@nordnet.fr>
Subject: Re: Kernel lockup when plugging device after wire
References: <200502141137.37835.fcartegnie@nordnet.fr> <4210D71F.9060202@s5r6.in-berlin.de>
In-Reply-To: <4210D71F.9060202@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200502152112.56363.fcartegnie@nordnet.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 12:10:03 2005
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Le lundi 14 F=E9vrier 2005 17:51, Stefan Richter a =E9crit :
> Francois Cartegnie wrote:
> > I just plugged only the firewire wire, then I got error
> > messages :
> > Feb 13 11:40:43 xxx kernel: ohci1394_0: Unrecoverable
> > error!
> > Feb 13 11:40:43 xxx kernel: ohci1394_0: Async Req Tx
> > Context died: ctrl[ffffffff] cmdptr[ffffffff]
>
> [...]
>
> > Later, when plugging/switching on a device, the kernel
> > locked up.

> Or did the "unrecoverable error" in fact already appear when the
> ohci1394 driver was loaded, without attached cable? In this case, there
> is either a problem with the PCI subsystem (funky notebook mainboard?)
> or there is something very wrong with the 1394 drivers revision of your
> kernel.

Motherboard is based on nforce 420/415 which is known buggy and gives me=20
headhaches :(
But shall it crash kernel because of a faulty PCI bus ? Can't this error be=
=20
easily avoided, even if it's rare ?



