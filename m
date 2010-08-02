From: Arnold Krille <arnold@arnoldarts.de>
Subject: Re: Changes to the FireWire kernel drivers in Linux 2.6.35
Date: Mon, 2 Aug 2010 13:43:45 +0200
References: <4C569BDC.5040004@s5r6.in-berlin.de>
In-Reply-To: <4C569BDC.5040004@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart4994258.VpiiNbtkJW";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201008021343.51456.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--nextPart4994258.VpiiNbtkJW
Content-Type: Text/Plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Monday 02 August 2010 12:20:12 Stefan Richter wrote:
>   - One particular DICE based device, Saffire Pro24, does not play back
>     audio on top of firewire-core.  This is currently under
>     investigation.  Alas this issue prevents me from confirming whether
>     the pending multiple-devices-related fixes really fix device
>     aggregation for FFADO, since one of the two FFADO supported devices
>     in my possession happens to be a Saffire Pro24.

Actually I observed the same with the DICE-evaluationboard with evaluation=
=20
firmware (dice is the chipset the saffire pro24 is based upon). The streams=
=20
playback from the computer alright, its just not received (or not unmuted b=
y=20
the dice/saffire). I will try to do more debugging on that when I am back i=
n=20
germany and have time to spent. Could be that its some register thats not s=
et=20
(only with the new stack) or could be some flag in the stream the new stack=
=20
doesn't set. I will look at it (or at the patches stefan proposed by then:)

Have fun,

Arnold

--nextPart4994258.VpiiNbtkJW
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAkxWr3MACgkQuYLL1cDjHx1F7gCfbexP/mYebZ3ucsikrsnQNBf/
MfEAn0mj3jjsktwVZvHX0qXUZfXWDhgU
=vJur
-----END PGP SIGNATURE-----

--nextPart4994258.VpiiNbtkJW--



