Message-Id: <20031213.003321.715669082.rene.rebe@gmx.net>
Subject: Re: ieee1394 / sbp2 problem accessing iBook in target disk mode
From: Rene Rebe <rene.rebe@gmx.net>
In-Reply-To: <200312122232.hBCMWgdq032418@hirsch.in-berlin.de>
References: <200312120112.02778.rene.rebe@gmx.net>
	<200312122232.hBCMWgdq032418@hirsch.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 12 15:34:08 2003
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

Hi,

On: Fri, 12 Dec 2003 23:34:49 +0100 (CET),
    Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> A while ago I could successfully mount an OSX partition of a
> TiBook in target disk mode. I do not remember which kernel I
> used then, maybe 2.4.19.

Could you retest with current code?

> > ieee1394: unsolicited response packet received - np
>=20
> Hm.

> > sbp2: $Rev: 1010 $ Ben Collins <bcollins@debian.org>
> > scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
> > blk: queue e5fb0014, I/O limit 4095Mb (mask 0xffffffff)
> > ieee1394: sbp2: Logged into SBP-2 device
> > ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
> > ieee1394: sbp2: Logged into SBP-2 device
> > ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
> > scsi singledevice 3 0 0 0
> > scsi singledevice 1 0 0 0
> >   Vendor: AAPL      Model: FireWire Target   Rev: 0000
> >   Type:   Direct-Access                      ANSI SCSI revision: 03
>=20
> Looks even better.

Yes - this looks ok.

> > blk: queue e5e0e214, I/O limit 4095Mb (mask 0xffffffff)
> > Attached scsi removable disk sda at scsi1, channel 0, id 0, lun 0
> > ieee1394: sbp2: aborting sbp2 command
> > 0x00 00 00 00 00 00=20
> > sda: Unit Not Ready, sense:
> > Current 00:00: sns =3D 70  2
> > ASC=3D3a ASCQ=3D 0
> > Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00 0=
x00=20
> > 0x3a 0x00 0x00 0x00 0x00 0x00=20
> > sda : READ CAPACITY failed.
>=20
> Bad.

Yes - communication errors on the SCSI transport layer.

> > sda : status =3D 1, message =3D 00, host =3D 0, driver =3D 08=20
> > Current sd00:00: sns =3D 70  2
> > ASC=3D3a ASCQ=3D 0
> > Raw sense data:0x70 0x00 0x02 0x00 0x00 0x00 0x00 0x0a 0x00 0x00 0x00 0=
x00=20
> > 0x3a 0x00 0x00 0x00 0x00 0x00=20
> > sda : block size assumed to be 512 bytes, disk size 1GB.=20=20
> >  /dev/scsi/host1/bus0/target0/lun0: I/O error: dev 08:00, sector 0
> >  I/O error: dev 08:00, sector 0
> >  unable to read partition table
>=20
> It looks the failure occures at a deeper level, but check your
> kernel config if you have Macintosh partition type support. This
> is an option in File Systems/ Partition type: CONFIG_MAC_PARTITION

This is not the problem - the problem is that the SCSI layer does not
receive correct data - somewhere it got lost in the sbp2 driver or the
firewire one.

Due to this "data corruption problem" I'm not even able to dump the
wohle disk with cat /dev/scsi/..../disc > /dev/null - this (should
have) nothing to do with partition support stuff. But yes my kernel
has this including hfsplus support ...

> Also try the serialize option of the sbp2 driver. I doubt that
> would actually help here but it is easy to try:
> modprobe -r sbp2; modprobe sbp2 sbp2_serialize_io=3D1

Ok - I'll give it a try tomorrow when I have a second iBook here,
again :-)

Sincerely yours,
  Ren=E9 Rebe
    - ROCK Linux stable release maintainer

--=20=20
Ren=E9 Rebe - Europe/Germany/Berlin
  rene@rocklinux.org rene@rocklinux-consulting.de
http://www.rocklinux.org http://www.rocklinux-consulting.de
http://gsmp.tfh-berlin.de/gsmp http://gsmp.tfh-berlin.de/rene




