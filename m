Subject: RE: Newbie question
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <000201c431cd$d2fd5150$0100a8c0@d20317.tjgo.com>
References: <000201c431cd$d2fd5150$0100a8c0@d20317.tjgo.com>
Message-Id: <1083672257.5475.7.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 05:05:03 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Cesar <cdc.cdc@terra.com.br>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, t-stop@gmx.de

Hi Cesar,

Just some ideas before leaving the office:

1) can you use a second computer for compression?
2) is it necessary to record at 25/30 fps? Maybe 10fps is enough?
3) if your main constrain is weight, an IIDC camera with another small
CPU board might be lighter than a DV camera. An IIDC camera will also
let you record at a lower resolution.
4) how about an USB(2) webcam?
5) for the first experiments you could use the DV tape as the record
media since you process the video offline.

Damien

On Tue, 2004-05-04 at 13:49, Cesar wrote:
> Actually, I will have the camera in an aerial unmanned robot running
> real time linux. And at least in the beginning we'll work with the video
> at the ground, once the flight is over. The problem is that I don't have
> CPU time, since the control algorithm will be running and I can't slow
> it down much. So I need to get the video from the camera and send it to
> the HD attached to the same firewire bus consuming the minimum possible
> cpu time. And the images are huge. In 15 minutes, I will have to record
> 30 GB of data (I can't compress or anything because of the cpu time
> problem too).
>=20
> So I'm looking for a solution. And I thought maybe I could have the HD
> recording straight from the camera. But I don't even know if it's
> doable.
>=20
> Thanks,
>=20
> Cesar
>=20
> "The following sentence is true.
> The preceding sentence is false."
>                        -- A strange loop
>=20=20
> | Cesar Dantas de Castro
> | e-mails: cdc.cdc@terra.com.br
> |             cesar@mpc.com.br
>=20=20
>=20
>=20
> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of
> t-stop@gmx.de
> Sent: ter=E7a-feira, 4 de maio de 2004 08:16
> To: linux1394-devel@lists.sourceforge.net
> Cc: Cesar
> Subject: RE: Newbie question
>=20
>=20
> Hi,
>=20
> well I don't think dvgrab can send the data back to your device, but=20
> it saves the data straight to a file. Hopefully without any copying
> action
> :) What's your project all about? If your are about to write some GPLish
> code you could just change the dvgrab code for your needs.
>=20
> Matthias
>=20
>=20
> >  Thanks for the reply! Can dvgrab send the images straight to the=20
> > firewire HD? Without the computer having to load the info in memory=20
> > and sending it again in the 1394 bus?
> >=20
> >=20
> > -----Original Message-----
> > From: t-stop@gmx.de [mailto:t-stop@gmx.de]
> > Sent: segunda-feira, 3 de maio de 2004 11:11
> > To: Cesar
> > Subject: Re: Newbie question
> >=20
> >=20
> > Hi Cesar,
> >=20
> > A good point to start is to look at linux1394.org and to search this=20
> > mailing list archive and to look at the source code of libraw1394.=20
> > Furthermore you can take a look at the raw-lib documentation on=20
> > linux1394.org (it's kind of old, but you can ask specific questions=20
> > here on the mailing list). Your project should be pretty easy to code=20
> > :) since there re some proggies like this (e.g. dvgrab).
> >=20
> > yours
> > Matthias
> >=20
> > > Hi!
> > >=20
> > > I'm new in the mailing list and to 1394 development. So I'm looking
> > > for pointers and info on how to solve my problem. I hope you can
> help=20
> > > me!
> > >=20
> > > I have in a bus a dv camera and a hard disk. What I want to do is to
> > > record from the camera directly to the HD, but I have to know when=20
> > > each frame comes cause I'll need this timestamp information later.
> Is=20
> > > this possible? Or to get the time I'll need the computer to process=20
> > > the packets? Where can I find info about how to do it?
> > >=20
> > > Thanks very much.
> > >=20
> > > Cesar
> > >=20
> > >=20
> > > "The following sentence is true.
> > > The preceding sentence is false."
> > >                 -- A strange loop
> > >=20
> > >=20
>=20
>=20
>=20
> -------------------------------------------------------
> This SF.Net email is sponsored by: Oracle 10g
> Get certified on the hottest thing ever to hit the market... Oracle 10g.
>=20
> Take an Oracle 10g class now, and we'll give you the exam FREE.=20
> http://ads.osdn.com/?ad_id=3D3149&alloc_id=3D8166&op=3Dclick
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20
>=20
>=20
>=20
> -------------------------------------------------------
> This SF.Net email is sponsored by: Oracle 10g
> Get certified on the hottest thing ever to hit the market... Oracle 10g.=
=20
> Take an Oracle 10g class now, and we'll give you the exam FREE.=20
> http://ads.osdn.com/?ad_id149&alloc_id=8166&op=CCk
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
--=20
  _    Damien Douxchamps
 ('-   PhD Student / Research Assistant
 //\   Image Processing Group, Communications Lab, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




