Subject: Re: a userspace ioctl dilemna
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <4001B50C.8070005@bitplanet.net>
References: <1073511349.8161.21.camel@kino.dennedy.org>
	 <20040107214213.GA22832@codepoet.org>
	 <1073514031.8155.50.camel@kino.dennedy.org>
	 <20040107222641.GA23648@codepoet.org>  <3FFC8BF5.3080602@bitplanet.net>
	 <1073516686.8157.74.camel@kino.dennedy.org>
	 <3FFC9482.9010005@bitplanet.net>
	 <1073519739.8157.97.camel@kino.dennedy.org>
	 <3FFDCA8C.1040608@bitplanet.net>
	 <1073597470.8157.284.camel@kino.dennedy.org>
	 <3FFDD4BF.6050204@bitplanet.net>
	 <1073610083.8157.320.camel@kino.dennedy.org>
	 <4001B50C.8070005@bitplanet.net>
Message-Id: <1073856790.28658.123.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 11 13:34:01 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2004-01-11 at 15:41, Kristian H=F8gsberg wrote:
> > Also, with V4L2 capabilities (it already has an identifier for DV
> > format), perhaps we should be providing modules with that interface.
> > There is always plenty to do. I am willing to be paid to do it ;-)
>=20
> I though there was a userspace loopback driver, so you could write a=20
> userspace driver and then it would show up as a V4L2 device...

Absolutely, called vloopback, and it is a great solution! I may take it
upon myself to update vloopback for V4L2 and campaign for inclusion in
the kernel distribution.=20





