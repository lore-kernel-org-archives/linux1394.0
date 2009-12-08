Message-ID: <4B1EA885.7030804@s5r6.in-berlin.de>
Date: Tue, 08 Dec 2009 20:27:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Isochronous Manager
References: <20091208174131.914576ramw236j7f@mail.tu-chemnitz.de>
In-Reply-To: <20091208174131.914576ramw236j7f@mail.tu-chemnitz.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>
Cc: linux1394-devel@lists.sourceforge.net

Sebastian Sch=FCppel wrote:
> is there a way to influence which node=20=20
> gets iso resources. Say a node requests a channel and even though=20=20
> there are enough channels with enough bandwidth left over, I want to=20=20
> deny the request. Is this possible with the current linux drivers?

With OHCI hardware, Channels_Available and Bandwidth_Available are
implemented in hardware and as such out of control of the software parts
of node controller/ bus management layer.  (OHCI 1394 section 5.5)

You can merely attempt to allocate the resources earlier, or make up
your own protocol.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D=3D-- -=3D---
http://arcgraph.de/sr/



