Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
MIME-Version: 1.0
Message-ID: <OFE8265E71.B6F5E5DF-ONC1256DDB.0026F63C-C1256DDB.0027D764@gom.com>
From: T.Evers@gom.com
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 10 23:16:04 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Irv Elshoff <Irv.Elshoff@wldelft.nl>
Cc: Dan Dennedy <dan@dennedy.org>, linux1394 devel <linux1394-devel@lists.sourceforge.net>

To be more specific though:
Basler is a german Camera Manufacturer, wich mjakes a rather extensive=20
Documentation compared to Sony.
To the Packet Size:
yes the total available Bandwith is per 1394-Spec defined in mikroseconds=20
as parts if the Firewire-Bus Interval, which depends on the Bus-speed. As=20
of now S400 is the most commonly used speed, and there the Cycle time is=20
125usec. the 1394a Addendum explanains this further and mentions=20
packet_sizes in bytes which correspond to these interval-times. 125usec=20
Cycle time allows 4096bytes Isochronous Data per cycle. This leaves room=20
for asnyc Commands in the same cycle as well.
So you have 4096bytes you can transmit every 125usec. to make the=20
packet_size the camera sends configurable you need to set the Camera to=20
format 7, then you can select the Packetsize regarding to the=20
manufactorers guidelines. Commonly this is: packet_size must be an divisor=
=20
of framesize, mus be amultiple of 4 or 16 and so on.
in my experience with the XCD-X700 multiples of 128bytes seem to work=20
fairly well. so ther you go: packet_size =3D 4096 / number of cameras.=20
What sony describes further, is , if you want higher framerates then,=20
decrease the image-size with the partial scan mode. thus lesser bytes per=20
image =3D lesser packets per image =3D gigher framerate.

Hope this sheds some light on things...

tim


--=20
Mit freundlichen Gr=FC=DFen,
Dipl.-Ing. Tim Evers
GOM mbH
Braunschweig, Deutschland=20
(www.gom.com)



Hi Tim,
I'd recommend to set the Sony Cams to Format_7 and set the iso_packet_size=
=20

corresponding to the desired framerate.=20
Ah, this is a useful tip.  Thanks!=20
imho this is also recomended in=20
the sony manual, at least with basler this is the way to go
I have no idea what "basler" means.

My Sony manual is titled "DFW-SX900 DFW-X700 Technical Manual version 1.0=20
(English)", and is rather cryptic on certain crucial issues.  (I can send=20
it to those interested.)  Quote, page 19:
When the screen size needs to be set to the full size (DFW-SX900: SXGA,=20
DFW-X700: XGA), data volume and system load can be decreased by setting=20
the required screen size using the partial scan mode (Format_7).
Thanks to your comment this takes on a new meaning, as does the remark on=20
page 37:
The range of isochronous transmission is determined by the packet size.
I guess they mean "rate" (thus bandwidth) instead of "range".

Packet size seems to be directly related to bandwidth without the need for=
=20
a packets-per-second concept.  Is this related to the definition of=20
"bandwidth allocation unit" being pinned to the not-yet-realized 1600 Mb/s=
=20
bus speed?

Dan Dennedy's comments - in a nutshell: the Linux drivers and libraries=20
neither request nor allocate bandwidth; correct me if I'm wrong - make=20
more sense now. I definitely need to dig deeper into the 1394 standard for=
=20
full comprehension, and would welcome any insight from 1394 guru's.

In general, "manual" bandwidth allocation for triggered cameras seems like=
=20
an area frought with detailed technicalities, obscurity among related=20
concepts and a bleeding-edge feeling, at least on my part :-).  Once I=20
understand what's going on - with the kind help of all those that=20
participate in this discussion - I'd like to write a topic page for the=20
linux1394.org website on Bandwidth Management for Externally Triggered=20
Cameras (sorry for spelling error in the Subject).

Cheers,
    Irv.






