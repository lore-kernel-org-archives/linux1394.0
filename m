From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: raw1394 bandwidth allocation
Message-ID: <20040128131845.GA11640@localhost>
Reply-To: linux1394 devel <linux1394-devel@lists.sourceforge.net>
References: <20040128095808.GA8625@localhost> <6474.1075290779@www57.gmx.net>
Mime-Version: 1.0
Content-Type: text/plain-8bit
Content-Disposition: inline
In-Reply-To: <6474.1075290779@www57.gmx.net>
Content-Transfer-Encoding: quoted-printable
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 14:14:37 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

> I think there were arguments against supporting the bandwidth allocatio=
n. I
> think=20
> the reason was that different devices behave in different ways, so that=
 it
> usually=20
> works better without allocating.=20

I remember such arguments but I do not agree to them. I use IIDC conform =
cameras=20
and the IIDC spec requires the controlling host to allocate bandwidth. So=
 their=20
behaviour is well defined.=20

If you are using a device for which no such specification exists, you may=
 still=20
operate as usual - without BW allocation.=20

> =20
> Can you please post this code ? I'm interested in it. I'd also like to =
have
> some=20
> kind of bandwidth allocation.=20

Not at this time - unfortunately. It is uncertain whether this code will =
become open=20
sourced or not.=20

I think Ben Collins ( or was it Dan Dennedy ) once sent me some sample co=
de he used=20
for BW allocation. Maybe you could ask him about that. I can also look if=
 I can find=20
his code in my archives or it may also be in the mailing lists archives.

> > there are reasons why it should go into the module:     =20
> > =20
> > If the application crashes, there is no reliable way to free the reso=
urces
>=20
> > the app has previously  allocated. If you then restart the applicatio=
n, it
> will =20
> =20
> How about signal handlers ?=20

I already thought about that but if the module handles that, it would be =
far better.=20
I use this code in a library providing a unified API to video capture dev=
ices.=20
While this lib could install a signal handler the user would have to take=
 care to call=20
my signal handler also if he installs his own signal handler. But since n=
o user reads=20
the docs saying he has to do so, this is a potential source of errors.=20

I won=B4t have such problems if raw1394 would handle it in the described =
way.=20

-Arne




