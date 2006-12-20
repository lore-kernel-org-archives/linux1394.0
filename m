Message-ID: <4589BD7E.8040400@s5r6.in-berlin.de>
Date: Wed, 20 Dec 2006 23:47:26 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/4] Add SBP-2 protocol driver for storage devices.
References: <20061220005840.GF11746@devserv.devel.redhat.com>
In-Reply-To: <20061220005840.GF11746@devserv.devel.redhat.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

(cutting off lkml)

Kristian H=F8gsberg wrote:
> +	/* FIXME: Yeah, ok this isn't elegant, we hardwire exclusive
> +	 * login and 1 second reconnect time.  The reconnect setting
> +	 * is probably fine, but the exclusive login should be an
> +	 * option. */

Yes, non-exclusive login is a major selling point of Linux' SBP-2
initiator. :-)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- =3D-=3D--
http://arcgraph.de/sr/



