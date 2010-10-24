Message-ID: <4CC4506C.6090200@witherden.org>
Date: Sun, 24 Oct 2010 16:27:40 +0100
From: Freddie Witherden <freddie@witherden.org>
MIME-Version: 1.0
Subject: Re: Changes to the FireWire kernel drivers in Linux 2.6.36
References: <4CC4312B.3040306@s5r6.in-berlin.de>
In-Reply-To: <4CC4312B.3040306@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigCB2654AD196E3845D26849CD"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCB2654AD196E3845D26849CD
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi,

On 24/10/2010 14:14, Stefan Richter wrote:
>   - FW_CDEV_VERSION, defined in <linux/firewire-cdev.h>, is no longer bei=
ng
>     updated.  Old libraw1394 code misused this constant.  If your code ne=
eds
>     to handle different firewire-cdev.h file versions, have a look at
>     current libraw1394 code how it can be done.  Basically, check for
>     particular defined ioctls and event types.

In my library I wish to leverage some of the features in the 2.6.36
kernel.  However, I also need to ensure that:

 - my library compiles under all recent kernels, including pre-2.6.36;
 - that builds of my library are backwards compatible, so that if
compiled against the 2.6.36 headers that it will also function (with
some degree of reduced functionality) on pre-2.6.36 kernels.

Looking at the documentation and the changes to libraw1394 would it be
right to say that the .version field of GET_INFO is changed by the
ioctl?  Although there is no mention of it in the header file in
libraw1394 there is:

  handle->abi_version =3D get_info.version

I was hoping to be able to write something along the lines of:

#ifdef FW_CDEV_API_VERSION_4
    if (get_info.version >=3D FW_CDEV_API_VERSION_4)
    {
        // Do some funky stuff here
    }
#endif

Am I right in thinking that numerical constants (as currently described
in the header file) will continue to be introduced (except that
FW_CDEV_VERSION will not be updated to the newest such constant)?

Polemically yours, Freddie.

P.S. Is there still a need for libraw1394?  Support for BSD and/or OS X
never appeared and the API is something of a nuisance --- based around
the strange concept of 'ports' as opposed to 'devices'.


--------------enigCB2654AD196E3845D26849CD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0.14 (Darwin)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkzEUHAACgkQ/J9EM/uoqVeiSACff8rbDWPeiFWqB0hmTVGv6icG
LXkAmgLgY08fp5/5r4oMETRXTQzOR9Fk
=pCVb
-----END PGP SIGNATURE-----

--------------enigCB2654AD196E3845D26849CD--



