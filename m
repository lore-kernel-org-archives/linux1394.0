Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>
	<4416B19F.7040601@s5r6.in-berlin.de>
	<m3irqhxjw1.fsf@localhost.localdomain>
	<4416E069.9000702@s5r6.in-berlin.de>
	<m3d5goy7yw.fsf@localhost.localdomain>
	<44175A18.3040008@s5r6.in-berlin.de>
	<20060315084446.GB4128@pirates.ivistar.de>
	<4417DDE2.3040204@s5r6.in-berlin.de>
From: Mathieu Chouquet-Stringer <ml2news@free.fr>
In-Reply-To: <4417DDE2.3040204@s5r6.in-berlin.de>
Message-ID: <m3zmjsvxk7.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 15 02:00:03 2006
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andreas Micklei <andreas.micklei@ivistar.de>, linux1394-devel@lists.sourceforge.net, bcollins@debian.org

stefanr@s5r6.in-berlin.de (Stefan Richter) writes:
> When the sd driver (for SCSI HDDs) starts up, it reads the disk size by
> the READ_CAPACITY command. Some devices have an off-by-one bug, they
> report one sector too many. It seems all USB iPods do this, and
> obviously Mathieu's USB+FireWire iPod does this also when connected via
> FireWire.

Note that almost all disk based ipods are USB+FireWire.
=20
> I actually don't know what happens if a preformatted iPod is used with a
> wrong sector count in sd_mod.

Well if you have EFI partition compiled in (and because EFI partitions are
located at the end of the disk), you'll kill it by trying to read
unreachable sectors.

Folks at ipodlinux have been talking great lengths about it:
http://ipodlinux.org/Mounting_on_Linux#Troubleshooting
=20
> From what I remember of past reports from iPod users and from what can
> be seen in the compatibility data base at www.linux1394.org, this has
> never been a problem before. Maybe it's because
>  - previous iPods don't have this bug

It comes and it goes. At least now (with my patch) the USB and FireWire
agrees:

USB:
usbcore: registered new driver usb-storage
USB Mass Storage support registered.
usb-storage: device found at 4
usb-storage: waiting for device to settle before scanning
  Vendor: Apple     Model: iPod              Rev: 1.62
  Type:   Direct-Access                      ANSI SCSI revision: 00
SCSI device sda: 117210239 512-byte hdwr sectors (60012 MB)
sda: Mode Sense: 64 00 00 08

FireWire:
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [1024]
  Vendor: Apple     Model: iPod              Rev: 1.62
  Type:   Direct-Access-RBC                  ANSI SCSI revision: 00
sda: Spinning up disk.......ready
SCSI device sda: 117210239 512-byte hdwr sectors (60012 MB)
sda: Write Protect is off
sda: Mode Sense: 00 08 00 00


>  - older kernels determined the disk size differently
> or
>  - nobody tried to use affected iPods in a way which would lead to read
>    or write commands to the very last sector.

See the EFI stuff above.

> (Mathieu, please post the firmware_revision of your iPod too.)

ieee1394: sbp2: Workarounds enabled for node 0-00:1023: 0x8, firmware_revis=
ion =3D 0xa2700
--=20
Mathieu Chouquet-Stringer                     mchouque@optonline.net
    "Le disparu, si l'on v=E9n=E8re sa m=E9moire, est plus pr=E9sent et
                 plus puissant que le vivant".
           -- Antoine de Saint-Exup=E9ry, Citadelle --



