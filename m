Subject: Re: libdc1394 compatible cameras wanted
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <20040202123658.GA16151@localhost>
References: <9724.1075446345@www66.gmx.net>
	 <401CFCBB.3050706@informatik.uni-bremen.de> <1075723155.370.27.camel@spiff>
	 <20040202123658.GA16151@localhost>
Message-Id: <1075730507.370.66.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 06:02:04 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-02-02 at 13:36, Arne Caspari wrote:
> Reply to the mail from Damien Douxchamps (d.douxchamps@tele.ucl.ac.be):
>=20
> > As a rule of thumb you can say that a camera will not be compliant with
> > IIDC if it has more than 3e6 pixels.
>=20
> Nah, not really. Format_7 offers higher resolutions and some monochrome c=
ameras use them.=20
> I have a Teli camera here with 2k x 2k monochrome CMOS sensor supposed to=
 support DCAM 1.3.=20

IMHO two cameras go over 4MP: Optronics Macrofire and... Teli CSB4000F.
So let's set 4MP as the limit. ;-)

> Immediately crashes coriander though.

I imagine coriander works until you run the display? The display has
problems with large images (larger than the overlay capabilities of your
video card). If it crashes somewhere else I'd be interested to know more
about this bug...

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html





