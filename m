From: Georg Nikodym <georgn@rogers.com>
Subject: Re: sbp2 device management(?) messed up in trunk
Message-Id: <20040127135027.12549f40.georgn@rogers.com>
In-Reply-To: <20040127000108.GI532@phunnypharm.org>
References: <200401262311.i0QNBWJP031287@einhorn.in-berlin.de>
	<20040127000108.GI532@phunnypharm.org>
Mime-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg="pgp-sha1";
 boundary="Signature=_Tue__27_Jan_2004_13_50_27_-0500_NpJlj.Da47l5Xub7"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 27 11:22:28 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

--Signature=_Tue__27_Jan_2004_13_50_27_-0500_NpJlj.Da47l5Xub7
Content-Type: multipart/mixed;
 boundary="Multipart=_Tue__27_Jan_2004_13_50_27_-0500_gMl4wmgUhZg2fRqx"

--Multipart=_Tue__27_Jan_2004_13_50_27_-0500_gMl4wmgUhZg2fRqx
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Mon, 26 Jan 2004 19:01:08 -0500
Ben Collins <bcollins@debian.org> wrote:

> On Tue, Jan 27, 2004 at 12:14:03AM +0100, Stefan Richter wrote:
> > This is kernel 2.6.1 (a mandrake contrib kernel because I'm too
> > lazy to patch the one 3rd party filesystem I like to have by
> > myself) and the ieee1394 trunk 1108:
> 
> This has been fixed for some time. Try 2.6.2-rc2.

Ok, I've bitten and I'm not convinced.  The important parts of my dmesg:

...
VFS: Mounted root (ext3 filesystem) readonly.
Freeing unused kernel memory: 152k freed
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: IC35L120  Model: AVVA07-0          Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 241254720 512-byte hdwr sectors (123522 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda: sda1 sda2
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 0
ieee1394: sbp2: Error reconnecting to SBP-2 device - reconnect failed
ieee1394: sbp2: Error logging into SBP-2 device - login failed
ieee1394: sbp2: sbp2_reconnect_device failed!
Adding 1269124k swap on /dev/hda2.  Priority:-1 extents:1
EXT3 FS on hda1, internal journal
e100: eth0 NIC Link is Up 100 Mbps Full duplex

After logging in, I yank the cable and reconnect it and:

ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[0001d2000003a4ec]
ohci1394: fw-host0: SelfID received, but NodeID invalid (probably new bus reset occurred): 0000FFC0
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0001d2000003a4ec]
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: IC35L120  Model: AVVA07-0          Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 241254720 512-byte hdwr sectors (123522 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda: sda1 sda2
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 0


I can now mount the filesystems on this disk.  My config is attached but
the executive summary is Dell laptop (I8000) with most everything
compiled in (no modules).

Booting 2.6.0-test10 works as expected.

-g

--Multipart=_Tue__27_Jan_2004_13_50_27_-0500_gMl4wmgUhZg2fRqx
Content-Type: application/octet-stream;
 name="config.gz"
Content-Disposition: attachment;
 filename="config.gz"
Content-Transfer-Encoding: base64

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

--Multipart=_Tue__27_Jan_2004_13_50_27_-0500_gMl4wmgUhZg2fRqx--

--Signature=_Tue__27_Jan_2004_13_50_27_-0500_NpJlj.Da47l5Xub7
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQFAFrL2oJNnikTddkMRArW4AKCvBILV1btYHrlb7mIwp4fBKUUuZQCfZ4uS
TR4eSXxmm4iVK1YaiSNiag8=
=wzTG
-----END PGP SIGNATURE-----

--Signature=_Tue__27_Jan_2004_13_50_27_-0500_NpJlj.Da47l5Xub7--



