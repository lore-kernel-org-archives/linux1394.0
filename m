Subject: Re: libdc1394 compatible cameras wanted
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <20040202153014.GC16151@localhost>
References: <9724.1075446345@www66.gmx.net>
	 <401CFCBB.3050706@informatik.uni-bremen.de> <1075723155.370.27.camel@spiff>
	 <20040202123658.GA16151@localhost> <1075730507.370.66.camel@spiff>
	 <20040202153014.GC16151@localhost>
Message-Id: <1075802704.353.20.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  3 02:06:07 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394 development list <libdc1394-devel@lists.sourceforge.net>
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-02-02 at 16:30, Arne Caspari wrote:

> > > Immediately crashes coriander though.
> >=20
> > I imagine coriander works until you run the display? The display has
> > problems with large images (larger than the overlay capabilities of your
> > video card). If it crashes somewhere else I'd be interested to know more
> > about this bug...
>=20
> Yes, it is crashing when running the display.=20

I'm working on this. If you have a chance to try your camera on a
machine with a 2048x2048 size limit for the overlay it should work. What
is the size limit of your current video card (using xvinfo)?
=20
> Coriander often crashes if I remove the device and the "No 1394 camera
> found" dialog comes up btw.

Are you using coriander 1.0.0-pre1?

(As this discussion is a bit OT, I propose we continue it on the libdc
list...)

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html





