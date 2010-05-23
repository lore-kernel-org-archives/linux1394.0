From: Arnold Krille <arnold@arnoldarts.de>
Subject: ffado + juju + several audio interfaces
Date: Sun, 23 May 2010 22:48:50 +0200
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3106749.tP1O4xq4CL";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201005232248.56830.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ffado-devel@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

--nextPart3106749.tP1O4xq4CL
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi all,

I don't remember where the "current" discussions take place. Her are some=20
findings from me using:
 - libraw1394 2.0.5 (compiled myself)
 - kernel 2.6.34 (stock from kernel.org, compiled myself)
 - ffado svn trunk

With just one device connected its relatively stable, no more xruns I=20
encountered with 2.6.32. But it crashes sooner or later. The bigger the=20
latency, the later it crashes.

With several devices connected, it seems to only find the last device on th=
e=20
bus. That is PC->firepod->saffire, it only sees the saffire. And it crashes=
 rather=20
soon because something is not working right. With the old stack, ffado woul=
d=20
see both devices and run them as one.
This seems to me like a kernel or libraw1394 bug.

I don't think this should stop the "make juju default", but before that isn=
't=20
working, it should stop/delay the "purge the old stack from the kernel".
After all the easiness of running several devices as one in firewire is a g=
reat=20
advantage over doing the same in alsa:-)


On my laptop I am sad to announce that the Ricoh R5C552 isn't working anymo=
re.=20
Neither new nor old stack. It stopped working sometime between summer 2008 =
and=20
winter 2009/2010. And I am to busy to step through kernel versions.
With 2.6.34 it seems to have some problems reading config-rom entries on de=
vice=20
0 (which I believe is the controller itself) (*) and then changes something=
 in=20
the hardware so that unloading the driver doesn't help, only a restart.

One (or several) pcmcia cards are ordered via ebay and my local dealer, let=
s=20
see which one is working so I have a working setup for our science night in=
=20
july. (Want to show convolution and impulse-responses there...)

Have fun,

Arnold


(*) Here is what dmesg tells me at that moment:
[ 2051.710063] firewire_ohci: failed to set phy reg bits.
[ 2051.730118] firewire_ohci: failed to set phy reg bits.

--nextPart3106749.tP1O4xq4CL
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAkv5lLUACgkQuYLL1cDjHx1lxACeJwUKnJHifUo8kJ7cpbQ4t59B
6kcAn1JmBwrvRw81Sd9slI+lqLUFVR8c
=bAUI
-----END PGP SIGNATURE-----

--nextPart3106749.tP1O4xq4CL--



