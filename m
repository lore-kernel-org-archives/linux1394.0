From: "Cesar" <cdc.cdc@terra.com.br>
Subject: RE: Newbie question
Message-ID: <000201c431cd$d2fd5150$0100a8c0@d20317.tjgo.com>
MIME-Version: 1.0
In-Reply-To: <11335.1083669343@www14.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 04:50:01 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, t-stop@gmx.de

Actually, I will have the camera in an aerial unmanned robot running
real time linux. And at least in the beginning we'll work with the video
at the ground, once the flight is over. The problem is that I don't have
CPU time, since the control algorithm will be running and I can't slow
it down much. So I need to get the video from the camera and send it to
the HD attached to the same firewire bus consuming the minimum possible
cpu time. And the images are huge. In 15 minutes, I will have to record
30 GB of data (I can't compress or anything because of the cpu time
problem too).

So I'm looking for a solution. And I thought maybe I could have the HD
recording straight from the camera. But I don't even know if it's
doable.

Thanks,

Cesar

"The following sentence is true.
The preceding sentence is false."
                       -- A strange loop
=20
| Cesar Dantas de Castro
| e-mails: cdc.cdc@terra.com.br
|             cesar@mpc.com.br
=20


-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of
t-stop@gmx.de
Sent: ter=E7a-feira, 4 de maio de 2004 08:16
To: linux1394-devel@lists.sourceforge.net
Cc: Cesar
Subject: RE: Newbie question


Hi,

well I don't think dvgrab can send the data back to your device, but=20
it saves the data straight to a file. Hopefully without any copying
action
:) What's your project all about? If your are about to write some GPLish
code you could just change the dvgrab code for your needs.

Matthias


>  Thanks for the reply! Can dvgrab send the images straight to the=20
> firewire HD? Without the computer having to load the info in memory=20
> and sending it again in the 1394 bus?
>=20
>=20
> -----Original Message-----
> From: t-stop@gmx.de [mailto:t-stop@gmx.de]
> Sent: segunda-feira, 3 de maio de 2004 11:11
> To: Cesar
> Subject: Re: Newbie question
>=20
>=20
> Hi Cesar,
>=20
> A good point to start is to look at linux1394.org and to search this=20
> mailing list archive and to look at the source code of libraw1394.=20
> Furthermore you can take a look at the raw-lib documentation on=20
> linux1394.org (it's kind of old, but you can ask specific questions=20
> here on the mailing list). Your project should be pretty easy to code=20
> :) since there re some proggies like this (e.g. dvgrab).
>=20
> yours
> Matthias
>=20
> > Hi!
> >=20
> > I'm new in the mailing list and to 1394 development. So I'm looking
> > for pointers and info on how to solve my problem. I hope you can
help=20
> > me!
> >=20
> > I have in a bus a dv camera and a hard disk. What I want to do is to
> > record from the camera directly to the HD, but I have to know when=20
> > each frame comes cause I'll need this timestamp information later.
Is=20
> > this possible? Or to get the time I'll need the computer to process=20
> > the packets? Where can I find info about how to do it?
> >=20
> > Thanks very much.
> >=20
> > Cesar
> >=20
> >=20
> > "The following sentence is true.
> > The preceding sentence is false."
> >                 -- A strange loop
> >=20
> >=20



-------------------------------------------------------
This SF.Net email is sponsored by: Oracle 10g
Get certified on the hottest thing ever to hit the market... Oracle 10g.

Take an Oracle 10g class now, and we'll give you the exam FREE.=20
http://ads.osdn.com/?ad_id=3D3149&alloc_id=3D8166&op=3Dclick
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel





