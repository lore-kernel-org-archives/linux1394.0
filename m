From: "Cesar" <cdc.cdc@terra.com.br>
Subject: FW: Newbie question
Message-ID: <000c01c43230$a0149920$0100a8c0@d20317.tjgo.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 16:37:00 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


"The following sentence is true.
The preceding sentence is false."
                       -- A strange loop
=20
| Cesar Dantas de Castro
| Engenheiro de Computa=E7=E3o
| e-mails: cdc.cdc@terra.com.br
|             cesar@mpc.com.br
=20


-----Original Message-----
From: Cesar [mailto:cdc.cdc@terra.com.br]=20
Sent: ter=E7a-feira, 4 de maio de 2004 20:31
To: 't-stop@gmx.de'
Subject: RE: Newbie question


Hi!

We might do it at 10 fps if there is no other way, but were dreaming to
get 20 fps. It's true the vehicle's reaction time does not demand more
than 10fps, but we are trying to make it work as fast as possible as we
might want to work at higher speeds in the future. The problem isn't
really the capacity of the drive or the bus, but the cpu time to record
everything.

I'm not sure that get another camera would help. The one we are using at
the lab is not a conventional DV cam, it is light (I don't have the
exact weight here at home) and it sends images in YUV format (which is
good for the image processing stuff goind on). And it doesn't have a
tape! I will need to sync the images with information from inertial
sensors and GPS, so I really need the precise timestamp.

So I'm looking for a solution with the equipment we have at the lab for
the moment... :o( Any other suggestions would be appreciated!

But I really like you idea, Matthias. I will suggest it to the other
guys working with the robot! Maybe we can do it in a not so far future.
By the way, the link to ipod-linux doesn't work. Is it the sourceforge
project?





-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of
t-stop@gmx.de
Sent: ter=E7a-feira, 4 de maio de 2004 11:37
To: linux1394-devel@lists.sourceforge.net
Subject: RE: Newbie question


Hi,

> 2) is it necessary to record at 25/30 fps? Maybe 10fps is enough?
That's my idea too. Nobody needs 30 fps for robot interfacing ;) 10 fps
is more than enough. Your robot will never react that fast.


> 3) if your main constrain is weight, an IIDC camera with another small
> CPU board might be lighter than a DV camera. An IIDC camera will also=20
> let you record at a lower resolution.
An IIDC camera is prbably the best idea.

> 4) how about an USB(2) webcam?
Since we are here on the ieee1394 list I propose to use a firewire IIDC
Cam
;) Actually, with firewire you won't have much problems. It's runs
stable for me.

> 5) for the first experiments you could use the DV tape as the record=20
> media since you process the video offline.
Another good point.

just brainstorimg... :
How about building a small uclinux device that utilizes ieee1394? There
you could save your image as fast as you like. I was thinking about that
and it should be possible since there are some projects like this=20
going on --> ipod-linux.org

yours
Matthias


> Damien
>=20
> On Tue, 2004-05-04 at 13:49, Cesar wrote:
> > Actually, I will have the camera in an aerial unmanned robot running

> > real time linux. And at least in the beginning we'll work with the=20
> > video at the ground, once the flight is over. The problem is that I=20
> > don't have CPU time, since the control algorithm will be running and

> > I can't slow it down much. So I need to get the video from the=20
> > camera and send it to the HD attached to the same firewire bus=20
> > consuming the minimum possible cpu time. And the images are huge. In

> > 15 minutes, I will have to record 30 GB of data (I can't compress or

> > anything because of the cpu time problem too).
> >=20
> > So I'm looking for a solution. And I thought maybe I could have the=20
> > HD recording straight from the camera. But I don't even know if it's

