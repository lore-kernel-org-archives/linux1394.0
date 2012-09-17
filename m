Message-ID: <505769C2.9050706@gmail.com>
Date: Mon, 17 Sep 2012 20:19:46 +0200
From: cyril <cyril42e@gmail.com>
MIME-Version: 1.0
Subject: Re: Yet another firewire_ohci: Register access failure
References: <4FD8F9AE.6090602@gmail.com> <20120626215215.35977fec@stein>
	<4FEA32E9.9070700@gmail.com> <503832E4.9090908@gmail.com>
	<20120825094638.1eea120c@stein> <50388914.5040008@gmail.com>
In-Reply-To: <50388914.5040008@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig95580A80CA40D5B2CDBCD520"
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig95580A80CA40D5B2CDBCD520
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable


On 2012/08/25 10:13, cyril wrote:
> On 2012/08/25 09:46, Stefan Richter wrote:
>> On Aug 25 cyril wrote:
>>> Hi,
>>> Just want to let you know that if I compile the firewire stack
>>> (firewire_core, firewire_ohci and crc_itu...) in "hard" in the kernel
>>> (not as loadable modules), then it works just fine... (still with kernel
>>> 3.3.5)
>> What about the sdhci-pci driver for the device "0b:00.1 SD Host
>> controller"?  Did you leave this as a module, or did you link this
>> statically too, or did you perhaps disable it?
> I left it as a module=20
Hi, I feel stupid but apparently the problem wasn't due to the computer
or the software, but to the firewire hub I'm using, which seems to be
broken.
There is no difference between compiling the firewire stack as a module
or not, it has everything to do with which hub I plug in.

I just made the two changes simultaneously. I know it is bad, but it was
not on purpose, it just happened that I had a different hub available to
test the changes in the kernel, and I never suspected the hub as it was
working before and I did nothing special with it...

Sorry for the wrong leads, but still if I plug the broken hub that
provokes the "register access failure" then I can't get the good hub to
work until I reboot (or probably reload the module).

Cyril



--------------enig95580A80CA40D5B2CDBCD520
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlBXacwACgkQwTEPIBStxrOwvQCdGGzfMlD6pdVsnkWTuABFP7Lj
7SUAn020rdbQIVHLR69PeTpqWm+SaZ+B
=d9Gc
-----END PGP SIGNATURE-----

--------------enig95580A80CA40D5B2CDBCD520--

