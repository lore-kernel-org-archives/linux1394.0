Subject: Re: Dual Host Adapters - No Go
From: Keith Baker <syzygy@pubnix.org>
In-Reply-To: <20040402192211.GI13168@phunnypharm.org>
References: <1080927709.6534.1.camel@mosor.internal.metacarta.com> 
	<20040402192211.GI13168@phunnypharm.org>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature";
	boundary="=-6u60Y1ThM3OMsInPuHt5"
Message-Id: <1081266234.11493.37.camel@mosor.internal.metacarta.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  6 08:44:13 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Keith Baker <syzygy@emdub.pubnix.org>, linux1394-devel@lists.sourceforge.net

--=-6u60Y1ThM3OMsInPuHt5
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the help...  I think you were in fact right...  it was some
sort of PCI problem.  I rebooted into windows after I had this problem
(on a totally separate issue - playing FarCry).  I noticed that windows
did see the controller and drives on it.  I rebooted into linux and
poof!  it was there.  I'm guessing something in the PCI enumeration
stuff wasn't quite working out (odd that it was in lspci, but not being
passed to ohci1394)  But I figure something like a reset of config data
would probably been just as good as a windows boot.

On Fri, 2004-04-02 at 14:22, Ben Collins wrote:
> On Fri, Apr 02, 2004 at 12:41:47PM -0500, Keith Baker wrote:
> > I was the guy having problems with an OHCI controller on a DEC Alpha.  I
> > wanted to figure out if it was the card or the alpha/card combo.  I have
> > used the device (sbp2 dual disk controller) quite happily on the OHCI=20
> > controller of my Sound Blaster Audigy.  I moved the second (TI based=20
> > belkin) controller card to the same system as my Audigy, I expected to=
=20
> > just find two busses instead of one.  The second (TI OHCI) card doesn't=
=20
> > even seem to do a thing (it is in LSPCI, but not even listed as a host=
=20
> > in /proc/bus/iee1394/devices.  I just see the Sound Blaster OHCI.  I=20
> > searched for anything about dual host adapters not working and only=20
> > found references to multiple host adapters on one card which were=20
> > supported.  I'm going to try enabling debugging in my kernel...  but I=
=20
> > wanted to see if anyone had any ideas.
> > ---------------------------------------------
> > I'm running 2.4.24 with ohci1394
> > ---------------------------------------------
> > dmesg:
> > ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
> > ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=3D[5]  MMIO=3D[febfe800-febfefff] =
 Max=20
> > Packet=3D[2048]
> > ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00023c00210558df]
>=20
>=20
> Try adding some debug to the ohci_initialize stuff to see if it is even
> getting called. If it isn't, then it's a PCI problem, not an OHCI-1394
> one (since PCI is responsible for calling back the to PCI drivers when a
> device matches).
>=20
> --=20
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/
>=20
>=20
> -------------------------------------------------------
> This SF.Net email is sponsored by: IBM Linux Tutorials
> Free Linux tutorial presented by Daniel Robbins, President and CEO of
> GenToo technologies. Learn everything from fundamentals to system
> administration.http://ads.osdn.com/?ad_id=3D1470&alloc_id=3D3638&op=3Dcli=
ck
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20


--=-6u60Y1ThM3OMsInPuHt5
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBActA5kJnVlQGQVwsRAh0CAKDgLLqnSI1vCNgr5u4tpezGnsOyiQCguDtQ
Ala2aHYjWXv+zexnXKRzsIw=
=xh1F
-----END PGP SIGNATURE-----

--=-6u60Y1ThM3OMsInPuHt5--




