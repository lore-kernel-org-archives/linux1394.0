MIME-Version: 1.0
Subject: RE: agere chip and repeater (Re: regression in repeater support)
Date: Thu, 26 Apr 2007 14:07:16 +0200
Message-ID: <BBAE756DD108364190F99D76BF1B410139CD9C@srv-com-1-bode.bode.local>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumergroup.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Hello Stefan,

we used Agere chips heavily and they have pretty good silicon.
I doubt the agere - repeater problem can be reproduced only with=20
your on board agere type card.
Is there any information about the repeater? Which phy is used?
The only thing that I could imagine is that the 800 MB-fiberoptic
repeater doesn't support legacy arbitration. In this case S100=20
packets will probably work and everything else won't.

Best Regards

Matthias=20
Software Engineer

Baumer Optronic GmbH
www.baumeroptronic.com


-----Original Message-----
From: linux1394-devel-bounces@lists.sourceforge.net
[mailto:linux1394-devel-bounces@lists.sourceforge.net]On Behalf Of
Stefan Richter
Sent: Thursday, April 26, 2007 1:02 PM
To: Philippe De Muyter
Cc: linux1394-devel@lists.sourceforge.net; Dan Dennedy
Subject: Re: agere chip and repeater (Re: regression in repeater
support)


Philippe De Muyter wrote:
> My problem is not fixed, but the cause is not the driver's version, but t=
he
> chip on the ieee1394 board :)

(I should have read the whole thread before sending that other reply...)

> My 10.2 machine was equipped with a Belkin baord with an Agere chip :
> 	Agere Systems FW323 (rev 61)
> this board does not work with my repeater.
>=20
> With other boards, e.g.
> 	VIA Technologies, Inc. IEEE 1394 Host Controller (rev 46),
> 	Texas Instruments TSB12LV26 IEEE-1394 Controller (Link),
> 	and another baord with a NEC chip
> everything is fine.

I have a PC here with Agere onboard chip but it doesn't have Linux
installed yet.  As soon as I did the installation (of Gentoo Linux,
therefore it will take long ;-) I could try to replicate this.

Still, if you saw something unusual in dmesg when using the Agere
controller, please post it.

> The following is still abnormal : with the Belkin chip with a repeater,
> the processes trying to work with ieee1394 devices are blocked and unkill=
able.
>=20
> Philippe
>=20
> On Wed, Apr 25, 2007 at 01:09:11PM +0200, Philippe De Muyter wrote:
>> Hi all,
>>=20
>> I must add that it is already broken with OpenSuse 10.2 (linux-2.6.18.2-=
34),
>> but worked with Suse 9.0 (linux-2.4.21, the old 2.4 kernel I mentioned b=
elow)
>>=20
>> Philippe

Did you test Linux 2.4 with the Agere chip + repeaters?  And it failed
now too?
--=20

Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D -=3D-- =3D=3D-=3D-
http://arcgraph.de/sr/

-------------------------------------------------------------------------
This SF.net email is sponsored by DB2 Express
Download DB2 Express C - the FREE version of DB2 express and take
control of your XML. No limits. Just data. Click to get it now.
http://sourceforge.net/powerbar/db2/
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel



