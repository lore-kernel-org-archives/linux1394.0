From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: [libiec61883] amdtp receive using the rawiso API
Message-Id: <20041207113832.6e4ec197.hvilleneuve@cvds.com>
In-Reply-To: <1102394426.6743.40.camel@kino.dennedy.org>
References: <20041205232033.748587fa.hugo@hugovil.com>
	<22310.64.6.108.100.1102370548.squirrel@www.dennedy.org>
	<20041206230837.60b638fd.hugo@hugovil.com>
	<1102394426.6743.40.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  7 08:51:00 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

	It seems my device is at fault. Here at work, I have a separate machine on=
to which I can analyze isochronous packets, and the garbage comes from my d=
evice. The reason it was working is that I think the old version kept recei=
ving despite errors, and the new one has more stringent checks. I probably =
won't have time to work on this problem for the next few days.

	Hugo.

On Mon, 06 Dec 2004 23:40:26 -0500
Dan Dennedy <dan@dennedy.org> wrote:

> On Mon, 2004-12-06 at 23:08 -0500, Hugo Villeneuve wrote:
> > The length is Ok, as well as the CIP headers. Some of the data
> > quadlets are Ok (the ones starting with 0x42), but I don't know
> > where the ones starting with 0xFF are coming from...
>=20
> hmm. are you sure you do not have multiple transmissions happening on
> the same channel?
>=20
> > I may have to look into raw1394 to see where the problem is.
>=20
> I would think that should not be necessary.=20
> I realized after sending the earlier message that I can test this myself
> from one machine to another using PCM data.
>=20
>=20
>=20
>=20
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.=20
> http://productguide.itmanagersjournal.com/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel


--=20
------------------------------------
 Hugo Villeneuve
 Concepteur de produits, mat=E9riel /
 Product developer, hardware

 CVDS Inc.
 (514) 426-7879 ext.242
 hvilleneuve@cvds.com
 www.cvds.com
------------------------------------



