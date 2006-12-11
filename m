Subject: Re: [PATCH 0/3] New firewire stack
From: Jonathan Buzzard <jonathan@buzzard.me.uk>
In-Reply-To: <457C8791.9000201@redhat.com>
References: <20061205052229.7213.38194.stgit@dinky.boston.redhat.com>
	<1165308400.2756.2.camel@localhost> <45758CB3.80701@redhat.com>
	<20061205160530.GB6043@harddisk-recovery.com>
	<20060712145650.GA4403@ucw.cz> <45798022.2090104@s5r6.in-berlin.de>
	<59ad55d30612091144s8356d7dw7c68530238ac79e7@mail.gmail.com>
	<457C042F.3040903@s5r6.in-berlin.de>  <457C8791.9000201@redhat.com>
Date: Mon, 11 Dec 2006 11:33:59 +0000
Message-Id: <1165836839.5480.20.camel@buzzard.ncl.ac.uk>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sun, 2006-12-10 at 17:17 -0500, Kristian H=C3=B8gsberg wrote:

[SNIP]

>=20
> Oh, I don't know... for the longest time I didn't know what hpsb meant, a=
nd=20
> high performance serial bus is pretty generic sounding... are we talking =
about=20
> usb, sata, ieee1394 or rs232?  Ok, I guess rs232 is neither hp or b.  But=
=20
> seriously, except for the current stack, I've never seen the hpsb abbrevi=
ation=20
> used much.
>=20

RS232 may not be a bus, but RS485 certainly is, and with speeds up to
35Mbps is fairly high speed :-) We also have CANbus, and other similar
buses. If fw really is a problem, how about ilink, shorter than ieee1394
and an accepted name for the standard, if primarily (only?) used by
Sony.

JAB.

--=20
Jonathan A. Buzzard                 Email: jonathan (at) buzzard.me.uk
Northumberland, United Kingdom.       Tel: +44 1661-832195






