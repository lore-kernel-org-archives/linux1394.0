Subject: RE: raw1394 recv minimal example ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <20070202183848640.00000003564@rodal>
References: <20070202183848640.00000003564@rodal>
Date: Fri, 02 Feb 2007 13:03:43 -0500
Message-Id: <1170439423.27754.16.camel@PISCES.MIT.EDU>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nicolas Turro <Nicolas.Turro@inrialpes.fr>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

I am using libdc1394 successfully with DMA on 64-bits, so in theory it
works.  However, as you point out, there could be bugs.  If so, I'd very
much like to squash them with your help.

May I ask how much memory you have?  It's possible there is a bug that
only crops up if physical addresses above 4GB are used for DMA.  Such a
thing is possible even if you have less than 4GB of RAM due to PCI space
mapping, etc.

As a simple litmus test, would you mind restricting your 64-bit machine
to 2GB of RAM, and seeing if the black frame problem goes away?  If so,
that will be a strong clue for where I need to start bug hunting.

You are correct that libraw1394 uses DMA for ISO receive.  However, you
will still have to assemble your video frame using a series of copies as
each callback comes in.  So in some sense, that partially nullifies the
advantage of DMA.  libdc1394 will assemble the entire frame in DMA,
which has a slight speed advantage.

libraw1394 also has the disadvantage of producing a much larger quantity
of interrupts for this particular application.  video1394 will produce
only one interrupt per frame.

-David


On Fri, 2007-02-02 at 18:38 +0100, Nicolas Turro wrote:
> In fact we have a bunch of software based on top of dc1394. Unfortunately=
, we recently upgraded to 64 bits Xeons, and a 64 bit distro, and since the=
n, our software doesn't work anymore (giving us black images). Coriander2 g=
ives the same results, and the examples in libdc1394 also give black images.
> On the same setup, coriander-1 with raw1394 instead video1394 for capture=
 works perfectly.=20
> So i was wondering if the dma implementation in dc1394 may be buggy on 64=
bits.. i looked a bit at the code, found some suspicious lines, but nothing=
 that would resolve my problem.
> I also read that libraw1394 was also able to do the board-> memory transf=
er via DMA, which was the reason we used dc1394 at first, so i decided to g=
ive it a try, and here we go.
>=20
> Nicolas
>=20
> -----Message d'origine-----
> De : David Moore [mailto:dcm@MIT.EDU]=20
> Envoy=C3=A9 : vendredi 2 f=C3=A9vrier 2007 18:18
> =C3=80 : Nicolas Turro
> Cc : Robert Hailey; linux1394-devel@lists.sourceforge.net; linux1394-user=
@lists.sourceforge.net
> Objet : RE: raw1394 recv minimal example ?
>=20
> Any reason you are not using libdc1394?
>=20
> -David
>=20
> On Fri, 2007-02-02 at 17:36 +0100, Nicolas Turro wrote:
> > Thanks for your answer.
> > Unfortunately, i get the same result with channel 63.
> >
> > I used channel 0 because when i start Corriander, it says on the camera=
 tab that the camera is on node/port 0/0, isochannel 0 and transmitting.
> >
>=20
>=20
>=20
>=20
>=20
> -------------------------------------------------------------------------
> Using Tomcat but need to do more? Need to support web services, security?
> Get stuff done quickly with pre-integrated technology to make your job ea=
sier.
> Download IBM WebSphere Application Server v.1.0.1 based on Apache Geronimo
> http://sel.as-us.falkag.net/sel?cmd=3Dlnk&kid=3D120709&bid=3D263057&dat=
=3D121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




