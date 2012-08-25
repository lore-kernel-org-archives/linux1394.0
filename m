Message-ID: <50388914.5040008@gmail.com>
Date: Sat, 25 Aug 2012 10:13:08 +0200
From: cyril <cyril42e@gmail.com>
MIME-Version: 1.0
Subject: Re: Yet another firewire_ohci: Register access failure
References: <4FD8F9AE.6090602@gmail.com> <20120626215215.35977fec@stein>
	<4FEA32E9.9070700@gmail.com> <503832E4.9090908@gmail.com>
	<20120825094638.1eea120c@stein>
In-Reply-To: <20120825094638.1eea120c@stein>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig30AB2635F404800DD18FC7C1"
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig30AB2635F404800DD18FC7C1
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable


Cyril Roussillon
http://crteknologies.fr/

On 2012/08/25 09:46, Stefan Richter wrote:
> On Aug 25 cyril wrote:
>> Hi,
>> Just want to let you know that if I compile the firewire stack
>> (firewire_core, firewire_ohci and crc_itu...) in "hard" in the kernel
>> (not as loadable modules), then it works just fine... (still with kernel
>> 3.3.5)
> What about the sdhci-pci driver for the device "0b:00.1 SD Host
> controller"?  Did you leave this as a module, or did you link this
> statically too, or did you perhaps disable it?

I left it as a module :

# lsmod | grep sdhci
sdhci_pci               9015  0
sdhci                  21465  1 sdhci_pci
mmc_core               77706  2 mmc_block,sdhci

Actually all I did was :

# diff /boot/config /usr/src/linux/.config
1167,1168c1238,1239
< CONFIG_FIREWIRE=3Dm
< CONFIG_FIREWIRE_OHCI=3Dm
---
> CONFIG_FIREWIRE=3Dy
> CONFIG_FIREWIRE_OHCI=3Dy
3662c3734
< CONFIG_CRC_ITU_T=3Dm
---
> CONFIG_CRC_ITU_T=3Dy




--------------enig30AB2635F404800DD18FC7C1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlA4iSsACgkQwTEPIBStxrMaNwCfUyEwi76ieMgWTEj5rd8dxQgg
400An37ln7UlBa1t2Y4dss1XY0FoPm6r
=0ZWV
-----END PGP SIGNATURE-----

--------------enig30AB2635F404800DD18FC7C1--

