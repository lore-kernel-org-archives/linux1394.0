Subject: Re: Hamamatsu ORCA Firewire Camera doesn't work (coriander v0.32)
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <200305261112.07029.michael.born@stud.uni-hannover.de>
References: <200305221542.26957.michael.born@stud.uni-hannover.de>
	<1053701134.2157.47.camel@ha008> 
	<200305261112.07029.michael.born@stud.uni-hannover.de>
Message-Id: <1055252678.795.56.camel@hobbes>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 06:41:04 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michael Born <michael.born@stud.uni-hannover.de>
Cc: Linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Michael,

Please try the current CVS of Coriander (or latest version 0.33). A lost
of F7 bugs have been fixed.

Damien

On Mon, 2003-05-26 at 11:12, Michael Born wrote:
> Thanks for your responses.
>=20
> I will try out the example programs and report what happened.
>=20
> Here are some further information about the camera.
>=20
> http://www.hamamatsu.de/kameras/orca_1394/orca1394l.pdf
>=20
> I've got a manual that hase some more data:
> - camera operates Format 7 modes: Mode 0 (normal), Mode 1 (2x2 binning), =
Mode=20
> 2 (4x4 binning) and Mode 3 (8x8 binning)
> - camera supports partial scanning (sub array scan): only that subarray w=
ill=20
> be readout - framerate increases
>=20
> this works with the (dongled) Windows software from Hamammatsu (Hi-Pic).
>=20
> Best regards
> Michael
>=20
> PS: I should retest coriander concerning the error messages. There were 2=
=20
> Start ISO buttons in different places. The first one generated the "ISO n=
ot=20
> properly restarted" message, while the second reported nothing ...
>=20
>=20
>=20
>=20
> -------------------------------------------------------
> This SF.net email is sponsored by: ObjectStore.
> If flattening out C++ or Java code to make your application fit in a
> relational database is painful, don't do it! Check out ObjectStore.
> Now part of Progress Software. http://www.objectstore.net/sourceforge
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20
--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




