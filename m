Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <3FAFBAC4.5080906@wldelft.nl>
References: <3FAD22F8.9080102@wldelft.nl>
	<1068353224.18076.101.camel@kino.dennedy.org>
	<3FAEA0C1.5070106@cs.tu-berlin.de> <3FAEA98B.5080704@wldelft.nl>
	<20031110084341.GA31235@localhost>  <3FAFBAC4.5080906@wldelft.nl>
Message-Id: <1068482311.398.69.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 10 08:39:19 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Irv Elshoff <Irv.Elshoff@wldelft.nl>
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Irv,

On Mon, 2003-11-10 at 17:20, Irv Elshoff wrote:

> Even if setting the frame rate to 1.875 would work, I would view this as=
=20
> a dirty hack - albeit a welcome dirty hack.=20

This hack will not work. The cameras support specific modes and formats
that are manufacturer settings. You can't change those with software:
you'd need to change the firmware. Ouch.

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




