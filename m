Message-ID: <401CEEC8.40704@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
Reply-To: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>
MIME-Version: 1.0
Subject: Re: raw1394 bandwidth allocation
References: <200402011135.i11BZb20031850@einhorn.in-berlin.de>
In-Reply-To: <200402011135.i11BZb20031850@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 04:24:05 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> On  1 Feb, Arne Caspari wrote:
> [react on bus reset within 1 second]
>=20
>>While you can easily achieve this in the module, it is impossible for=20
>>the application. Not only it has to make sure it is not busy for more=20
>>than a second for another task - it can also be suspended on user=20
>>request.
>=20
>=20
> Plain Linux is no real time OS. It is very propable but still not
> guaranteed that the kernel handles a bus reset within 1s, is it?

Well, If Linux would not be able to respond to an interrupt within 1=20
second, it wouldn=B4t be very usefull, would it?


>=20
> Also, if the user suspends the application program --- or
> terminates it irregularly --- he better knows what he does and
> how to recover the application.

Oh dear, If everyone would design things like this, Linux would never be=20
a Windows alternative.

My goal is that regardless what the user does and regardless how the=20
user writes his ( even buggy ) application with my library, there should=20
never be a situation where the application disturbs the functionality of=20
other devices not controlled by the application. This cannot be achieved=20
if I leave essential bus management functions to the user or in control=20
of the user.

Why should an user think that suspending an application is wrong in some=20
situation?

>=20
> And regarding buggy applications that hang or crash: This looks
> like quite a weak reason to put application functionality into
> the kernel just for user's comfort. :-)

Why? This is like saying: "Lets remove the memory management from the=20
kernel which seperates address space between applications since this=20
code is only for buggy applications!"

  -Arne



