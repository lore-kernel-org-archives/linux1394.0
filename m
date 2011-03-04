Message-ID: <4D70E2F9.5090505@ladisch.de>
Date: Fri, 04 Mar 2011 14:02:49 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: mLan (was: Yamaha n8)
References: <4D47F3BE.9040807@alunos.isel.ipl.pt>	<20110201122456.GJ15327@ltw.loris.tv>	<4D481648.7060402@alunos.isel.ipl.pt>	<4D481866.3090903@ladisch.de>
	<4D48900A.1010602@alunos.isel.ipl.pt>
	<loom.20110304T094745-117@post.gmane.org>
In-Reply-To: <loom.20110304T094745-117@post.gmane.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Alaney D=C3=B3ria wrote:
> ... any device with mLan protocol which would like to make it work on
> Linux with FFADO?

mLan has two parts, the streaming protocol, and the connection
management.

The streaming protocol is defined in the IEC 16883-6 and AMDTP
standards, is used by many other devices, and is implemented by FFADO.

The connection management part of mLan is secret.  To allow better
interoperability, Yamaha created a standard called OGT (Open Generic
Transporter) that defines even better connection management.  However,
the only difference between old mLan and OGT is that mLan was never
intended to be open, so it was kept a secret, while OGT was intended
to be open, so it was kept a secret.  (So far, nobody has managed to
get an explanation out of Yamaha for the last part.)


Regards,
Clemens



