Subject: Running badblocks(8) on a firewire hdd
Message-ID: <20031018004526.GA4333@cpp.xsdg.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="HcAYCG3uE/tztfnV"
Content-Disposition: inline
From: xsdg <xsdg@freenode.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 17 17:48:22 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: xsdg@freenode.org

--HcAYCG3uE/tztfnV
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi all.  I have a firewire hdd which has some bad blocks.  Trying to run
badblocks(8) directly is very frustrating, because each time it encounters
blocks which are bad, sbp2 does something akin to the following:

Oct 18 00:09:43 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:09:43 cpp kernel: 0x28 00 00 aa 77 80 00 00 20 00=20
Oct 18 00:10:52 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:10:52 cpp kernel: 0x28 00 00 aa 43 b8 00 00 18 00=20
Oct 18 00:19:50 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:19:50 cpp kernel: 0x28 00 00 aa 46 c0 00 00 20 00=20
Oct 18 00:21:48 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:21:48 cpp kernel: 0x28 00 00 a9 d3 e0 00 00 20 00=20
Oct 18 00:22:43 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:22:43 cpp kernel: 0x28 00 00 b8 01 c0 00 00 20 00=20
Oct 18 00:24:10 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:24:10 cpp kernel: 0x28 00 00 da ea a0 00 00 80 00=20
Oct 18 00:24:20 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:24:20 cpp kernel: 0x00 00 00 00 00 00=20
Oct 18 00:24:20 cpp kernel: ieee1394: sbp2: reset requested
Oct 18 00:24:20 cpp kernel: ieee1394: sbp2: Generating sbp2 fetch agent res=
et
Oct 18 00:24:30 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:24:30 cpp kernel: 0x00 00 00 00 00 00=20
Oct 18 00:24:30 cpp kernel: ieee1394: sbp2: reset requested
Oct 18 00:24:30 cpp kernel: ieee1394: sbp2: Generating sbp2 fetch agent res=
et
Oct 18 00:24:50 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:24:50 cpp kernel: 0x00 00 00 00 00 00=20
Oct 18 00:24:50 cpp kernel: ieee1394: sbp2: reset requested
Oct 18 00:24:50 cpp kernel: ieee1394: sbp2: Generating sbp2 fetch agent res=
et
Oct 18 00:25:10 cpp kernel: ieee1394: sbp2: aborting sbp2 command
Oct 18 00:25:10 cpp kernel: 0x00 00 00 00 00 00=20
Oct 18 00:25:10 cpp kernel: scsi: Device offlined - not ready after error r=
ecovery: host 5 channel 0 id 0 lun 0
Oct 18 00:25:10 cpp kernel: SCSI error : <5 0 0 0> return code =3D 0x6050000
Oct 18 00:25:10 cpp kernel: end_request: I/O error, dev sda, sector 14346912

After this occurs, I have to either unplug and replug the drive, or rmmod a=
nd
modprobe sbp2 (in addition to doing ^C on badblocks while it's in the D wait
state so that it doesn't detect all subsequent blocks as being bad).  Is th=
ere
any way to make this process less painful than it already is? TIA.

--=20
| In the beginning, there was nothing. and God      |
|   said, 'Let there be Light.' And there was still |
|   nothing. But, you could see it.                 |
) http://www.cuodan.net/~xsdg/    xsdg@freenode.org (


--HcAYCG3uE/tztfnV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQE/kI0mLa8oArNOsUERAiIhAJ43jyItflA1xb9Ju0J22k8AQroUbQCeNfvf
OrrqMmghWPS1Kc2+Y2X9ZK4=
=aDTe
-----END PGP SIGNATURE-----

--HcAYCG3uE/tztfnV--



