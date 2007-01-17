Message-ID: <45AE64AE.3030503@s5r6.in-berlin.de>
Date: Wed, 17 Jan 2007 19:02:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: consistent usage of node_id
References: <tkrat.b6a8c504a55bf75a@s5r6.in-berlin.de>
	<59ad55d30701170911q62fd72b8qe506841284374155@mail.gmail.com>
In-Reply-To: <59ad55d30701170911q62fd72b8qe506841284374155@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> it's one of those fixes where it's easy to miss a spot or
> mis-read the code, because it's implicit what the code expects.

I made it so that wherever a variable "node_id" is read, a node ID is
expected. And wherever a variable "node_id" is stored, a node ID it is.
(Or at least I hope I did so. It's not overly complicated; just look at
every single occurrence of node_id...)

> I was considering introducing a __bitwise typedef for fw_node_id_t
> and fw_phy_id_t, but it feels a bit to pedantic and would be a lot
> more useful if gcc proper could catch it instead of sparse.

I don't think that's necessary. Correct variable names should suffice,
at least for readers who know the terms. The good thing is, most of the
functions do/ can/ should work with node IDs, not with physical IDs or
bus IDs, so node IDs can be the only one of these three that is ever
passed around between functions.

>> This contains also a fix of a lock-up in the failure path of
>> ohci_enable_phys_dma().
>=20
> Oh, oops, that's really stupid.  This probably deserves it's own patch
> though.

Yes, I should have split this up. I'll probably resend on Friday.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D---=3D
http://arcgraph.de/sr/