> > doable.
> >=20
> > Thanks,
> >=20
> > Cesar
> >=20
> > "The following sentence is true.
> > The preceding sentence is false."
> >                        -- A strange loop
> >=20=20
> > | Cesar Dantas de Castro
> > | e-mails: cdc.cdc@terra.com.br
> > |             cesar@mpc.com.br
> >=20=20
> >=20
> >=20
> > -----Original Message-----
> > From: linux1394-devel-admin@lists.sourceforge.net
> > [mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of=20
> > t-stop@gmx.de
> > Sent: ter=E7a-feira, 4 de maio de 2004 08:16
> > To: linux1394-devel@lists.sourceforge.net
> > Cc: Cesar
> > Subject: RE: Newbie question
> >=20
> >=20
> > Hi,
> >=20
> > well I don't think dvgrab can send the data back to your device, but
> > it saves the data straight to a file. Hopefully without any copying
> > action
> > :) What's your project all about? If your are about to write some
GPLish
> > code you could just change the dvgrab code for your needs.
> >=20
> > Matthias
> >=20
> >=20
> > >  Thanks for the reply! Can dvgrab send the images straight to the
> > > firewire HD? Without the computer having to load the info in
memory=20
> > > and sending it again in the 1394 bus?
> > >=20
> > >=20
> > > -----Original Message-----
> > > From: t-stop@gmx.de [mailto:t-stop@gmx.de]
> > > Sent: segunda-feira, 3 de maio de 2004 11:11
> > > To: Cesar
> > > Subject: Re: Newbie question
> > >=20
> > >=20
> > > Hi Cesar,
> > >=20
> > > A good point to start is to look at linux1394.org and to search=20
> > > this
> > > mailing list archive and to look at the source code of libraw1394.

> > > Furthermore you can take a look at the raw-lib documentation on=20
> > > linux1394.org (it's kind of old, but you can ask specific
questions=20
> > > here on the mailing list). Your project should be pretty easy to
code=20
> > > :) since there re some proggies like this (e.g. dvgrab).
> > >=20
> > > yours
> > > Matthias
> > >=20
> > > > Hi!
> > > >=20
> > > > I'm new in the mailing list and to 1394 development. So I'm=20
> > > > looking for pointers and info on how to solve my problem. I hope

> > > > you can
> > help
> > > > me!
> > > >=20
> > > > I have in a bus a dv camera and a hard disk. What I want to do=20
> > > > is to record from the camera directly to the HD, but I have to=20
> > > > know when each frame comes cause I'll need this timestamp=20
> > > > information later.
> > Is
> > > > this possible? Or to get the time I'll need the computer to=20
> > > > process
> > > > the packets? Where can I find info about how to do it?
> > > >=20
> > > > Thanks very much.
> > > >=20
> > > > Cesar
> > > >=20
> > > >=20
> > > > "The following sentence is true.
> > > > The preceding sentence is false."
> > > >                 -- A strange loop
> > > >=20
> > > >=20
> >=20
> >=20
> >=20
> > -------------------------------------------------------
> > This SF.Net email is sponsored by: Oracle 10g
> > Get certified on the hottest thing ever to hit the market... Oracle=20
> > 10g.
> >=20
> > Take an Oracle 10g class now, and we'll give you the exam FREE.
> > http://ads.osdn.com/?ad_id=3D3149&alloc_id=3D8166&op=3Dclick
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >=20
> >=20
> >=20
> >=20
> > -------------------------------------------------------
> > This SF.Net email is sponsored by: Oracle 10g
> > Get certified on the hottest thing ever to hit the market... Oracle=20
> > 10g. Take an Oracle 10g class now, and we'll give you the exam FREE.

> > http://ads.osdn.com/?ad_id149&alloc_id=8166&op=CCk
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> --=20
>   _    Damien Douxchamps
>  ('-   PhD Student / Research Assistant
>  //\   Image Processing Group, Communications Lab, UCL, Belgium
>  V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html
>=20



-------------------------------------------------------
This SF.Net email is sponsored by: Oracle 10g
Get certified on the hottest thing ever to hit the market... Oracle 10g.

Take an Oracle 10g class now, and we'll give you the exam FREE.=20
http://ads.osdn.com/?ad_id=3D3149&alloc_id=3D8166&op=3Dclick
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel






