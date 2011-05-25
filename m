Date: Thu, 26 May 2011 01:17:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Pinnacle FireWire
Message-ID: <20110526011735.71860b4e@stein>
In-Reply-To: <4DDD8249.4030508@broadpark.no>
References: <4DDBF8B4.8010807@broadpark.no> <20110525003352.062fd7b8@stein>
	<4DDD8249.4030508@broadpark.no>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: =?UTF-8?B?QmrDuHJu?= Forbord <bforbord@broadpark.no>
Cc: linux1394-devel@lists.sf.net

On May 26 Bj=C3=B8rn Forbord wrote:
> Seems that I managed to block the firewire device (file=20
> "blakclist-firewire", or something similar).  I am not shure, do not use=
=20
> firewire much, but I think it worked in ubuntu 9.04.  The Pinnacle card=20
> (Analog video capture card) does not work under linux, but as I said, I=20
> think the firewire ports worked.
>=20
> I was able to block the device, so this is not a big problem for me.  I=20
> will have to continue using the capture card under XP.
>=20
> Thanks for he prompt help, best regards from Norway

Maybe this chip sets the "Register access failure" flag mistakenly.  Or
there was really a register access failure but without practical harmful
impact.

The older ohci1394 driver (used instead of firewire-ohci in previous
distributions) did not enable "Register access failure" interrupts, hence
would not have noticed either way.

This interrupt event flag is one of the new features that was added in the
OHCI 1.1 specification relative to OHCI 1.0.  Could you search
your /var/log for firewire_ohci's initialization message?  I don't know
how the system log files are organized on Ubuntu, but maybe like this:

# cat /var/log/messages-*.gz | gunzip | grep "firewire_ohci: Added"

This kernel message says whether the card claims OHCI v1.0 or OHCI v1.10
support.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D -=3D-=3D =3D=3D-=3D-
http://arcgraph.de/sr/

