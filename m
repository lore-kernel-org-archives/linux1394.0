Message-ID: <4B4E4FD7.9060403@s5r6.in-berlin.de>
Date: Wed, 13 Jan 2010 23:57:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.32.2, kernel panic in: fwnet_write_complete
References: <574312453.20100114002526@gmail.com>
	<4B4E4D73.5060100@s5r6.in-berlin.de>
In-Reply-To: <4B4E4D73.5060100@s5r6.in-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?0JjQu9GM0Y8g0JHQsNGB0LjQvQ==?= <basinilya@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> The first possible race condition that comes to my mind is this one:
>=20
> 1. fwnet_send_packet submits the outgoing request with fw_send_request.
> 2. The OHCI AT-req interrupt and tasklet fire before fwnet_send_packet
>    proceeds to list_add_tail.
> 3. fwnet_write_complete/ fwnet_transmit_packet_done calls list_del,
>    but the ptask->pt_link list head still points to nowhere sensible.
>    Crash in list_del.
[...]
> =D0=98=D0=BB=D1=8C=D1=8F, are you familiar with kernel builds from source=
?  If yes, what if
> you add
>=20
> 	INIT_LIST_HEAD(&ptask->pt_link);
>=20
> in fwnet_tx above its call to fwnet_send_packet?

PS:  Alas, the outcome of this could be that the crash is merely shifted
from fwnet_write_complete over to fwnet_send_packet.  fwnet_send_packet
may then access a ptask which was already kmemcache_free'd.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D -=3D=3D-=3D
http://arcgraph.de/sr/



