From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Troubles with libcam1394
Message-ID: <20030905091739.GA2831@localhost>
References: <1062077296.3f4e03704810a@webmail.cheapnet.it> <1062092130.9329.542.camel@dan> <1062146255.3f4f10cf0af24@webmail.cheapnet.it> <1062165627.9329.558.camel@dan> <1062170932.3f4f7134400be@webmail.cheapnet.it> <1062191487.18765.31.camel@dan> <1062232609.3f5062213d4db@webmail.cheapnet.it> <1062612176.11614.55.camel@dan> <1062617481.3f564189cf479@webmail.cheapnet.it> <Pine.LNX.4.53.0309031241580.19057@a.shell.peak.org>
Mime-Version: 1.0
Content-Type: text/plain-8bit
Content-Disposition: inline
In-Reply-To: <Pine.LNX.4.53.0309031241580.19057@a.shell.peak.org>
Content-Transfer-Encoding: quoted-printable
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep  5 02:18:07 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reply to the mail from John Stanley (stanley@peak.org):

> If you need cheap, try MetaControls. Their images look better and their
> support aren't jerks.

I just looked at the MetaControls website. From the few specs they provid=
e there=20
it seems that their camera also uses the TI chipset which almost all chea=
p cameras=20
use.=20

This chipset has many problems - the biggest one is probably that the sec=
ond least=20
bit of each pixel read out from the CCD is set to 0 and threrefore the ef=
fective=20
color resolution is reduced to 6 bit per color/CCD pixel. But then - the =
provided=20
quality is enough for most applications ( if the quality of the CCD is go=
od ).

The Unibrain Fire-i is just another "Procomp CCD" camera derivate - you m=
ay find=20
some variations of this camera on the web ( where the variations are limi=
ted to=20
the color of camera=B4s case ) - so it is likely that you can find a equa=
l camera which=20
is even cheaper.=20

The MetaControls camera seem to be rather expensive to me. I work at=20
The Imaging Source and we also have a similar camera with a high quality =
CCD. It=20
costs only about $/EUR 590.- ( without lens ). And let me assure you: We =
provide highlevel=20
support ;-)

The Sony cameras are good but rather expensive. AFAIK Sony will release a=
 new generation of=20
their 1394 cameras in the near future - I guess these will have a lower p=
rice as more and=20
more competing cameras appear on the market with a lower price. I think t=
hat the prices=20
for high quality megapixel cameras will drop a lot in the next few months.

 -Arne



>=20
> If you need good, try Sony (DFW-X700 is becoming our standard). They
> actually publish things like shutter to integration time equations.
>=20
>=20
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



