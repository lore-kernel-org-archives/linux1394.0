Subject: Re: Hamamatsu ORCA Firewire Camera doesn't work (coriander v0.32)
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <200305221542.26957.michael.born@stud.uni-hannover.de>
References: <200305221542.26957.michael.born@stud.uni-hannover.de>
Message-Id: <1053707835.413.34.camel@hobbes>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 23 09:34:10 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michael Born <michael.born@stud.uni-hannover.de>
Cc: Linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Michael,

On Thu, 2003-05-22 at 15:42, Michael Born wrote:
> Hi listmembers,
>=20
> I could not get my new camera working with coriander. Does anybody have t=
his=20
> camera up and running under Linux?
>=20
> Here are some infos coriander gives.
>=20
> Name: HAMAMATSU C4742-95-12NRG v1.0

If I'm not mistaken this camera is using Format7, right? In that case
you will have to wait a little bit because there is still a little bug
in coriander regarding this format and I will receive a test cam with
format7 support early June.

> When I start ISO:
>=20
> ERROR: ISO not properly restarted. Trying again after 1 second
> ERROR: Can't start ISO, giving up...
> Invalid framerate. Updating to nearest: 15 fps

Hum... If the cam is trying to set some FPS it's not using Format_7
after all... Which format are you using?

> I also can force coriander to crash when swiching the Format (Services ->=
=20
> receive).
> Can I send some debug info (how to get?) to somebody?

Besides the goos tips of Dan, you can also try ealier versions of
coriander until it works (F7 worked in version 27.1 I guess). Knowing a
working version can be a very useful debug info for me.

If it's not a format7 issue then I will forward your problem to someone
at HPK.

For the debug info you can cut&paste the bugbuddy output (if any) and
send it directly to me.

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




